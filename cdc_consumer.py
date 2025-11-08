"""
CDC Consumer: Real-time Change Data Capture to Neo4j
=====================================================
Consumes Debezium messages from Redpanda and updates Neo4j in real-time
with comprehensive logging to cdc_run_logs and cdc_table_logs
"""

import psycopg2
from psycopg2.extras import RealDictCursor
from neo4j import GraphDatabase
from kafka import KafkaConsumer
import json
import os
import logging
from datetime import datetime
from dotenv import load_dotenv

load_dotenv()

# Setup logging
logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(levelname)s - %(message)s',
    handlers=[
        logging.FileHandler('cdc_consumer.log', encoding='utf-8'),
        logging.StreamHandler()
    ]
)
logger = logging.getLogger(__name__)


class CDCConsumer:
    """Consumes CDC events and updates Neo4j in real-time with logging"""
    
    def __init__(self, control_db_config, neo4j_uri, neo4j_user, neo4j_password, kafka_bootstrap_servers):
        self.control_db_config = control_db_config
        self.neo4j_uri = neo4j_uri
        self.neo4j_user = neo4j_user
        self.neo4j_password = neo4j_password
        self.kafka_bootstrap_servers = kafka_bootstrap_servers
        
        self.control_conn = None
        self.neo4j_driver = None
        self.consumer = None
        
        # Configuration loaded from database
        self.label_mappings = {}
        self.cdc_tables = {}
        self.primary_keys = {}
        
        # Logging
        self.current_log_id = None
        self.table_logs = {}
    
    def connect_to_control_db(self):
        """Connect to control database"""
        try:
            self.control_conn = psycopg2.connect(
                host=self.control_db_config['host'],
                port=self.control_db_config['port'],
                dbname=self.control_db_config['dbname'],
                user=self.control_db_config['user'],
                password=self.control_db_config['password']
            )
            logger.info("[OK] Connected to control database")
            return True
        except Exception as e:
            logger.error(f"[ERROR] Failed to connect to control database: {e}")
            return False
    
    def connect_to_neo4j(self):
        """Connect to Neo4j"""
        try:
            self.neo4j_driver = GraphDatabase.driver(
                self.neo4j_uri,
                auth=(self.neo4j_user, self.neo4j_password)
            )
            self.neo4j_driver.verify_connectivity()
            logger.info(f"[OK] Connected to Neo4j: {self.neo4j_uri}")
            return True
        except Exception as e:
            logger.error(f"[ERROR] Failed to connect to Neo4j: {e}")
            return False
    
    def start_cdc_run_log(self):
        """Create a new run log entry"""
        try:
            with self.control_conn.cursor() as cur:
                cur.execute("""
                    INSERT INTO cdc_run_logs (run_start_time, status)
                    VALUES (NOW(), 'running')
                    RETURNING log_id
                """)
                self.current_log_id = cur.fetchone()[0]
                self.control_conn.commit()
                logger.info(f"[LOG] Started CDC run log (ID: {self.current_log_id})")
        except Exception as e:
            logger.error(f"[ERROR] Failed to create run log: {e}")
            self.control_conn.rollback()
    
    def start_table_log(self, source_id, table_name):
        """Create a table log entry"""
        try:
            with self.control_conn.cursor() as cur:
                cur.execute("""
                    INSERT INTO cdc_table_logs 
                    (log_id, source_id, table_name, status, is_progressing, start_time)
                    VALUES (%s, %s, %s, 'processing', true, NOW())
                    RETURNING table_log_id
                """, (self.current_log_id, source_id, table_name))
                table_log_id = cur.fetchone()[0]
                self.control_conn.commit()
                self.table_logs[table_name] = {
                    'table_log_id': table_log_id,
                    'messages_processed': 0
                }
                logger.info(f"[LOG] Started table log for {table_name} (ID: {table_log_id})")
        except Exception as e:
            logger.error(f"[ERROR] Failed to create table log: {e}")
            self.control_conn.rollback()
    
    def update_table_log(self, table_name, increment_messages=1):
        """Update table log with processed messages count"""
        if table_name not in self.table_logs:
            return
        
        try:
            self.table_logs[table_name]['messages_processed'] += increment_messages
            
            # Update every 10 messages to reduce DB writes
            if self.table_logs[table_name]['messages_processed'] % 10 == 0:
                with self.control_conn.cursor() as cur:
                    cur.execute("""
                        UPDATE cdc_table_logs
                        SET messages_processed = %s
                        WHERE table_log_id = %s
                    """, (
                        self.table_logs[table_name]['messages_processed'],
                        self.table_logs[table_name]['table_log_id']
                    ))
                    self.control_conn.commit()
        except Exception as e:
            logger.error(f"[ERROR] Failed to update table log: {e}")
            self.control_conn.rollback()
    
    def complete_table_log(self, table_name, status='completed', error_message=None):
        """Mark table log as completed"""
        if table_name not in self.table_logs:
            return
        
        try:
            with self.control_conn.cursor() as cur:
                cur.execute("""
                    UPDATE cdc_table_logs
                    SET status = %s,
                        is_progressing = false,
                        is_done = true,
                        end_time = NOW(),
                        messages_processed = %s,
                        error_message = %s
                    WHERE table_log_id = %s
                """, (
                    status,
                    self.table_logs[table_name]['messages_processed'],
                    error_message,
                    self.table_logs[table_name]['table_log_id']
                ))
                self.control_conn.commit()
                logger.info(f"[LOG] Completed table log for {table_name}: {status} ({self.table_logs[table_name]['messages_processed']} messages)")
        except Exception as e:
            logger.error(f"[ERROR] Failed to complete table log: {e}")
            self.control_conn.rollback()
    
    def complete_cdc_run_log(self, status='completed', error_message=None):
        """Mark CDC run as completed"""
        try:
            total_messages = sum(t['messages_processed'] for t in self.table_logs.values())
            
            with self.control_conn.cursor() as cur:
                cur.execute("""
                    UPDATE cdc_run_logs
                    SET run_end_time = NOW(),
                        status = %s,
                        total_messages_processed = %s,
                        error_message = %s
                    WHERE log_id = %s
                """, (status, total_messages, error_message, self.current_log_id))
                self.control_conn.commit()
                logger.info(f"[LOG] CDC run completed: {status} ({total_messages} total messages)")
        except Exception as e:
            logger.error(f"[ERROR] Failed to complete run log: {e}")
            self.control_conn.rollback()
    
    def load_cdc_configuration(self):
        """Load CDC configuration from control database"""
        try:
            with self.control_conn.cursor(cursor_factory=RealDictCursor) as cur:
                # Get CDC-enabled tables
                cur.execute("""
                    SELECT nlm.source_id, nlm.table_name, nlm.node_label, 
                           nlm.source_primary_key, sd.source_name
                    FROM node_label_mappings nlm
                    JOIN source_databases sd ON sd.source_id = nlm.source_id
                    WHERE nlm.is_cdc_enabled = true AND nlm.is_active = true
                """)
                tables = cur.fetchall()
                
                for table in tables:
                    self.label_mappings[table['table_name']] = table['node_label']
                    self.primary_keys[table['table_name']] = table['source_primary_key']
                    self.cdc_tables[table['table_name']] = {
                        'source_id': table['source_id'],
                        'source_name': table['source_name'],
                        'excluded_fields': set()
                    }
                    
                    # Note: Table logs will be started in start_consuming() after run log is created
                
                logger.info(f"[OK] Loaded {len(self.cdc_tables)} CDC-enabled tables")
                
                # Get CDC field exclusions
                cur.execute("""
                    SELECT fer.table_name, fer.column_name
                    FROM field_exclusion_rules fer
                    WHERE fer.is_cdc_excluded = true
                """)
                exclusions = cur.fetchall()
                
                for exclusion in exclusions:
                    table_name = exclusion['table_name']
                    if table_name in self.cdc_tables:
                        self.cdc_tables[table_name]['excluded_fields'].add(exclusion['column_name'])
                
                logger.info(f"[OK] Loaded CDC field exclusions")
                
            return True
        except Exception as e:
            logger.error(f"[ERROR] Failed to load CDC configuration: {e}")
            return False
    
    def get_kafka_topics(self):
        """Get list of Kafka topics to subscribe to"""
        try:
            with self.control_conn.cursor(cursor_factory=RealDictCursor) as cur:
                cur.execute("""
                    SELECT DISTINCT kafka_topic_prefix
                    FROM cdc_connectors
                    WHERE is_active = true
                """)
                prefixes = cur.fetchall()
                
                # Build topic list based on CDC-enabled tables
                topics = []
                for prefix_row in prefixes:
                    prefix = prefix_row['kafka_topic_prefix']
                    for table_name in self.cdc_tables.keys():
                        topic = f"{prefix}.public.{table_name}"
                        topics.append(topic)
                
                logger.info(f"[OK] Subscribing to topics: {topics}")
                return topics
        except Exception as e:
            logger.error(f"[ERROR] Failed to get Kafka topics: {e}")
            return []
    
    def create_kafka_consumer(self, topics):
        """Create Kafka consumer for Redpanda"""
        try:
            self.consumer = KafkaConsumer(
                *topics,
                bootstrap_servers=self.kafka_bootstrap_servers,
                auto_offset_reset='earliest',
                enable_auto_commit=True,
                group_id='cdc-neo4j-consumer',
                value_deserializer=lambda m: json.loads(m.decode('utf-8')) if m else None,
                key_deserializer=lambda m: json.loads(m.decode('utf-8')) if m else None,
                consumer_timeout_ms=-1,  # No timeout - keep consumer running indefinitely
                max_poll_records=500,
                session_timeout_ms=30000,
                heartbeat_interval_ms=10000
            )
            logger.info(f"[OK] Kafka consumer created")
            logger.info(f"[OK] Bootstrap servers: {self.kafka_bootstrap_servers}")
            return True
        except Exception as e:
            logger.error(f"[ERROR] Failed to create Kafka consumer: {e}")
            return False
    
    def extract_table_name(self, topic):
        """Extract table name from Kafka topic"""
        parts = topic.split('.')
        if len(parts) >= 2:
            return parts[-1]
        return None
    
    def filter_fields(self, table_name, data):
        """Filter out excluded fields from data"""
        if table_name not in self.cdc_tables:
            return data
        
        excluded = self.cdc_tables[table_name]['excluded_fields']
        return {k: v for k, v in data.items() if k not in excluded}
    
    def sanitize_value_for_cypher(self, value):
        """Convert Python value to Cypher-compatible format"""
        if value is None:
            return "null"
        elif isinstance(value, bool):
            return "true" if value else "false"
        elif isinstance(value, (int, float)):
            return str(value)
        elif isinstance(value, str):
            escaped = value.replace("\\", "\\\\").replace("'", "\\'")
            return f"'{escaped}'"
        else:
            escaped = str(value).replace("\\", "\\\\").replace("'", "\\'")
            return f"'{escaped}'"
    
    def handle_insert_or_update(self, table_name, data):
        """Handle INSERT or UPDATE event"""
        node_label = self.label_mappings.get(table_name)
        if not node_label:
            logger.warning(f"[WARN] No label mapping for table: {table_name}")
            logger.warning(f"[WARN] Available mappings: {self.label_mappings}")
            return
        
        # Filter excluded fields
        filtered_data = self.filter_fields(table_name, data)
        
        if not filtered_data:
            logger.warning(f"[WARN] No data after filtering for {table_name}")
            logger.warning(f"[WARN] Original data: {data}")
            return
        
        logger.info(f"[DEBUG] Filtered data for {table_name}: {filtered_data}")
        
        # Get primary key
        pk_field = self.primary_keys.get(table_name)
        if not pk_field or pk_field not in filtered_data:
            pk_field = list(filtered_data.keys())[0]
            logger.warning(f"[WARN] Using fallback primary key: {pk_field}")
        
        logger.info(f"[DEBUG] Primary key field: {pk_field}, value: {filtered_data[pk_field]}")
        
        pk_value = self.sanitize_value_for_cypher(filtered_data[pk_field])
        
        # Build properties for MERGE
        properties = []
        for key, value in filtered_data.items():
            cypher_value = self.sanitize_value_for_cypher(value)
            properties.append(f"{key}: {cypher_value}")
        
        properties_str = ", ".join(properties)
        
        # Use MERGE to insert or update
        cypher = f"""
        MERGE (n:{node_label} {{{pk_field}: {pk_value}}})
        SET n = {{{properties_str}}}
        """
        
        logger.info(f"[DEBUG] Executing Cypher: {cypher}")
        
        try:
            with self.neo4j_driver.session() as session:
                result = session.run(cypher)
                summary = result.consume()
                logger.info(f"[OK] Updated {node_label} ({pk_field}={pk_value})")
                logger.info(f"[DEBUG] Neo4j counters - nodes_created: {summary.counters.nodes_created}, properties_set: {summary.counters.properties_set}")
        except Exception as e:
            logger.error(f"[ERROR] Failed to update Neo4j: {e}")
            logger.error(f"       Cypher: {cypher}")
            import traceback
            logger.error(traceback.format_exc())
    
    def handle_delete(self, table_name, data):
        """Handle DELETE event"""
        node_label = self.label_mappings.get(table_name)
        if not node_label:
            return
        
        # Get primary key
        pk_field = self.primary_keys.get(table_name)
        if not pk_field or pk_field not in data:
            pk_field = list(data.keys())[0]
        
        pk_value = self.sanitize_value_for_cypher(data[pk_field])
        
        # Delete node and all relationships
        cypher = f"""
        MATCH (n:{node_label} {{{pk_field}: {pk_value}}})
        DETACH DELETE n
        """
        
        try:
            with self.neo4j_driver.session() as session:
                session.run(cypher)
            logger.info(f"[OK] Deleted {node_label} ({pk_field}={pk_value})")
        except Exception as e:
            logger.error(f"[ERROR] Failed to delete from Neo4j: {e}")
    
    def process_message(self, message):
        """Process a single Debezium CDC message"""
        try:
            # Debezium messages can have two formats:
            # 1. Standard: {"payload": {"op": "c", "after": {...}}}
            # 2. Flattened: {"op": "c", "after": {...}}
            
            msg_value = message.value
            
            # Check if it's the standard format with 'payload' wrapper
            if 'payload' in msg_value and isinstance(msg_value['payload'], dict):
                payload = msg_value['payload']
            else:
                # It's the flattened format - use the message value directly
                payload = msg_value
            
            operation = payload.get('op')
            
            # Extract table name from topic
            table_name = self.extract_table_name(message.topic)
            
            logger.info(f"[DEBUG] Processing message - Topic: {message.topic}, Table: {table_name}, Operation: {operation}")
            
            if not table_name:
                logger.warning(f"[WARN] Could not extract table name from topic: {message.topic}")
                return
            
            # Only process CDC-enabled tables
            if table_name not in self.cdc_tables:
                logger.warning(f"[WARN] Table {table_name} not in CDC-enabled tables: {list(self.cdc_tables.keys())}")
                return
            
            # Check if operation is None
            if operation is None:
                logger.error(f"[ERROR] Operation is None! Message keys: {list(payload.keys())}")
                return
            
            if operation == 'c':  # Create (INSERT)
                data = payload.get('after', {})
                logger.info(f"[DEBUG] INSERT data: {data}")
                self.handle_insert_or_update(table_name, data)
                self.update_table_log(table_name, increment_messages=1)
            
            elif operation == 'u':  # Update
                data = payload.get('after', {})
                logger.info(f"[DEBUG] UPDATE data: {data}")
                self.handle_insert_or_update(table_name, data)
                self.update_table_log(table_name, increment_messages=1)
            
            elif operation == 'd':  # Delete
                data = payload.get('before', {})
                logger.info(f"[DEBUG] DELETE data: {data}")
                self.handle_delete(table_name, data)
                self.update_table_log(table_name, increment_messages=1)
            
            elif operation == 'r':  # Read (snapshot)
                data = payload.get('after', {})
                logger.info(f"[DEBUG] SNAPSHOT data: {data}")
                self.handle_insert_or_update(table_name, data)
                self.update_table_log(table_name, increment_messages=1)
            
            else:
                logger.warning(f"[WARN] Unknown operation: {operation} for table {table_name}")
            
        except Exception as e:
            logger.error(f"[ERROR] Failed to process message: {e}")
            logger.error(f"[ERROR] Message content: {message.value}")
            import traceback
            logger.error(traceback.format_exc())
    
    def start_consuming(self):
        """Main consumer loop"""
        logger.info("\n" + "="*60)
        logger.info("Starting CDC Consumer")
        logger.info("="*60)
        logger.info("Press Ctrl+C to stop")
        logger.info("="*60 + "\n")
        
        # Start run log FIRST
        self.start_cdc_run_log()
        
        # Now start table logs (after run log is created)
        for table_name, table_info in self.cdc_tables.items():
            self.start_table_log(table_info['source_id'], table_name)
        
        message_count = 0
        last_log_time = datetime.now()
        
        try:
            logger.info("[INFO] Waiting for messages...")
            
            for message in self.consumer:
                message_count += 1
                self.process_message(message)
                
                # Log progress every 100 messages
                if message_count % 100 == 0:
                    logger.info(f"[PROGRESS] Processed {message_count} messages")
                
                # Periodic heartbeat log every 30 seconds
                now = datetime.now()
                if (now - last_log_time).total_seconds() >= 30:
                    logger.info(f"[HEARTBEAT] Consumer active - {message_count} messages processed so far")
                    last_log_time = now
        
        except KeyboardInterrupt:
            logger.info("\n[OK] Shutting down consumer...")
            self.complete_cdc_run_log(status='stopped')
        
        except Exception as e:
            logger.error(f"\n[ERROR] Consumer failed: {e}")
            self.complete_cdc_run_log(status='failed', error_message=str(e))
        
        finally:
            # Complete all table logs
            for table_name in self.cdc_tables.keys():
                self.complete_table_log(table_name, status='completed')
            
            if self.consumer:
                self.consumer.close()
            if self.neo4j_driver:
                self.neo4j_driver.close()
            if self.control_conn:
                self.control_conn.close()
            
            logger.info(f"\n[OK] Processed {message_count} total messages")
            logger.info("[OK] Consumer stopped")
    
    def run(self):
        """Initialize and start the CDC consumer"""
        if not self.connect_to_control_db():
            return False
        
        if not self.connect_to_neo4j():
            return False
        
        if not self.load_cdc_configuration():
            return False
        
        topics = self.get_kafka_topics()
        if not topics:
            logger.error("[ERROR] No topics to subscribe to")
            return False
        
        if not self.create_kafka_consumer(topics):
            return False
        
        self.start_consuming()
        return True


def main():
    """Entry point"""
    
    control_db_config = {
        'host': os.getenv('ETL_DB_HOST'),
        'port': int(os.getenv('ETL_DB_PORT', 5432)),
        'dbname': os.getenv('ETL_DB_NAME'),
        'user': os.getenv('ETL_DB_USER'),
        'password': os.getenv('ETL_DB_PASSWORD')
    }
    
    neo4j_uri = os.getenv('NEO4J_URI')
    neo4j_user = os.getenv('NEO4J_USERNAME', 'neo4j')
    neo4j_password = os.getenv('NEO4J_PASSWORD')
    kafka_bootstrap_servers = os.getenv('KAFKA_BOOTSTRAP_SERVERS', 'localhost:9092')
    
    missing = []
    for key, value in control_db_config.items():
        if not value:
            missing.append(f"ETL_DB_{key.upper()}")
    if not neo4j_uri:
        missing.append('NEO4J_URI')
    if not neo4j_password:
        missing.append('NEO4J_PASSWORD')
    
    if missing:
        logger.error(f"[ERROR] Missing environment variables: {', '.join(missing)}")
        return
    
    consumer = CDCConsumer(
        control_db_config=control_db_config,
        neo4j_uri=neo4j_uri,
        neo4j_user=neo4j_user,
        neo4j_password=neo4j_password,
        kafka_bootstrap_servers=kafka_bootstrap_servers
    )
    
    consumer.run()


if __name__ == "__main__":
    main()
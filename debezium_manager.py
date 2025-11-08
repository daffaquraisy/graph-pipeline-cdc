"""
Debezium Connector Manager
===========================
Creates and manages Debezium connectors from etl_control_db configuration
"""

import psycopg2
from psycopg2.extras import RealDictCursor
import requests
import json
import os
import logging
from dotenv import load_dotenv

load_dotenv()

logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(levelname)s - %(message)s'
)
logger = logging.getLogger(__name__)


class DebeziumConnectorManager:
    """Manages Debezium connectors via REST API"""
    
    def __init__(self, control_db_config, debezium_url='http://localhost:8083'):
        self.control_db_config = control_db_config
        self.debezium_url = debezium_url
        self.control_conn = None
    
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
            logger.error(f"[ERROR] Failed to connect: {e}")
            return False
    
    def check_debezium_health(self):
        """Check if Debezium Connect is running"""
        try:
            response = requests.get(f"{self.debezium_url}/", timeout=5)
            if response.status_code == 200:
                logger.info(f"[OK] Debezium Connect is running at {self.debezium_url}")
                return True
            else:
                logger.error(f"[ERROR] Debezium returned status {response.status_code}")
                return False
        except Exception as e:
            logger.error(f"[ERROR] Cannot reach Debezium: {e}")
            logger.error(f"       Make sure Docker containers are running: docker-compose up -d")
            return False
    
    def list_existing_connectors(self):
        """List all existing connectors"""
        try:
            response = requests.get(f"{self.debezium_url}/connectors")
            if response.status_code == 200:
                connectors = response.json()
                logger.info(f"[OK] Existing connectors: {connectors}")
                return connectors
            return []
        except Exception as e:
            logger.error(f"[ERROR] Failed to list connectors: {e}")
            return []
    
    def delete_connector(self, connector_name):
        """Delete an existing connector"""
        try:
            response = requests.delete(f"{self.debezium_url}/connectors/{connector_name}")
            if response.status_code == 204:
                logger.info(f"[OK] Deleted connector: {connector_name}")
                return True
            else:
                logger.error(f"[ERROR] Failed to delete {connector_name}: {response.text}")
                return False
        except Exception as e:
            logger.error(f"[ERROR] Failed to delete connector: {e}")
            return False
    
    def create_connector(self, connector_config):
        """Create a new Debezium connector"""
        try:
            connector_name = connector_config['name']
            
            # Check if connector already exists
            existing = self.list_existing_connectors()
            if connector_name in existing:
                logger.info(f"[INFO] Connector {connector_name} already exists, deleting first...")
                self.delete_connector(connector_name)
            
            # Create new connector
            response = requests.post(
                f"{self.debezium_url}/connectors",
                headers={'Content-Type': 'application/json'},
                data=json.dumps(connector_config)
            )
            
            if response.status_code in [200, 201]:
                logger.info(f"[OK] Created connector: {connector_name}")
                return True
            else:
                logger.error(f"[ERROR] Failed to create connector: {response.status_code}")
                logger.error(f"       Response: {response.text}")
                return False
        except Exception as e:
            logger.error(f"[ERROR] Failed to create connector: {e}")
            return False
    
    def get_connector_status(self, connector_name):
        """Get status of a specific connector"""
        try:
            response = requests.get(f"{self.debezium_url}/connectors/{connector_name}/status")
            if response.status_code == 200:
                status = response.json()
                logger.info(f"\n[STATUS] {connector_name}:")
                logger.info(f"  State: {status['connector']['state']}")
                logger.info(f"  Worker: {status['connector']['worker_id']}")
                
                for task in status.get('tasks', []):
                    logger.info(f"  Task {task['id']}: {task['state']}")
                
                return status
            else:
                logger.error(f"[ERROR] Failed to get status: {response.text}")
                return None
        except Exception as e:
            logger.error(f"[ERROR] Failed to get status: {e}")
            return None
    
    def update_status_in_db(self, connector_name, status):
        """Update connector status in database"""
        try:
            state = status['connector']['state'] if status else 'UNKNOWN'
            
            with self.control_conn.cursor() as cur:
                cur.execute("""
                    UPDATE cdc_connectors
                    SET status = %s, last_status_check = NOW()
                    WHERE connector_name = %s
                """, (state, connector_name))
                self.control_conn.commit()
        except Exception as e:
            logger.error(f"[ERROR] Failed to update status: {e}")
            self.control_conn.rollback()
    
    def register_all_connectors(self):
        """Register all active connectors from database"""
        logger.info("\n" + "="*60)
        logger.info("Registering Debezium Connectors")
        logger.info("="*60 + "\n")
        
        if not self.connect_to_control_db():
            return False
        
        if not self.check_debezium_health():
            return False
        
        try:
            with self.control_conn.cursor(cursor_factory=RealDictCursor) as cur:
                cur.execute("""
                    SELECT connector_name, debezium_config
                    FROM cdc_connectors
                    WHERE is_active = true
                    ORDER BY connector_id
                """)
                connectors = cur.fetchall()
            
            if not connectors:
                logger.warning("[WARN] No active connectors found in database")
                return False
            
            success_count = 0
            for connector in connectors:
                connector_name = connector['connector_name']
                config = dict(connector['debezium_config'])
                
                logger.info(f"\n[CREATING] {connector_name}...")
                
                if self.create_connector(config):
                    success_count += 1
                    
                    import time
                    time.sleep(2)
                    
                    status = self.get_connector_status(connector_name)
                    self.update_status_in_db(connector_name, status)
            
            logger.info("\n" + "="*60)
            logger.info(f"Registration Complete: {success_count}/{len(connectors)} successful")
            logger.info("="*60 + "\n")
            
            return success_count == len(connectors)
            
        except Exception as e:
            logger.error(f"[ERROR] Failed to register connectors: {e}")
            return False
        
        finally:
            if self.control_conn:
                self.control_conn.close()
    
    def check_all_statuses(self):
        """Check status of all registered connectors"""
        logger.info("\n" + "="*60)
        logger.info("Checking Connector Statuses")
        logger.info("="*60 + "\n")
        
        if not self.connect_to_control_db():
            return False
        
        if not self.check_debezium_health():
            return False
        
        try:
            with self.control_conn.cursor(cursor_factory=RealDictCursor) as cur:
                cur.execute("""
                    SELECT connector_name
                    FROM cdc_connectors
                    WHERE is_active = true
                """)
                connectors = cur.fetchall()
            
            for connector in connectors:
                connector_name = connector['connector_name']
                status = self.get_connector_status(connector_name)
                self.update_status_in_db(connector_name, status)
            
            logger.info("\n" + "="*60)
            logger.info("Status Check Complete")
            logger.info("="*60 + "\n")
            
            return True
            
        finally:
            if self.control_conn:
                self.control_conn.close()


def main():
    """Entry point"""
    import sys
    
    control_db_config = {
        'host': os.getenv('ETL_DB_HOST'),
        'port': int(os.getenv('ETL_DB_PORT', 5432)),
        'dbname': os.getenv('ETL_DB_NAME'),
        'user': os.getenv('ETL_DB_USER'),
        'password': os.getenv('ETL_DB_PASSWORD')
    }
    
    debezium_url = os.getenv('DEBEZIUM_URL', 'http://localhost:8083')
    
    manager = DebeziumConnectorManager(control_db_config, debezium_url)
    
    command = sys.argv[1] if len(sys.argv) > 1 else 'register'
    
    if command == 'register':
        manager.register_all_connectors()
    elif command == 'status':
        manager.check_all_statuses()
    elif command == 'list':
        if manager.check_debezium_health():
            manager.list_existing_connectors()
    else:
        print("Usage: python debezium_manager.py [register|status|list]")
        print("  register - Create all connectors from database")
        print("  status   - Check status of all connectors")
        print("  list     - List all connectors")


if __name__ == "__main__":
    main()
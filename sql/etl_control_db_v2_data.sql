--
-- PostgreSQL database dump
--

-- Dumped from database version 15.1
-- Dumped by pg_dump version 15.1

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Data for Name: source_databases; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.source_databases VALUES (1, 'profiles_db', 'YOUR_IP', 5432, 'profiles_db', 'postgres', 'YOUR_PASS', true, NULL);
INSERT INTO public.source_databases VALUES (2, 'streaming_db', 'YOUR_IP', 5432, 'streaming_db', 'postgres', 'YOUR_PASS', true, NULL);
INSERT INTO public.source_databases VALUES (3, 'support_db', 'YOUR_IP', 5432, 'support_db', 'postgres', 'YOUR_PASS', true, NULL);


--
-- Data for Name: cdc_connectors; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.cdc_connectors VALUES (1, 1, 'connector-profiles-db', '{"name": "connector-profiles-db", "config": {"slot.name": "profiles_db_slot", "plugin.name": "pgoutput", "topic.prefix": "postgres-source-v1-profiles", "database.port": "5432", "database.user": "postgres", "key.converter": "org.apache.kafka.connect.json.JsonConverter", "connector.class": "io.debezium.connector.postgresql.PostgresConnector", "database.dbname": "profiles_db", "value.converter": "org.apache.kafka.connect.json.JsonConverter", "database.hostname": "YOUR_IP", "database.password": "123", "output.data.format": "JSON", "table.include.list": "public.accounts", "database.server.name": "postgres-source-v1-profiles", "tombstones.on.delete": "false", "key.converter.schemas.enable": "false", "value.converter.schemas.enable": "false"}}', 'postgres-source-v1-profiles', true, '2025-11-08 21:59:48.019276+07', '2025-11-08 22:53:09.48118+07', 'RUNNING');
INSERT INTO public.cdc_connectors VALUES (2, 3, 'connector-support-db', '{"name": "connector-support-db", "config": {"slot.name": "support_db_slot", "plugin.name": "pgoutput", "topic.prefix": "postgres-source-v1-support", "database.port": "5432", "database.user": "postgres", "key.converter": "org.apache.kafka.connect.json.JsonConverter", "connector.class": "io.debezium.connector.postgresql.PostgresConnector", "database.dbname": "support_db", "value.converter": "org.apache.kafka.connect.json.JsonConverter", "database.hostname": "YOUR_IP", "database.password": "123", "output.data.format": "JSON", "table.include.list": "public.tickets", "database.server.name": "postgres-source-v1-support", "tombstones.on.delete": "false", "key.converter.schemas.enable": "false", "value.converter.schemas.enable": "false"}}', 'postgres-source-v1-support', true, '2025-11-08 21:59:48.019276+07', '2025-11-08 22:53:14.382552+07', 'RUNNING');


--
-- Data for Name: cdc_run_logs; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.cdc_run_logs VALUES (1, '2025-11-08 22:55:52.823597+07', NULL, 'running', 0, NULL);
INSERT INTO public.cdc_run_logs VALUES (2, '2025-11-08 22:57:53.385465+07', NULL, 'running', 0, NULL);
INSERT INTO public.cdc_run_logs VALUES (3, '2025-11-08 22:58:18.992736+07', NULL, 'running', 0, NULL);
INSERT INTO public.cdc_run_logs VALUES (4, '2025-11-08 23:00:14.778676+07', '2025-11-08 23:08:13.308038+07', 'stopped', 0, NULL);
INSERT INTO public.cdc_run_logs VALUES (5, '2025-11-08 23:08:15.761328+07', '2025-11-08 23:09:35.544682+07', 'stopped', 0, NULL);
INSERT INTO public.cdc_run_logs VALUES (6, '2025-11-08 23:09:41.12709+07', '2025-11-08 23:10:44.433495+07', 'stopped', 0, NULL);
INSERT INTO public.cdc_run_logs VALUES (7, '2025-11-08 23:10:47.144982+07', '2025-11-08 23:26:28.086815+07', 'stopped', 4, NULL);


--
-- Data for Name: cdc_table_logs; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.cdc_table_logs VALUES (3, 2, 1, 'accounts', 'completed', false, true, '2025-11-08 22:57:53.401202+07', '2025-11-08 22:57:54.410369+07', 0, NULL);
INSERT INTO public.cdc_table_logs VALUES (4, 2, 3, 'tickets', 'completed', false, true, '2025-11-08 22:57:53.403407+07', '2025-11-08 22:57:54.412248+07', 0, NULL);
INSERT INTO public.cdc_table_logs VALUES (5, 3, 1, 'accounts', 'completed', false, true, '2025-11-08 22:58:19.016542+07', '2025-11-08 22:58:20.03124+07', 0, NULL);
INSERT INTO public.cdc_table_logs VALUES (6, 3, 3, 'tickets', 'completed', false, true, '2025-11-08 22:58:19.018295+07', '2025-11-08 22:58:20.038822+07', 0, NULL);
INSERT INTO public.cdc_table_logs VALUES (7, 4, 1, 'accounts', 'completed', false, true, '2025-11-08 23:00:14.80286+07', '2025-11-08 23:08:13.309487+07', 0, NULL);
INSERT INTO public.cdc_table_logs VALUES (8, 4, 3, 'tickets', 'completed', false, true, '2025-11-08 23:00:14.804734+07', '2025-11-08 23:08:13.311044+07', 0, NULL);
INSERT INTO public.cdc_table_logs VALUES (9, 5, 1, 'accounts', 'completed', false, true, '2025-11-08 23:08:15.779191+07', '2025-11-08 23:09:35.547295+07', 0, NULL);
INSERT INTO public.cdc_table_logs VALUES (10, 5, 3, 'tickets', 'completed', false, true, '2025-11-08 23:08:15.781031+07', '2025-11-08 23:09:35.549767+07', 0, NULL);
INSERT INTO public.cdc_table_logs VALUES (11, 6, 1, 'accounts', 'completed', false, true, '2025-11-08 23:09:41.149419+07', '2025-11-08 23:10:44.440219+07', 0, NULL);
INSERT INTO public.cdc_table_logs VALUES (12, 6, 3, 'tickets', 'completed', false, true, '2025-11-08 23:09:41.151465+07', '2025-11-08 23:10:44.44175+07', 0, NULL);
INSERT INTO public.cdc_table_logs VALUES (13, 7, 1, 'accounts', 'completed', false, true, '2025-11-08 23:10:47.164692+07', '2025-11-08 23:26:28.089502+07', 4, NULL);
INSERT INTO public.cdc_table_logs VALUES (14, 7, 3, 'tickets', 'completed', false, true, '2025-11-08 23:10:47.16674+07', '2025-11-08 23:26:28.092253+07', 0, NULL);


--
-- Data for Name: cypher_scripts; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- Data for Name: etl_run_logs; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- Data for Name: etl_table_logs; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- Data for Name: node_label_mappings; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.node_label_mappings VALUES (1, 'accounts', 'Account', 'account_id', true, true, NULL, NULL, true);
INSERT INTO public.node_label_mappings VALUES (1, 'subscriptions', 'Subscription', 'account_id', true, false, NULL, NULL, true);
INSERT INTO public.node_label_mappings VALUES (1, 'plans', 'Plan', 'plan_id', true, false, NULL, NULL, true);
INSERT INTO public.node_label_mappings VALUES (1, 'payment_methods', 'PaymentMethod', 'account_id', true, false, NULL, NULL, true);
INSERT INTO public.node_label_mappings VALUES (2, 'media_content', 'Media', 'media_id', true, false, NULL, NULL, true);
INSERT INTO public.node_label_mappings VALUES (2, 'play_events', 'PlayEvent', 'session_id', true, false, NULL, NULL, true);
INSERT INTO public.node_label_mappings VALUES (3, 'tickets', 'Ticket', 'ticket_id', true, true, NULL, NULL, true);
INSERT INTO public.node_label_mappings VALUES (3, 'ticket_tags', 'Tag', 'tag_id', true, false, NULL, NULL, true);
INSERT INTO public.node_label_mappings VALUES (3, 'ticket_tag_link', 'TicketTagLink', 'ticket_id', true, false, NULL, NULL, true);


--
-- Data for Name: field_exclusion_rules; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.field_exclusion_rules VALUES (1, 1, 'accounts', 'account_id', false, false, 'Used as primary key for Account node');
INSERT INTO public.field_exclusion_rules VALUES (2, 1, 'accounts', 'email', false, false, 'Used as property and for linking to support tickets');
INSERT INTO public.field_exclusion_rules VALUES (3, 1, 'accounts', 'hashed_password', true, true, 'CRITICAL PII. Do not load into graph.');
INSERT INTO public.field_exclusion_rules VALUES (4, 1, 'accounts', 'full_name', false, false, 'Used as property on Account node');
INSERT INTO public.field_exclusion_rules VALUES (5, 1, 'accounts', 'created_at', false, false, 'Used as property on Account node');
INSERT INTO public.field_exclusion_rules VALUES (6, 1, 'plans', 'plan_id', false, false, 'Used as primary key for Plan node');
INSERT INTO public.field_exclusion_rules VALUES (7, 1, 'plans', 'plan_name', false, false, 'Used as property on Plan node');
INSERT INTO public.field_exclusion_rules VALUES (8, 1, 'plans', 'monthly_fee', false, false, 'Used as property on Plan node');
INSERT INTO public.field_exclusion_rules VALUES (9, 1, 'plans', 'max_devices', false, false, 'Used as property on Plan node');
INSERT INTO public.field_exclusion_rules VALUES (10, 1, 'subscriptions', 'subscription_id', true, false, 'Noisy surrogate key. Relationship is what matters.');
INSERT INTO public.field_exclusion_rules VALUES (11, 1, 'subscriptions', 'account_id', false, false, 'Used to create SUBSCRIBED_TO relationship');
INSERT INTO public.field_exclusion_rules VALUES (12, 1, 'subscriptions', 'plan_id', false, false, 'Used to create SUBSCRIBED_TO relationship');
INSERT INTO public.field_exclusion_rules VALUES (13, 1, 'subscriptions', 'status', false, false, 'Used as property on SUBSCRIBED_TO relationship');
INSERT INTO public.field_exclusion_rules VALUES (14, 1, 'subscriptions', 'starts_at', false, false, 'Used as property on SUBSCRIBED_TO relationship');
INSERT INTO public.field_exclusion_rules VALUES (15, 1, 'subscriptions', 'renews_at', false, false, 'Used as property on SUBSCRIBED_TO relationship');
INSERT INTO public.field_exclusion_rules VALUES (16, 1, 'payment_methods', 'payment_method_id', true, false, 'Noisy surrogate key. We use fingerprint as the business key.');
INSERT INTO public.field_exclusion_rules VALUES (17, 1, 'payment_methods', 'account_id', false, false, 'Used to create OWNS relationship');
INSERT INTO public.field_exclusion_rules VALUES (18, 1, 'payment_methods', 'card_fingerprint', false, false, 'Used as primary key for PaymentMethod node');
INSERT INTO public.field_exclusion_rules VALUES (19, 1, 'payment_methods', 'card_type', false, false, 'Used as property on PaymentMethod node');
INSERT INTO public.field_exclusion_rules VALUES (20, 1, 'payment_methods', 'card_last_four', false, false, 'Used as property on PaymentMethod node');
INSERT INTO public.field_exclusion_rules VALUES (21, 2, 'media_content', 'media_id', false, false, 'Used as primary key for Media node');
INSERT INTO public.field_exclusion_rules VALUES (22, 2, 'media_content', 'title', false, false, 'Used as property on Media node');
INSERT INTO public.field_exclusion_rules VALUES (23, 2, 'media_content', 'genre', false, false, 'Used as property on Media node');
INSERT INTO public.field_exclusion_rules VALUES (24, 2, 'media_content', 'media_type', false, false, 'Used as property on Media node');
INSERT INTO public.field_exclusion_rules VALUES (25, 2, 'media_content', 'release_date', false, false, 'Used as property on Media node');
INSERT INTO public.field_exclusion_rules VALUES (26, 2, 'media_content', 'duration_minutes', false, false, 'Used as property on Media node');
INSERT INTO public.field_exclusion_rules VALUES (27, 2, 'play_events', 'event_id', true, false, 'Noisy high-volume surrogate key. Not needed for graph.');
INSERT INTO public.field_exclusion_rules VALUES (28, 2, 'play_events', 'session_id', false, false, 'Used as primary key for Session node');
INSERT INTO public.field_exclusion_rules VALUES (29, 2, 'play_events', 'account_id_from_token', false, false, 'Used to link Session to Account');
INSERT INTO public.field_exclusion_rules VALUES (30, 2, 'play_events', 'media_id', false, false, 'Used to link Session to Media');
INSERT INTO public.field_exclusion_rules VALUES (31, 2, 'play_events', 'event_timestamp', false, false, 'Used as property on relationship');
INSERT INTO public.field_exclusion_rules VALUES (32, 2, 'play_events', 'action', false, false, 'Used as property on PLAYED relationship');
INSERT INTO public.field_exclusion_rules VALUES (33, 2, 'play_events', 'ip_address', false, false, 'Used as primary key for IPAddress node');
INSERT INTO public.field_exclusion_rules VALUES (34, 2, 'play_events', 'device_fingerprint', false, false, 'Used as primary key for Device node');
INSERT INTO public.field_exclusion_rules VALUES (35, 3, 'tickets', 'ticket_id', false, false, 'Used as primary key for Ticket node');
INSERT INTO public.field_exclusion_rules VALUES (36, 3, 'tickets', 'customer_email', false, false, 'Used to link Ticket to Account');
INSERT INTO public.field_exclusion_rules VALUES (37, 3, 'tickets', 'agent_id', true, true, 'Internal employee data. Not relevant for customer graph.');
INSERT INTO public.field_exclusion_rules VALUES (38, 3, 'tickets', 'subject', false, false, 'Used as property on Ticket node');
INSERT INTO public.field_exclusion_rules VALUES (39, 3, 'tickets', 'status', false, false, 'Used as property on Ticket node');
INSERT INTO public.field_exclusion_rules VALUES (40, 3, 'tickets', 'created_at', false, false, 'Used as property on Ticket node');
INSERT INTO public.field_exclusion_rules VALUES (41, 3, 'tickets', 'last_updated_at', true, false, 'Noisy timestamp. Status is enough.');
INSERT INTO public.field_exclusion_rules VALUES (42, 3, 'ticket_tags', 'tag_id', true, false, 'Noisy surrogate key. Tag name is the business key.');
INSERT INTO public.field_exclusion_rules VALUES (43, 3, 'ticket_tags', 'tag_name', false, false, 'Used as primary key for Tag node');
INSERT INTO public.field_exclusion_rules VALUES (44, 3, 'ticket_tag_link', 'ticket_id', false, false, 'Used to create IS_TAGGED_AS relationship');
INSERT INTO public.field_exclusion_rules VALUES (45, 3, 'ticket_tag_link', 'tag_id', false, false, 'Used to create IS_TAGGED_AS relationship');


--
-- Data for Name: relationship_mappings; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.relationship_mappings VALUES (1, 'profiles_db', 'HAS_SUBSCRIPTION', 'Account', 'Subscription', 'a.account_id = s.account_id', NULL, NULL, true, 1, 'Links accounts to their subscriptions');
INSERT INTO public.relationship_mappings VALUES (2, 'profiles_db', 'SUBSCRIBED_TO', 'Subscription', 'Plan', 's.plan_id = p.plan_id', NULL, NULL, true, 2, 'Links subscriptions to their plans');
INSERT INTO public.relationship_mappings VALUES (3, 'profiles_db', 'HAS_PAYMENT_METHOD', 'Account', 'PaymentMethod', 'a.account_id = pm.account_id', NULL, NULL, true, 3, 'Links accounts to their payment methods');
INSERT INTO public.relationship_mappings VALUES (4, 'streaming_db', 'PLAYED', 'PlayEvent', 'Media', 'p.media_id = m.media_id', NULL, NULL, true, 4, 'Links play events to media content');
INSERT INTO public.relationship_mappings VALUES (5, 'streaming_db', 'WATCHED', 'Account', 'PlayEvent', 'pe.account_id_from_token = a.account_id', NULL, NULL, true, 5, 'Links accounts to their play events');
INSERT INTO public.relationship_mappings VALUES (6, 'support_db', 'TAGGED_WITH', 'Ticket', 'Tag', 't.ticket_id = link.ticket_id AND link.tag_id = tag.tag_id', 'ticket_tag_link', 'TicketTagLink', true, 6, 'Links tickets to tags via junction table');
INSERT INTO public.relationship_mappings VALUES (7, 'support_db', 'SUBMITTED', 'Account', 'Ticket', 't.customer_email = a.email', NULL, NULL, true, 7, 'Links accounts to their tickets via email');


--
-- Name: cdc_connectors_connector_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.cdc_connectors_connector_id_seq', 2, true);


--
-- Name: cdc_run_logs_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.cdc_run_logs_log_id_seq', 7, true);


--
-- Name: cdc_table_logs_table_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.cdc_table_logs_table_log_id_seq', 14, true);


--
-- Name: cypher_scripts_script_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.cypher_scripts_script_id_seq', 1, false);


--
-- Name: etl_run_logs_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.etl_run_logs_log_id_seq', 1, false);


--
-- Name: etl_table_logs_table_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.etl_table_logs_table_log_id_seq', 1, false);


--
-- Name: field_exclusion_rules_rule_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.field_exclusion_rules_rule_id_seq', 45, true);


--
-- Name: relationship_mappings_relationship_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.relationship_mappings_relationship_id_seq', 7, true);


--
-- Name: source_databases_source_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.source_databases_source_id_seq', 3, true);


--
-- PostgreSQL database dump complete
--


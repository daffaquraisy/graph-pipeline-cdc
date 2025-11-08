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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: cdc_connectors; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cdc_connectors (
    connector_id integer NOT NULL,
    source_id integer NOT NULL,
    connector_name character varying(255) NOT NULL,
    debezium_config jsonb NOT NULL,
    kafka_topic_prefix character varying(255) NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    last_status_check timestamp with time zone,
    status character varying(50)
);


ALTER TABLE public.cdc_connectors OWNER TO postgres;

--
-- Name: cdc_connectors_connector_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.cdc_connectors_connector_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.cdc_connectors_connector_id_seq OWNER TO postgres;

--
-- Name: cdc_connectors_connector_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.cdc_connectors_connector_id_seq OWNED BY public.cdc_connectors.connector_id;


--
-- Name: cdc_run_logs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cdc_run_logs (
    log_id integer NOT NULL,
    run_start_time timestamp with time zone DEFAULT now() NOT NULL,
    run_end_time timestamp with time zone,
    status character varying(50) DEFAULT 'running'::character varying NOT NULL,
    total_messages_processed integer DEFAULT 0,
    error_message text
);


ALTER TABLE public.cdc_run_logs OWNER TO postgres;

--
-- Name: cdc_run_logs_log_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.cdc_run_logs_log_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.cdc_run_logs_log_id_seq OWNER TO postgres;

--
-- Name: cdc_run_logs_log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.cdc_run_logs_log_id_seq OWNED BY public.cdc_run_logs.log_id;


--
-- Name: cdc_table_logs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cdc_table_logs (
    table_log_id integer NOT NULL,
    log_id integer NOT NULL,
    source_id integer NOT NULL,
    table_name character varying(255) NOT NULL,
    status character varying(50) DEFAULT 'pending'::character varying NOT NULL,
    is_progressing boolean DEFAULT false,
    is_done boolean DEFAULT false,
    start_time timestamp with time zone,
    end_time timestamp with time zone,
    messages_processed integer DEFAULT 0,
    error_message text
);


ALTER TABLE public.cdc_table_logs OWNER TO postgres;

--
-- Name: cdc_table_logs_table_log_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.cdc_table_logs_table_log_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.cdc_table_logs_table_log_id_seq OWNER TO postgres;

--
-- Name: cdc_table_logs_table_log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.cdc_table_logs_table_log_id_seq OWNED BY public.cdc_table_logs.table_log_id;


--
-- Name: cypher_scripts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cypher_scripts (
    script_id integer NOT NULL,
    script_name character varying(255) NOT NULL,
    file_path character varying(1024) NOT NULL,
    file_size_kb integer,
    last_updated_at timestamp with time zone,
    last_run_time timestamp with time zone
);


ALTER TABLE public.cypher_scripts OWNER TO postgres;

--
-- Name: cypher_scripts_script_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.cypher_scripts_script_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.cypher_scripts_script_id_seq OWNER TO postgres;

--
-- Name: cypher_scripts_script_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.cypher_scripts_script_id_seq OWNED BY public.cypher_scripts.script_id;


--
-- Name: etl_run_logs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.etl_run_logs (
    log_id integer NOT NULL,
    run_start_time timestamp with time zone DEFAULT now() NOT NULL,
    run_end_time timestamp with time zone,
    status character varying(50) DEFAULT 'running'::character varying NOT NULL,
    total_rows_processed integer DEFAULT 0,
    error_message text
);


ALTER TABLE public.etl_run_logs OWNER TO postgres;

--
-- Name: etl_run_logs_log_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.etl_run_logs_log_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.etl_run_logs_log_id_seq OWNER TO postgres;

--
-- Name: etl_run_logs_log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.etl_run_logs_log_id_seq OWNED BY public.etl_run_logs.log_id;


--
-- Name: etl_table_logs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.etl_table_logs (
    table_log_id integer NOT NULL,
    log_id integer NOT NULL,
    source_id integer NOT NULL,
    table_name character varying(255) NOT NULL,
    status character varying(50) DEFAULT 'pending'::character varying NOT NULL,
    is_progressing boolean DEFAULT false,
    is_done boolean DEFAULT false,
    start_time timestamp with time zone,
    end_time timestamp with time zone,
    rows_processed integer DEFAULT 0,
    error_message text
);


ALTER TABLE public.etl_table_logs OWNER TO postgres;

--
-- Name: etl_table_logs_table_log_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.etl_table_logs_table_log_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.etl_table_logs_table_log_id_seq OWNER TO postgres;

--
-- Name: etl_table_logs_table_log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.etl_table_logs_table_log_id_seq OWNED BY public.etl_table_logs.table_log_id;


--
-- Name: field_exclusion_rules; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.field_exclusion_rules (
    rule_id integer NOT NULL,
    source_id integer NOT NULL,
    table_name character varying(255) NOT NULL,
    column_name character varying(255) NOT NULL,
    is_batch_excluded boolean DEFAULT false NOT NULL,
    is_cdc_excluded boolean DEFAULT false NOT NULL,
    reason text
);


ALTER TABLE public.field_exclusion_rules OWNER TO postgres;

--
-- Name: field_exclusion_rules_rule_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.field_exclusion_rules_rule_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.field_exclusion_rules_rule_id_seq OWNER TO postgres;

--
-- Name: field_exclusion_rules_rule_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.field_exclusion_rules_rule_id_seq OWNED BY public.field_exclusion_rules.rule_id;


--
-- Name: node_label_mappings; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.node_label_mappings (
    source_id integer NOT NULL,
    table_name character varying(255) NOT NULL,
    node_label character varying(255) NOT NULL,
    source_primary_key character varying(255) NOT NULL,
    is_batch_enabled boolean DEFAULT true NOT NULL,
    is_cdc_enabled boolean DEFAULT false NOT NULL,
    kafka_topic_name character varying(255),
    description text,
    is_active boolean DEFAULT true NOT NULL
);


ALTER TABLE public.node_label_mappings OWNER TO postgres;

--
-- Name: relationship_mappings; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.relationship_mappings (
    relationship_id integer NOT NULL,
    source_db character varying(100) NOT NULL,
    relationship_type character varying(255) NOT NULL,
    from_label character varying(255) NOT NULL,
    to_label character varying(255) NOT NULL,
    join_condition text NOT NULL,
    junction_table character varying(255),
    junction_label character varying(255),
    is_active boolean DEFAULT true NOT NULL,
    execution_order integer DEFAULT 100,
    description text
);


ALTER TABLE public.relationship_mappings OWNER TO postgres;

--
-- Name: relationship_mappings_relationship_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.relationship_mappings_relationship_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.relationship_mappings_relationship_id_seq OWNER TO postgres;

--
-- Name: relationship_mappings_relationship_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.relationship_mappings_relationship_id_seq OWNED BY public.relationship_mappings.relationship_id;


--
-- Name: source_databases; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.source_databases (
    source_id integer NOT NULL,
    source_name character varying(100) NOT NULL,
    db_host character varying(255) NOT NULL,
    db_port integer NOT NULL,
    db_name character varying(100) NOT NULL,
    db_user character varying(100) NOT NULL,
    db_password text NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    last_accessed timestamp with time zone
);


ALTER TABLE public.source_databases OWNER TO postgres;

--
-- Name: source_databases_source_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.source_databases_source_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.source_databases_source_id_seq OWNER TO postgres;

--
-- Name: source_databases_source_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.source_databases_source_id_seq OWNED BY public.source_databases.source_id;


--
-- Name: cdc_connectors connector_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cdc_connectors ALTER COLUMN connector_id SET DEFAULT nextval('public.cdc_connectors_connector_id_seq'::regclass);


--
-- Name: cdc_run_logs log_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cdc_run_logs ALTER COLUMN log_id SET DEFAULT nextval('public.cdc_run_logs_log_id_seq'::regclass);


--
-- Name: cdc_table_logs table_log_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cdc_table_logs ALTER COLUMN table_log_id SET DEFAULT nextval('public.cdc_table_logs_table_log_id_seq'::regclass);


--
-- Name: cypher_scripts script_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cypher_scripts ALTER COLUMN script_id SET DEFAULT nextval('public.cypher_scripts_script_id_seq'::regclass);


--
-- Name: etl_run_logs log_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.etl_run_logs ALTER COLUMN log_id SET DEFAULT nextval('public.etl_run_logs_log_id_seq'::regclass);


--
-- Name: etl_table_logs table_log_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.etl_table_logs ALTER COLUMN table_log_id SET DEFAULT nextval('public.etl_table_logs_table_log_id_seq'::regclass);


--
-- Name: field_exclusion_rules rule_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.field_exclusion_rules ALTER COLUMN rule_id SET DEFAULT nextval('public.field_exclusion_rules_rule_id_seq'::regclass);


--
-- Name: relationship_mappings relationship_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.relationship_mappings ALTER COLUMN relationship_id SET DEFAULT nextval('public.relationship_mappings_relationship_id_seq'::regclass);


--
-- Name: source_databases source_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.source_databases ALTER COLUMN source_id SET DEFAULT nextval('public.source_databases_source_id_seq'::regclass);


--
-- Name: cdc_connectors cdc_connectors_connector_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cdc_connectors
    ADD CONSTRAINT cdc_connectors_connector_name_key UNIQUE (connector_name);


--
-- Name: cdc_connectors cdc_connectors_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cdc_connectors
    ADD CONSTRAINT cdc_connectors_pkey PRIMARY KEY (connector_id);


--
-- Name: cdc_run_logs cdc_run_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cdc_run_logs
    ADD CONSTRAINT cdc_run_logs_pkey PRIMARY KEY (log_id);


--
-- Name: cdc_table_logs cdc_table_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cdc_table_logs
    ADD CONSTRAINT cdc_table_logs_pkey PRIMARY KEY (table_log_id);


--
-- Name: cypher_scripts cypher_scripts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cypher_scripts
    ADD CONSTRAINT cypher_scripts_pkey PRIMARY KEY (script_id);


--
-- Name: cypher_scripts cypher_scripts_script_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cypher_scripts
    ADD CONSTRAINT cypher_scripts_script_name_key UNIQUE (script_name);


--
-- Name: etl_run_logs etl_run_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.etl_run_logs
    ADD CONSTRAINT etl_run_logs_pkey PRIMARY KEY (log_id);


--
-- Name: etl_table_logs etl_table_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.etl_table_logs
    ADD CONSTRAINT etl_table_logs_pkey PRIMARY KEY (table_log_id);


--
-- Name: field_exclusion_rules field_exclusion_rules_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.field_exclusion_rules
    ADD CONSTRAINT field_exclusion_rules_pkey PRIMARY KEY (rule_id);


--
-- Name: field_exclusion_rules field_exclusion_rules_source_id_table_name_column_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.field_exclusion_rules
    ADD CONSTRAINT field_exclusion_rules_source_id_table_name_column_name_key UNIQUE (source_id, table_name, column_name);


--
-- Name: node_label_mappings node_label_mappings_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.node_label_mappings
    ADD CONSTRAINT node_label_mappings_pkey PRIMARY KEY (source_id, table_name);


--
-- Name: relationship_mappings relationship_mappings_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.relationship_mappings
    ADD CONSTRAINT relationship_mappings_pkey PRIMARY KEY (relationship_id);


--
-- Name: source_databases source_databases_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.source_databases
    ADD CONSTRAINT source_databases_pkey PRIMARY KEY (source_id);


--
-- Name: source_databases source_databases_source_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.source_databases
    ADD CONSTRAINT source_databases_source_name_key UNIQUE (source_name);


--
-- Name: cdc_connectors cdc_connectors_source_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cdc_connectors
    ADD CONSTRAINT cdc_connectors_source_id_fkey FOREIGN KEY (source_id) REFERENCES public.source_databases(source_id) ON DELETE CASCADE;


--
-- Name: cdc_table_logs cdc_table_logs_log_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cdc_table_logs
    ADD CONSTRAINT cdc_table_logs_log_id_fkey FOREIGN KEY (log_id) REFERENCES public.cdc_run_logs(log_id) ON DELETE CASCADE;


--
-- Name: cdc_table_logs cdc_table_logs_source_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cdc_table_logs
    ADD CONSTRAINT cdc_table_logs_source_id_fkey FOREIGN KEY (source_id) REFERENCES public.source_databases(source_id);


--
-- Name: etl_table_logs etl_table_logs_log_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.etl_table_logs
    ADD CONSTRAINT etl_table_logs_log_id_fkey FOREIGN KEY (log_id) REFERENCES public.etl_run_logs(log_id) ON DELETE CASCADE;


--
-- Name: etl_table_logs etl_table_logs_source_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.etl_table_logs
    ADD CONSTRAINT etl_table_logs_source_id_fkey FOREIGN KEY (source_id) REFERENCES public.source_databases(source_id);


--
-- Name: field_exclusion_rules field_exclusion_rules_source_id_table_name_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.field_exclusion_rules
    ADD CONSTRAINT field_exclusion_rules_source_id_table_name_fkey FOREIGN KEY (source_id, table_name) REFERENCES public.node_label_mappings(source_id, table_name) ON DELETE CASCADE;


--
-- Name: node_label_mappings node_label_mappings_source_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.node_label_mappings
    ADD CONSTRAINT node_label_mappings_source_id_fkey FOREIGN KEY (source_id) REFERENCES public.source_databases(source_id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--


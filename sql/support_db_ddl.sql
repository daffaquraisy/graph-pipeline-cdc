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
-- Name: ticket_tag_link; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ticket_tag_link (
    ticket_id character varying(20) NOT NULL,
    tag_id integer NOT NULL
);


ALTER TABLE public.ticket_tag_link OWNER TO postgres;

--
-- Name: TABLE ticket_tag_link; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.ticket_tag_link IS 'Links tickets to one or more tags.';


--
-- Name: COLUMN ticket_tag_link.ticket_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.ticket_tag_link.ticket_id IS 'Foreign key to the tickets table.';


--
-- Name: COLUMN ticket_tag_link.tag_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.ticket_tag_link.tag_id IS 'Foreign key to the ticket_tags table.';


--
-- Name: ticket_tags; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ticket_tags (
    tag_id integer NOT NULL,
    tag_name character varying(50) NOT NULL
);


ALTER TABLE public.ticket_tags OWNER TO postgres;

--
-- Name: TABLE ticket_tags; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.ticket_tags IS 'A dimension table of pre-defined tags for categorizing tickets.';


--
-- Name: COLUMN ticket_tags.tag_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.ticket_tags.tag_id IS 'Unique identifier for the tag. Primary Key.';


--
-- Name: COLUMN ticket_tags.tag_name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.ticket_tags.tag_name IS 'The text of the tag (e.g., "Account Hacked").';


--
-- Name: ticket_tags_tag_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.ticket_tags_tag_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.ticket_tags_tag_id_seq OWNER TO postgres;

--
-- Name: ticket_tags_tag_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.ticket_tags_tag_id_seq OWNED BY public.ticket_tags.tag_id;


--
-- Name: tickets; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tickets (
    ticket_id character varying(20) NOT NULL,
    customer_email character varying(255) NOT NULL,
    agent_id integer NOT NULL,
    subject text NOT NULL,
    status character varying(20) NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    last_updated_at timestamp with time zone
);


ALTER TABLE public.tickets OWNER TO postgres;

--
-- Name: TABLE tickets; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.tickets IS 'Stores all customer support tickets.';


--
-- Name: COLUMN tickets.ticket_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tickets.ticket_id IS 'The unique identifier for the support ticket. Primary Key.';


--
-- Name: COLUMN tickets.customer_email; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tickets.customer_email IS 'The email of the customer who filed the ticket. This is our link to profiles_db.accounts.';


--
-- Name: COLUMN tickets.agent_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tickets.agent_id IS 'The ID of the support agent handling the ticket.';


--
-- Name: COLUMN tickets.subject; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tickets.subject IS 'The subject line of the support request.';


--
-- Name: COLUMN tickets.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tickets.status IS 'The current status of the ticket.';


--
-- Name: COLUMN tickets.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tickets.created_at IS 'Timestamp when the ticket was created.';


--
-- Name: COLUMN tickets.last_updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tickets.last_updated_at IS 'Timestamp of the last modification.';


--
-- Name: ticket_tags tag_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_tags ALTER COLUMN tag_id SET DEFAULT nextval('public.ticket_tags_tag_id_seq'::regclass);


--
-- Name: ticket_tag_link ticket_tag_link_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_tag_link
    ADD CONSTRAINT ticket_tag_link_pkey PRIMARY KEY (ticket_id, tag_id);


--
-- Name: ticket_tags ticket_tags_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_tags
    ADD CONSTRAINT ticket_tags_pkey PRIMARY KEY (tag_id);


--
-- Name: ticket_tags ticket_tags_tag_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_tags
    ADD CONSTRAINT ticket_tags_tag_name_key UNIQUE (tag_name);


--
-- Name: tickets tickets_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tickets
    ADD CONSTRAINT tickets_pkey PRIMARY KEY (ticket_id);


--
-- Name: ticket_tag_link ticket_tag_link_tag_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_tag_link
    ADD CONSTRAINT ticket_tag_link_tag_id_fkey FOREIGN KEY (tag_id) REFERENCES public.ticket_tags(tag_id);


--
-- Name: ticket_tag_link ticket_tag_link_ticket_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_tag_link
    ADD CONSTRAINT ticket_tag_link_ticket_id_fkey FOREIGN KEY (ticket_id) REFERENCES public.tickets(ticket_id);


--
-- Name: dbz_publication; Type: PUBLICATION; Schema: -; Owner: postgres
--

CREATE PUBLICATION dbz_publication FOR ALL TABLES WITH (publish = 'insert, update, delete, truncate');


ALTER PUBLICATION dbz_publication OWNER TO postgres;

--
-- PostgreSQL database dump complete
--


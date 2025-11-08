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
-- Name: media_content; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.media_content (
    media_id character varying(50) NOT NULL,
    title character varying(255) NOT NULL,
    media_type character varying(20) NOT NULL,
    genre character varying(50),
    release_date date,
    duration_minutes integer
);


ALTER TABLE public.media_content OWNER TO postgres;

--
-- Name: TABLE media_content; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.media_content IS 'The master catalog of all streamable media (movies, shows, etc.).';


--
-- Name: COLUMN media_content.media_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.media_content.media_id IS 'Unique identifier for the media. Primary Key.';


--
-- Name: COLUMN media_content.title; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.media_content.title IS 'The title of the movie or show.';


--
-- Name: COLUMN media_content.media_type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.media_content.media_type IS 'The type of content (e.g., "Movie", "Show").';


--
-- Name: COLUMN media_content.genre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.media_content.genre IS 'The primary genre (e.g., "Sci-Fi", "Documentary").';


--
-- Name: COLUMN media_content.release_date; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.media_content.release_date IS 'The original air/release date of the content.';


--
-- Name: COLUMN media_content.duration_minutes; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.media_content.duration_minutes IS 'The total runtime of the media in minutes.';


--
-- Name: play_events; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.play_events (
    event_id bigint NOT NULL,
    session_id character varying(100) NOT NULL,
    account_id_from_token uuid NOT NULL,
    media_id character varying(50) NOT NULL,
    event_timestamp timestamp with time zone DEFAULT now() NOT NULL,
    action character varying(20) NOT NULL,
    ip_address inet NOT NULL,
    device_fingerprint character varying(100) NOT NULL
);


ALTER TABLE public.play_events OWNER TO postgres;

--
-- Name: TABLE play_events; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.play_events IS 'High-volume event log of all playback activity.';


--
-- Name: COLUMN play_events.event_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.play_events.event_id IS 'Unique identifier for the event. Primary Key.';


--
-- Name: COLUMN play_events.session_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.play_events.session_id IS 'Identifier for a single streaming session, can contain multiple events.';


--
-- Name: COLUMN play_events.account_id_from_token; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.play_events.account_id_from_token IS 'The account_id from the user''s auth token. This links to profiles_db.';


--
-- Name: COLUMN play_events.media_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.play_events.media_id IS 'Foreign key linking to the media_content table.';


--
-- Name: COLUMN play_events.event_timestamp; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.play_events.event_timestamp IS 'The exact timestamp the event occurred.';


--
-- Name: COLUMN play_events.action; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.play_events.action IS 'The type of playback event (e.g., "START", "PAUSE", "FINISH").';


--
-- Name: COLUMN play_events.ip_address; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.play_events.ip_address IS 'The IP address of the client device. Key node for fraud detection.';


--
-- Name: COLUMN play_events.device_fingerprint; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.play_events.device_fingerprint IS 'A unique hash of the client device. Key node for fraud detection.';


--
-- Name: play_events_event_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.play_events_event_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.play_events_event_id_seq OWNER TO postgres;

--
-- Name: play_events_event_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.play_events_event_id_seq OWNED BY public.play_events.event_id;


--
-- Name: play_events event_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.play_events ALTER COLUMN event_id SET DEFAULT nextval('public.play_events_event_id_seq'::regclass);


--
-- Name: media_content media_content_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.media_content
    ADD CONSTRAINT media_content_pkey PRIMARY KEY (media_id);


--
-- Name: play_events play_events_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.play_events
    ADD CONSTRAINT play_events_pkey PRIMARY KEY (event_id);


--
-- Name: play_events play_events_media_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.play_events
    ADD CONSTRAINT play_events_media_id_fkey FOREIGN KEY (media_id) REFERENCES public.media_content(media_id);


--
-- PostgreSQL database dump complete
--


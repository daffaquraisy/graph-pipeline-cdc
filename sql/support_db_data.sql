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
-- Data for Name: ticket_tags; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.ticket_tags VALUES (1, 'Billing Issue');
INSERT INTO public.ticket_tags VALUES (2, 'Buffering');
INSERT INTO public.ticket_tags VALUES (3, 'Account Hacked');
INSERT INTO public.ticket_tags VALUES (4, 'Password Reset');
INSERT INTO public.ticket_tags VALUES (5, 'Billing');
INSERT INTO public.ticket_tags VALUES (6, 'Technical');
INSERT INTO public.ticket_tags VALUES (7, 'Content');
INSERT INTO public.ticket_tags VALUES (8, 'Account');
INSERT INTO public.ticket_tags VALUES (9, 'Playback');
INSERT INTO public.ticket_tags VALUES (10, 'Quality');
INSERT INTO public.ticket_tags VALUES (11, 'Cancel');
INSERT INTO public.ticket_tags VALUES (12, 'Upgrade');


--
-- Data for Name: tickets; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.tickets VALUES ('T-1001', 'alice@example.com', 10, 'Wrongly charged for my plan', 'Closed', '2025-10-23 16:52:24.375792+07', NULL);
INSERT INTO public.tickets VALUES ('T-1002', 'bob@example.com', 12, 'Video keeps buffering on my TV', 'Open', '2025-10-31 16:52:24.375792+07', NULL);
INSERT INTO public.tickets VALUES ('T-1003', 'carol@example.com', 10, 'My account was hacked!! Urgent!', 'Open', '2025-11-02 15:52:24.375792+07', NULL);
INSERT INTO public.tickets VALUES ('TKT-2025-00001', 'john.smith@email.com', 101, 'Cannot play video on my device', 'resolved', '2025-01-10 16:30:00+07', '2025-01-10 21:20:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00002', 'emma.johnson@email.com', 102, 'Billing issue - double charged', 'closed', '2025-01-11 17:15:00+07', '2025-01-11 23:45:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00003', 'michael.brown@email.com', 103, 'Video quality is poor', 'resolved', '2025-01-12 18:00:00+07', '2025-01-12 22:30:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00004', 'sophia.davis@email.com', 101, 'Want to upgrade to Premium plan', 'closed', '2025-01-13 15:45:00+07', '2025-01-13 17:20:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00005', 'james.wilson@email.com', 104, 'Missing content from library', 'in_progress', '2025-01-14 21:20:00+07', '2025-01-15 16:10:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00006', 'olivia.moore@email.com', 102, 'How to cancel subscription', 'resolved', '2025-01-15 20:30:00+07', '2025-01-16 00:00:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00007', 'william.taylor@email.com', 105, 'Account login issues', 'closed', '2025-01-16 16:00:00+07', '2025-01-16 18:45:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00008', 'ava.anderson@email.com', 103, 'Playback keeps buffering', 'resolved', '2025-01-17 22:20:00+07', '2025-01-18 01:30:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00009', 'robert.thomas@email.com', 101, 'Payment method update', 'closed', '2025-01-18 17:45:00+07', '2025-01-18 19:15:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00010', 'isabella.jackson@email.com', 104, 'Cannot find specific movie', 'open', '2025-01-19 23:30:00+07', '2025-01-19 23:30:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00011', 'david.white@email.com', 102, 'Audio sync issue', 'in_progress', '2025-01-20 18:15:00+07', '2025-01-21 15:40:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00012', 'mia.harris@email.com', 105, 'Refund request', 'resolved', '2025-01-21 15:30:00+07', '2025-01-21 21:20:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00013', 'joseph.martin@email.com', 103, 'App crashes on startup', 'closed', '2025-01-22 21:00:00+07', '2025-01-23 00:30:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00014', 'charlotte.thompson@email.com', 101, 'Download feature not working', 'resolved', '2025-01-23 16:45:00+07', '2025-01-23 20:15:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00015', 'charles.garcia@email.com', 104, 'Want to downgrade plan', 'closed', '2025-01-24 22:20:00+07', '2025-01-24 23:50:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00016', 'amelia.martinez@email.com', 102, 'Subtitles not available', 'open', '2025-01-25 17:30:00+07', '2025-01-25 17:30:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00017', 'daniel.robinson@email.com', 105, 'Account hacked', 'in_progress', '2025-01-26 19:00:00+07', '2025-01-27 16:15:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00018', 'harper.clark@email.com', 103, 'HD quality not working', 'resolved', '2025-01-27 20:45:00+07', '2025-01-27 23:20:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00019', 'matthew.rodriguez@email.com', 101, 'Charged after cancellation', 'closed', '2025-01-28 15:15:00+07', '2025-01-28 22:30:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00020', 'evelyn.lewis@email.com', 104, 'Content recommendation issue', 'resolved', '2025-01-29 21:30:00+07', '2025-01-30 00:45:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00021', 'christopher.lee@email.com', 102, 'Multiple device limit reached', 'open', '2025-01-30 18:00:00+07', '2025-01-30 18:00:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00022', 'abigail.walker@email.com', 105, 'Video won''t load', 'in_progress', '2025-01-31 16:30:00+07', '2025-02-01 15:20:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00023', 'andrew.hall@email.com', 103, 'Invoice needed for expense', 'closed', '2025-02-01 22:45:00+07', '2025-02-02 00:10:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00024', 'emily.allen@email.com', 101, 'Cannot change password', 'resolved', '2025-02-02 17:20:00+07', '2025-02-02 19:50:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00025', 'joshua.young@email.com', 104, 'Series episodes missing', 'open', '2025-02-03 20:15:00+07', '2025-02-03 20:15:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00026', 'elizabeth.hernandez@email.com', 102, 'Black screen issue', 'in_progress', '2025-02-04 15:40:00+07', '2025-02-05 16:30:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00027', 'ryan.king@email.com', 105, 'Student discount inquiry', 'resolved', '2025-02-05 21:55:00+07', '2025-02-05 23:20:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00028', 'sofia.wright@email.com', 103, 'Chromecast not working', 'closed', '2025-02-06 18:30:00+07', '2025-02-06 21:45:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00029', 'nathan.lopez@email.com', 101, 'Family sharing setup', 'resolved', '2025-02-07 16:15:00+07', '2025-02-07 18:40:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00030', 'grace.hill@email.com', 104, 'Wrong language audio', 'open', '2025-02-08 22:00:00+07', '2025-02-08 22:00:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00031', 'ethan.scott@email.com', 102, 'Profile got deleted', 'in_progress', '2025-02-09 17:45:00+07', '2025-02-10 15:55:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00032', 'chloe.green@email.com', 105, 'Error code 1001', 'resolved', '2025-02-10 20:20:00+07', '2025-02-10 22:50:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00033', 'alexander.adams@email.com', 103, 'Promo code not working', 'closed', '2025-02-11 15:30:00+07', '2025-02-11 17:05:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00034', 'lily.baker@email.com', 101, 'Watchlist disappeared', 'resolved', '2025-02-12 21:40:00+07', '2025-02-13 00:15:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00035', 'benjamin.gonzalez@email.com', 104, 'Freezing during playback', 'open', '2025-02-13 18:25:00+07', '2025-02-13 18:25:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00036', 'zoey.nelson@email.com', 102, 'Annual billing question', 'in_progress', '2025-02-14 16:50:00+07', '2025-02-15 15:10:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00037', 'samuel.carter@email.com', 105, 'Smart TV compatibility', 'resolved', '2025-02-15 22:10:00+07', '2025-02-16 00:35:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00038', 'hannah.mitchell@email.com', 103, 'Continue watching broken', 'closed', '2025-02-16 17:35:00+07', '2025-02-16 20:00:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00039', 'lucas.perez@email.com', 101, 'Need receipt', 'resolved', '2025-02-17 19:15:00+07', '2025-02-17 20:40:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00040', 'victoria.roberts@email.com', 104, 'Parental controls help', 'open', '2025-02-18 15:20:00+07', '2025-02-18 15:20:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00041', 'jack.turner@email.com', 102, 'No sound on iPad', 'in_progress', '2025-02-19 21:30:00+07', '2025-02-20 16:00:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00042', 'aria.phillips@email.com', 105, 'Change email address', 'resolved', '2025-02-20 18:50:00+07', '2025-02-20 21:20:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00043', 'henry.campbell@email.com', 103, 'Autoplay settings', 'closed', '2025-02-21 16:05:00+07', '2025-02-21 17:30:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00044', 'scarlett.parker@email.com', 101, 'Content not loading', 'resolved', '2025-02-22 22:35:00+07', '2025-02-23 01:10:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00045', 'sebastian.evans@email.com', 104, 'Gift subscription inquiry', 'open', '2025-02-23 17:15:00+07', '2025-02-23 17:15:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00046', 'madison.edwards@email.com', 102, 'Download limit exceeded', 'in_progress', '2025-02-24 20:40:00+07', '2025-02-25 15:25:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00047', 'logan.collins@email.com', 105, 'VPN blocking content', 'resolved', '2025-02-25 15:55:00+07', '2025-02-25 18:30:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00048', 'layla.stewart@email.com', 103, 'Resolution keeps changing', 'closed', '2025-02-26 21:20:00+07', '2025-02-26 23:45:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00049', 'owen.sanchez@email.com', 101, 'Corporate account setup', 'resolved', '2025-02-27 17:30:00+07', '2025-02-27 20:50:00+07');
INSERT INTO public.tickets VALUES ('TKT-2025-00050', 'penelope.morris@email.com', 104, 'Closed captions not syncing', 'open', '2025-02-28 19:45:00+07', '2025-02-28 19:45:00+07');


--
-- Data for Name: ticket_tag_link; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.ticket_tag_link VALUES ('T-1001', 1);
INSERT INTO public.ticket_tag_link VALUES ('T-1002', 2);
INSERT INTO public.ticket_tag_link VALUES ('T-1003', 3);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00001', 5);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00001', 2);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00002', 1);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00003', 6);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00003', 5);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00004', 8);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00005', 3);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00006', 7);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00007', 4);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00007', 2);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00008', 5);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00008', 6);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00009', 1);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00009', 4);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00010', 3);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00011', 2);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00011', 5);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00012', 1);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00013', 2);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00014', 2);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00014', 5);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00015', 1);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00016', 3);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00016', 2);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00017', 4);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00018', 6);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00018', 2);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00019', 1);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00019', 7);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00020', 3);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00021', 2);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00021', 4);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00022', 5);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00022', 2);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00023', 1);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00024', 4);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00024', 2);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00025', 3);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00026', 5);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00026', 6);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00027', 1);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00028', 2);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00028', 5);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00029', 4);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00030', 3);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00030', 2);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00031', 4);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00031', 2);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00032', 2);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00032', 5);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00033', 1);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00034', 4);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00034', 2);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00035', 5);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00035', 6);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00036', 1);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00037', 2);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00038', 5);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00038', 2);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00039', 1);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00040', 4);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00041', 2);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00041', 5);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00042', 4);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00043', 2);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00044', 3);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00044', 5);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00045', 1);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00046', 2);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00047', 2);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00047', 3);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00048', 6);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00048', 2);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00049', 4);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00049', 1);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00050', 2);
INSERT INTO public.ticket_tag_link VALUES ('TKT-2025-00050', 5);


--
-- Name: ticket_tags_tag_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.ticket_tags_tag_id_seq', 12, true);


--
-- PostgreSQL database dump complete
--


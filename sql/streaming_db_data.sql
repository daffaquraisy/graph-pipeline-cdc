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
-- Data for Name: media_content; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.media_content VALUES ('m-101', 'Cyberia Gate', 'Show', 'Sci-Fi', '2023-01-15', 45);
INSERT INTO public.media_content VALUES ('m-102', 'Ocean''s Whisper', 'Movie', 'Documentary', '2022-05-20', 89);
INSERT INTO public.media_content VALUES ('m-103', 'The Last City', 'Movie', 'Action', '2023-03-30', 120);
INSERT INTO public.media_content VALUES ('M00001', 'The Last Stand', 'Movie', 'Action', '2020-03-15', 128);
INSERT INTO public.media_content VALUES ('M00002', 'Broken Dreams', 'Movie', 'Drama', '2020-06-22', 145);
INSERT INTO public.media_content VALUES ('M00003', 'Laugh Out Loud', 'Movie', 'Comedy', '2020-09-10', 98);
INSERT INTO public.media_content VALUES ('M00004', 'Shadow Protocol', 'Movie', 'Thriller', '2021-01-18', 132);
INSERT INTO public.media_content VALUES ('M00005', 'Galaxy Wars', 'Series', 'Sci-Fi', '2021-04-25', 45);
INSERT INTO public.media_content VALUES ('M00006', 'Love in Paris', 'Movie', 'Romance', '2021-07-08', 110);
INSERT INTO public.media_content VALUES ('M00007', 'The Haunting', 'Movie', 'Horror', '2021-10-31', 95);
INSERT INTO public.media_content VALUES ('M00008', 'Nature Wonders', 'Documentary', 'Documentary', '2022-02-14', 88);
INSERT INTO public.media_content VALUES ('M00009', 'Urban Justice', 'Series', 'Action', '2022-05-20', 42);
INSERT INTO public.media_content VALUES ('M00010', 'Family Ties', 'Series', 'Drama', '2022-08-12', 50);
INSERT INTO public.media_content VALUES ('M00011', 'Comedy Central', 'Series', 'Comedy', '2022-11-03', 30);
INSERT INTO public.media_content VALUES ('M00012', 'Dark Secrets', 'Movie', 'Thriller', '2023-01-27', 118);
INSERT INTO public.media_content VALUES ('M00013', 'Star Voyage', 'Movie', 'Sci-Fi', '2023-04-15', 155);
INSERT INTO public.media_content VALUES ('M00014', 'Summer Romance', 'Movie', 'Romance', '2023-06-30', 102);
INSERT INTO public.media_content VALUES ('M00015', 'Nightmare House', 'Series', 'Horror', '2023-09-22', 38);
INSERT INTO public.media_content VALUES ('M00016', 'Ocean Deep', 'Documentary', 'Documentary', '2023-12-08', 92);
INSERT INTO public.media_content VALUES ('M00017', 'Speed Chase', 'Movie', 'Action', '2024-02-14', 135);
INSERT INTO public.media_content VALUES ('M00018', 'The Departure', 'Movie', 'Drama', '2024-04-20', 148);
INSERT INTO public.media_content VALUES ('M00019', 'Funny Business', 'Movie', 'Comedy', '2024-06-15', 88);
INSERT INTO public.media_content VALUES ('M00020', 'Mind Games', 'Series', 'Thriller', '2024-08-10', 47);
INSERT INTO public.media_content VALUES ('M00021', 'Future Earth', 'Movie', 'Sci-Fi', '2024-10-25', 162);
INSERT INTO public.media_content VALUES ('M00022', 'Valentine Story', 'Series', 'Romance', '2024-12-01', 35);
INSERT INTO public.media_content VALUES ('M00023', 'Terror Night', 'Movie', 'Horror', '2025-01-15', 101);
INSERT INTO public.media_content VALUES ('M00024', 'Wild Africa', 'Documentary', 'Documentary', '2020-05-18', 85);
INSERT INTO public.media_content VALUES ('M00025', 'Combat Zone', 'Series', 'Action', '2020-08-30', 44);
INSERT INTO public.media_content VALUES ('M00026', 'Heart Strings', 'Movie', 'Drama', '2020-11-12', 138);
INSERT INTO public.media_content VALUES ('M00027', 'Sitcom Special', 'Series', 'Comedy', '2021-02-28', 28);
INSERT INTO public.media_content VALUES ('M00028', 'The Conspiracy', 'Movie', 'Thriller', '2021-05-16', 125);
INSERT INTO public.media_content VALUES ('M00029', 'Space Station Alpha', 'Series', 'Sci-Fi', '2021-08-22', 52);
INSERT INTO public.media_content VALUES ('M00030', 'Wedding Bells', 'Movie', 'Romance', '2021-11-05', 108);
INSERT INTO public.media_content VALUES ('M00031', 'Creepy Manor', 'Movie', 'Horror', '2022-01-20', 97);
INSERT INTO public.media_content VALUES ('M00032', 'Ancient Civilizations', 'Documentary', 'Documentary', '2022-04-14', 94);
INSERT INTO public.media_content VALUES ('M00033', 'Battlefield Heroes', 'Movie', 'Action', '2022-07-08', 142);
INSERT INTO public.media_content VALUES ('M00034', 'Life Lessons', 'Series', 'Drama', '2022-10-19', 48);
INSERT INTO public.media_content VALUES ('M00035', 'Laugh Track', 'Movie', 'Comedy', '2023-01-05', 91);
INSERT INTO public.media_content VALUES ('M00036', 'Twisted Truth', 'Series', 'Thriller', '2023-03-28', 41);
INSERT INTO public.media_content VALUES ('M00037', 'Mars Colony', 'Movie', 'Sci-Fi', '2023-06-11', 158);
INSERT INTO public.media_content VALUES ('M00038', 'First Love', 'Series', 'Romance', '2023-08-24', 33);
INSERT INTO public.media_content VALUES ('M00039', 'Ghost Stories', 'Series', 'Horror', '2023-11-17', 39);
INSERT INTO public.media_content VALUES ('M00040', 'Planet Earth Now', 'Documentary', 'Documentary', '2024-01-30', 89);
INSERT INTO public.media_content VALUES ('M00041', 'Final Mission', 'Movie', 'Action', '2024-04-12', 130);
INSERT INTO public.media_content VALUES ('M00042', 'Emotional Journey', 'Movie', 'Drama', '2024-06-26', 152);
INSERT INTO public.media_content VALUES ('M00043', 'Office Jokes', 'Series', 'Comedy', '2024-09-07', 26);
INSERT INTO public.media_content VALUES ('M00044', 'Silent Witness', 'Movie', 'Thriller', '2024-11-20', 121);
INSERT INTO public.media_content VALUES ('M00045', 'Quantum Realm', 'Series', 'Sci-Fi', '2025-01-08', 49);
INSERT INTO public.media_content VALUES ('M00046', 'True Love', 'Movie', 'Romance', '2020-07-19', 105);
INSERT INTO public.media_content VALUES ('M00047', 'The Exorcism', 'Movie', 'Horror', '2020-10-31', 99);
INSERT INTO public.media_content VALUES ('M00048', 'Human Body', 'Documentary', 'Documentary', '2021-01-22', 86);
INSERT INTO public.media_content VALUES ('M00049', 'Revenge Quest', 'Series', 'Action', '2021-04-09', 46);
INSERT INTO public.media_content VALUES ('M00050', 'Family Drama', 'Movie', 'Drama', '2021-07-15', 141);


--
-- Data for Name: play_events; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.play_events VALUES (1, 'session-111', 'a1a1a1a1-1111-4111-8111-111111111111', 'm-101', '2025-10-30 14:55:49.21584+07', 'START', '1.1.1.1', 'device-AAAA');
INSERT INTO public.play_events VALUES (2, 'session-111', 'a1a1a1a1-1111-4111-8111-111111111111', 'm-101', '2025-10-30 15:55:49.21584+07', 'FINISH', '1.1.1.1', 'device-AAAA');
INSERT INTO public.play_events VALUES (3, 'session-112', 'a1a1a1a1-1111-4111-8111-111111111111', 'm-102', '2025-10-31 16:55:49.21584+07', 'START', '1.1.1.1', 'device-AAAA');
INSERT INTO public.play_events VALUES (4, 'session-222', 'b2b2b2b2-2222-4222-8222-222222222222', 'm-103', '2025-11-01 11:55:49.21584+07', 'START', '2.2.2.2', 'device-BBBB');
INSERT INTO public.play_events VALUES (5, 'session-222', 'b2b2b2b2-2222-4222-8222-222222222222', 'm-103', '2025-11-01 12:55:49.21584+07', 'PAUSE', '2.2.2.2', 'device-BBBB');
INSERT INTO public.play_events VALUES (6, 'session-222', 'b2b2b2b2-2222-4222-8222-222222222222', 'm-103', '2025-11-01 13:55:49.21584+07', 'FINISH', '2.2.2.2', 'device-BBBB');
INSERT INTO public.play_events VALUES (7, 'session-333', 'c3c3c3c3-3333-4333-8333-333333333333', 'm-101', '2025-11-02 11:55:49.21584+07', 'START', '3.3.3.3', 'device-CCCC');
INSERT INTO public.play_events VALUES (8, 'session-333', 'c3c3c3c3-3333-4333-8333-333333333333', 'm-101', '2025-11-02 12:55:49.21584+07', 'FINISH', '3.3.3.3', 'device-CCCC');
INSERT INTO public.play_events VALUES (9, 'session-334', 'c3c3c3c3-3333-4333-8333-333333333333', 'm-103', '2025-11-02 15:55:49.21584+07', 'START', '1.1.1.1', 'device-CCCC');
INSERT INTO public.play_events VALUES (10, 'sess_20250101_001', 'a1b2c3d4-e5f6-4a5b-8c9d-0e1f2a3b4c5d', 'M00001', '2025-01-16 03:30:15+07', 'play', '192.168.1.100', 'dev_fp_chrome_001');
INSERT INTO public.play_events VALUES (11, 'sess_20250101_001', 'a1b2c3d4-e5f6-4a5b-8c9d-0e1f2a3b4c5d', 'M00001', '2025-01-16 03:45:22+07', 'pause', '192.168.1.100', 'dev_fp_chrome_001');
INSERT INTO public.play_events VALUES (12, 'sess_20250101_002', 'b2c3d4e5-f6a7-4b5c-9d0e-1f2a3b4c5d6e', 'M00005', '2025-01-17 02:15:30+07', 'play', '10.0.0.25', 'dev_fp_safari_002');
INSERT INTO public.play_events VALUES (13, 'sess_20250101_003', 'c3d4e5f6-a7b8-4c5d-0e1f-2a3b4c5d6e7f', 'M00012', '2025-01-18 04:00:10+07', 'play', '172.16.0.50', 'dev_fp_firefox_003');
INSERT INTO public.play_events VALUES (14, 'sess_20250101_003', 'c3d4e5f6-a7b8-4c5d-0e1f-2a3b4c5d6e7f', 'M00012', '2025-01-18 04:30:45+07', 'seek', '172.16.0.50', 'dev_fp_firefox_003');
INSERT INTO public.play_events VALUES (15, 'sess_20250101_004', 'd4e5f6a7-b8c9-4d5e-1f2a-3b4c5d6e7f8a', 'M00020', '2025-01-19 01:45:00+07', 'play', '192.168.2.15', 'dev_fp_edge_004');
INSERT INTO public.play_events VALUES (16, 'sess_20250101_004', 'd4e5f6a7-b8c9-4d5e-1f2a-3b4c5d6e7f8a', 'M00020', '2025-01-19 02:30:18+07', 'stop', '192.168.2.15', 'dev_fp_edge_004');
INSERT INTO public.play_events VALUES (17, 'sess_20250101_005', 'e5f6a7b8-c9d0-4e5f-2a3b-4c5d6e7f8a9b', 'M00003', '2025-01-20 05:10:33+07', 'play', '10.10.10.100', 'dev_fp_chrome_005');
INSERT INTO public.play_events VALUES (18, 'sess_20250101_006', 'f6a7b8c9-d0e1-4f5a-3b4c-5d6e7f8a9b0c', 'M00009', '2025-01-21 03:00:00+07', 'play', '192.168.3.75', 'dev_fp_app_006');
INSERT INTO public.play_events VALUES (19, 'sess_20250101_006', 'f6a7b8c9-d0e1-4f5a-3b4c-5d6e7f8a9b0c', 'M00009', '2025-01-21 03:42:15+07', 'resume', '192.168.3.75', 'dev_fp_app_006');
INSERT INTO public.play_events VALUES (20, 'sess_20250101_007', 'a7b8c9d0-e1f2-4a5b-4c5d-6e7f8a9b0c1d', 'M00015', '2025-01-22 02:30:45+07', 'play', '172.20.0.88', 'dev_fp_safari_007');
INSERT INTO public.play_events VALUES (21, 'sess_20250101_008', 'b8c9d0e1-f2a3-4b5c-5d6e-7f8a9b0c1d2e', 'M00007', '2025-01-23 04:15:20+07', 'play', '10.0.1.50', 'dev_fp_firefox_008');
INSERT INTO public.play_events VALUES (22, 'sess_20250101_008', 'b8c9d0e1-f2a3-4b5c-5d6e-7f8a9b0c1d2e', 'M00007', '2025-01-23 05:00:55+07', 'stop', '10.0.1.50', 'dev_fp_firefox_008');
INSERT INTO public.play_events VALUES (23, 'sess_20250101_009', 'c9d0e1f2-a3b4-4c5d-6e7f-8a9b0c1d2e3f', 'M00025', '2025-01-24 03:45:10+07', 'play', '192.168.4.10', 'dev_fp_chrome_009');
INSERT INTO public.play_events VALUES (24, 'sess_20250101_010', 'd0e1f2a3-b4c5-4d5e-7f8a-9b0c1d2e3f4a', 'M00013', '2025-01-25 01:20:30+07', 'play', '172.16.5.25', 'dev_fp_app_010');
INSERT INTO public.play_events VALUES (25, 'sess_20250101_010', 'd0e1f2a3-b4c5-4d5e-7f8a-9b0c1d2e3f4a', 'M00013', '2025-01-25 02:00:45+07', 'pause', '172.16.5.25', 'dev_fp_app_010');
INSERT INTO public.play_events VALUES (26, 'sess_20250101_011', 'e1f2a3b4-c5d6-4e5f-8a9b-0c1d2e3f4a5b', 'M00030', '2025-01-26 04:30:00+07', 'play', '10.20.30.40', 'dev_fp_edge_011');
INSERT INTO public.play_events VALUES (27, 'sess_20250101_012', 'f2a3b4c5-d6e7-4f5a-9b0c-1d2e3f4a5b6c', 'M00002', '2025-01-27 02:45:15+07', 'play', '192.168.5.55', 'dev_fp_safari_012');
INSERT INTO public.play_events VALUES (28, 'sess_20250101_012', 'f2a3b4c5-d6e7-4f5a-9b0c-1d2e3f4a5b6c', 'M00002', '2025-01-27 03:30:20+07', 'seek', '192.168.5.55', 'dev_fp_safari_012');
INSERT INTO public.play_events VALUES (29, 'sess_20250101_013', 'a3b4c5d6-e7f8-4a5b-0c1d-2e3f4a5b6c7d', 'M00018', '2025-01-28 05:00:00+07', 'play', '172.25.0.100', 'dev_fp_chrome_013');
INSERT INTO public.play_events VALUES (30, 'sess_20250101_014', 'b4c5d6e7-f8a9-4b5c-1d2e-3f4a5b6c7d8e', 'M00011', '2025-01-29 03:15:45+07', 'play', '10.0.2.75', 'dev_fp_firefox_014');
INSERT INTO public.play_events VALUES (31, 'sess_20250101_015', 'c5d6e7f8-a9b0-4c5d-2e3f-4a5b6c7d8e9f', 'M00035', '2025-01-30 02:00:30+07', 'play', '192.168.6.20', 'dev_fp_app_015');
INSERT INTO public.play_events VALUES (32, 'sess_20250101_015', 'c5d6e7f8-a9b0-4c5d-2e3f-4a5b6c7d8e9f', 'M00035', '2025-01-30 02:45:50+07', 'stop', '192.168.6.20', 'dev_fp_app_015');
INSERT INTO public.play_events VALUES (33, 'sess_20250101_016', 'd6e7f8a9-b0c1-4d5e-3f4a-5b6c7d8e9f0a', 'M00006', '2025-01-31 04:20:10+07', 'play', '172.18.0.45', 'dev_fp_safari_016');
INSERT INTO public.play_events VALUES (34, 'sess_20250101_017', 'e7f8a9b0-c1d2-4e5f-4a5b-6c7d8e9f0a1b', 'M00040', '2025-02-01 01:50:25+07', 'play', '10.30.40.50', 'dev_fp_chrome_017');
INSERT INTO public.play_events VALUES (35, 'sess_20250101_017', 'e7f8a9b0-c1d2-4e5f-4a5b-6c7d8e9f0a1b', 'M00040', '2025-02-01 02:35:40+07', 'resume', '10.30.40.50', 'dev_fp_chrome_017');
INSERT INTO public.play_events VALUES (36, 'sess_20250102_001', 'f8a9b0c1-d2e3-4f5a-5b6c-7d8e9f0a1b2c', 'M00022', '2025-02-02 03:10:00+07', 'play', '192.168.7.30', 'dev_fp_edge_018');
INSERT INTO public.play_events VALUES (37, 'sess_20250102_002', 'a9b0c1d2-e3f4-4a5b-6c7d-8e9f0a1b2c3d', 'M00017', '2025-02-03 02:25:15+07', 'play', '172.30.0.65', 'dev_fp_firefox_019');
INSERT INTO public.play_events VALUES (38, 'sess_20250102_003', 'b0c1d2e3-f4a5-4b5c-7d8e-9f0a1b2c3d4e', 'M00004', '2025-02-04 04:40:30+07', 'play', '10.0.3.90', 'dev_fp_app_020');
INSERT INTO public.play_events VALUES (39, 'sess_20250102_003', 'b0c1d2e3-f4a5-4b5c-7d8e-9f0a1b2c3d4e', 'M00004', '2025-02-04 05:15:45+07', 'pause', '10.0.3.90', 'dev_fp_app_020');
INSERT INTO public.play_events VALUES (40, 'sess_20250102_004', 'c1d2e3f4-a5b6-4c5d-8e9f-0a1b2c3d4e5f', 'M00028', '2025-02-05 03:30:00+07', 'play', '192.168.8.40', 'dev_fp_safari_021');
INSERT INTO public.play_events VALUES (41, 'sess_20250102_005', 'd2e3f4a5-b6c7-4d5e-9f0a-1b2c3d4e5f6a', 'M00010', '2025-02-06 01:45:20+07', 'play', '172.22.0.80', 'dev_fp_chrome_022');
INSERT INTO public.play_events VALUES (42, 'sess_20250102_005', 'd2e3f4a5-b6c7-4d5e-9f0a-1b2c3d4e5f6a', 'M00010', '2025-02-06 02:30:35+07', 'seek', '172.22.0.80', 'dev_fp_chrome_022');
INSERT INTO public.play_events VALUES (43, 'sess_20250102_006', 'e3f4a5b6-c7d8-4e5f-0a1b-2c3d4e5f6a7b', 'M00045', '2025-02-07 04:00:50+07', 'play', '10.40.50.60', 'dev_fp_firefox_023');
INSERT INTO public.play_events VALUES (44, 'sess_20250102_007', 'f4a5b6c7-d8e9-4f5a-1b2c-3d4e5f6a7b8c', 'M00019', '2025-02-08 02:15:10+07', 'play', '192.168.9.50', 'dev_fp_app_024');
INSERT INTO public.play_events VALUES (45, 'sess_20250102_008', 'a5b6c7d8-e9f0-4a5b-2c3d-4e5f6a7b8c9d', 'M00033', '2025-02-09 03:45:25+07', 'play', '172.28.0.95', 'dev_fp_edge_025');
INSERT INTO public.play_events VALUES (46, 'sess_20250102_008', 'a5b6c7d8-e9f0-4a5b-2c3d-4e5f6a7b8c9d', 'M00033', '2025-02-09 04:30:40+07', 'stop', '172.28.0.95', 'dev_fp_edge_025');
INSERT INTO public.play_events VALUES (47, 'sess_20250102_009', 'b6c7d8e9-f0a1-4b5c-3d4e-5f6a7b8c9d0e', 'M00008', '2025-02-10 01:20:00+07', 'play', '10.0.4.110', 'dev_fp_safari_026');
INSERT INTO public.play_events VALUES (48, 'sess_20250102_010', 'c7d8e9f0-a1b2-4c5d-4e5f-6a7b8c9d0e1f', 'M00027', '2025-02-11 04:50:15+07', 'play', '192.168.10.60', 'dev_fp_chrome_027');
INSERT INTO public.play_events VALUES (49, 'sess_20250102_010', 'c7d8e9f0-a1b2-4c5d-4e5f-6a7b8c9d0e1f', 'M00027', '2025-02-11 05:20:30+07', 'resume', '192.168.10.60', 'dev_fp_chrome_027');
INSERT INTO public.play_events VALUES (50, 'sess_20250102_011', 'd8e9f0a1-b2c3-4d5e-5f6a-7b8c9d0e1f2a', 'M00014', '2025-02-12 02:35:45+07', 'play', '172.32.0.70', 'dev_fp_firefox_028');
INSERT INTO public.play_events VALUES (51, 'sess_20250102_012', 'e9f0a1b2-c3d4-4e5f-6a7b-8c9d0e1f2a3b', 'M00038', '2025-02-13 03:10:00+07', 'play', '10.50.60.70', 'dev_fp_app_029');
INSERT INTO public.play_events VALUES (52, 'sess_20250102_013', 'f0a1b2c3-d4e5-4f5a-7b8c-9d0e1f2a3b4c', 'M00023', '2025-02-14 01:25:20+07', 'play', '192.168.11.70', 'dev_fp_safari_030');
INSERT INTO public.play_events VALUES (53, 'sess_20250102_013', 'f0a1b2c3-d4e5-4f5a-7b8c-9d0e1f2a3b4c', 'M00023', '2025-02-14 02:10:35+07', 'pause', '192.168.11.70', 'dev_fp_safari_030');
INSERT INTO public.play_events VALUES (54, 'sess_20250102_014', 'a1b2c3d4-e5f6-4a5b-8c9d-0e1f2a3b4c50', 'M00041', '2025-02-15 04:30:50+07', 'play', '172.35.0.85', 'dev_fp_chrome_031');
INSERT INTO public.play_events VALUES (55, 'sess_20250102_015', 'b2c3d4e5-f6a7-4b5c-9d0e-1f2a3b4c5d60', 'M00016', '2025-02-16 02:45:10+07', 'play', '10.0.5.120', 'dev_fp_edge_032');
INSERT INTO public.play_events VALUES (56, 'sess_20250102_016', 'c3d4e5f6-a7b8-4c5d-0e1f-2a3b4c5d6e70', 'M00031', '2025-02-17 03:20:25+07', 'play', '192.168.12.80', 'dev_fp_firefox_033');
INSERT INTO public.play_events VALUES (57, 'sess_20250102_016', 'c3d4e5f6-a7b8-4c5d-0e1f-2a3b4c5d6e70', 'M00031', '2025-02-17 04:05:40+07', 'seek', '192.168.12.80', 'dev_fp_firefox_033');
INSERT INTO public.play_events VALUES (58, 'sess_20250102_017', 'd4e5f6a7-b8c9-4d5e-1f2a-3b4c5d6e7f80', 'M00024', '2025-02-18 01:50:00+07', 'play', '172.40.0.100', 'dev_fp_app_034');
INSERT INTO public.play_events VALUES (59, 'sess_20250102_018', 'e5f6a7b8-c9d0-4e5f-2a3b-4c5d6e7f8a90', 'M00049', '2025-02-19 04:15:15+07', 'play', '10.60.70.80', 'dev_fp_safari_035');


--
-- Name: play_events_event_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.play_events_event_id_seq', 59, true);


--
-- PostgreSQL database dump complete
--


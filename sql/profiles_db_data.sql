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
-- Data for Name: accounts; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.accounts VALUES ('4713f2b9-f43a-4bb5-b151-36b72374984a', 'alice@example.com', 'hash123', 'Alice Smith', '2025-11-02 16:48:05.387376+07');
INSERT INTO public.accounts VALUES ('cb60bbb3-8ab5-4adc-9265-5c59ed5e1972', 'bob@example.com', 'hash456', 'Bob Johnson', '2025-11-02 16:48:05.387376+07');
INSERT INTO public.accounts VALUES ('33161cdc-161c-4b57-a22e-291e819061ce', 'carol@example.com', 'hash789', 'Carol Williams', '2025-11-02 16:48:05.387376+07');
INSERT INTO public.accounts VALUES ('a1b2c3d4-e5f6-4a5b-8c9d-0e1f2a3b4c5d', 'john.smith@email.com', '$2b$12$hashedpassword001', 'John Smith', '2023-01-15 17:30:00+07');
INSERT INTO public.accounts VALUES ('b2c3d4e5-f6a7-4b5c-9d0e-1f2a3b4c5d6e', 'emma.johnson@email.com', '$2b$12$hashedpassword002', 'Emma Johnson', '2023-01-20 21:22:00+07');
INSERT INTO public.accounts VALUES ('c3d4e5f6-a7b8-4c5d-0e1f-2a3b4c5d6e7f', 'michael.brown@email.com', '$2b$12$hashedpassword003', 'Michael Brown', '2023-02-05 16:15:00+07');
INSERT INTO public.accounts VALUES ('d4e5f6a7-b8c9-4d5e-1f2a-3b4c5d6e7f8a', 'sophia.davis@email.com', '$2b$12$hashedpassword004', 'Sophia Davis', '2023-02-18 23:45:00+07');
INSERT INTO public.accounts VALUES ('e5f6a7b8-c9d0-4e5f-2a3b-4c5d6e7f8a9b', 'james.wilson@email.com', '$2b$12$hashedpassword005', 'James Wilson', '2023-03-02 18:20:00+07');
INSERT INTO public.accounts VALUES ('f6a7b8c9-d0e1-4f5a-3b4c-5d6e7f8a9b0c', 'olivia.moore@email.com', '$2b$12$hashedpassword006', 'Olivia Moore', '2023-03-15 20:30:00+07');
INSERT INTO public.accounts VALUES ('a7b8c9d0-e1f2-4a5b-4c5d-6e7f8a9b0c1d', 'william.taylor@email.com', '$2b$12$hashedpassword007', 'William Taylor', '2023-04-01 15:45:00+07');
INSERT INTO public.accounts VALUES ('b8c9d0e1-f2a3-4b5c-5d6e-7f8a9b0c1d2e', 'ava.anderson@email.com', '$2b$12$hashedpassword008', 'Ava Anderson', '2023-04-20 22:10:00+07');
INSERT INTO public.accounts VALUES ('c9d0e1f2-a3b4-4c5d-6e7f-8a9b0c1d2e3f', 'robert.thomas@email.com', '$2b$12$hashedpassword009', 'Robert Thomas', '2023-05-05 17:55:00+07');
INSERT INTO public.accounts VALUES ('d0e1f2a3-b4c5-4d5e-7f8a-9b0c1d2e3f4a', 'isabella.jackson@email.com', '$2b$12$hashedpassword010', 'Isabella Jackson', '2023-05-18 19:40:00+07');
INSERT INTO public.accounts VALUES ('e1f2a3b4-c5d6-4e5f-8a9b-0c1d2e3f4a5b', 'david.white@email.com', '$2b$12$hashedpassword011', 'David White', '2023-06-02 16:25:00+07');
INSERT INTO public.accounts VALUES ('f2a3b4c5-d6e7-4f5a-9b0c-1d2e3f4a5b6c', 'mia.harris@email.com', '$2b$12$hashedpassword012', 'Mia Harris', '2023-06-15 21:50:00+07');
INSERT INTO public.accounts VALUES ('a3b4c5d6-e7f8-4a5b-0c1d-2e3f4a5b6c7d', 'joseph.martin@email.com', '$2b$12$hashedpassword013', 'Joseph Martin', '2023-07-01 18:15:00+07');
INSERT INTO public.accounts VALUES ('b4c5d6e7-f8a9-4b5c-1d2e-3f4a5b6c7d8e', 'charlotte.thompson@email.com', '$2b$12$hashedpassword014', 'Charlotte Thompson', '2023-07-20 23:30:00+07');
INSERT INTO public.accounts VALUES ('c5d6e7f8-a9b0-4c5d-2e3f-4a5b6c7d8e9f', 'charles.garcia@email.com', '$2b$12$hashedpassword015', 'Charles Garcia', '2023-08-05 15:20:00+07');
INSERT INTO public.accounts VALUES ('d6e7f8a9-b0c1-4d5e-3f4a-5b6c7d8e9f0a', 'amelia.martinez@email.com', '$2b$12$hashedpassword016', 'Amelia Martinez', '2023-08-18 20:45:00+07');
INSERT INTO public.accounts VALUES ('e7f8a9b0-c1d2-4e5f-4a5b-6c7d8e9f0a1b', 'daniel.robinson@email.com', '$2b$12$hashedpassword017', 'Daniel Robinson', '2023-09-02 17:10:00+07');
INSERT INTO public.accounts VALUES ('f8a9b0c1-d2e3-4f5a-5b6c-7d8e9f0a1b2c', 'harper.clark@email.com', '$2b$12$hashedpassword018', 'Harper Clark', '2023-09-15 22:25:00+07');
INSERT INTO public.accounts VALUES ('a9b0c1d2-e3f4-4a5b-6c7d-8e9f0a1b2c3d', 'matthew.rodriguez@email.com', '$2b$12$hashedpassword019', 'Matthew Rodriguez', '2023-10-01 19:00:00+07');
INSERT INTO public.accounts VALUES ('b0c1d2e3-f4a5-4b5c-7d8e-9f0a1b2c3d4e', 'evelyn.lewis@email.com', '$2b$12$hashedpassword020', 'Evelyn Lewis', '2023-10-20 16:35:00+07');
INSERT INTO public.accounts VALUES ('c1d2e3f4-a5b6-4c5d-8e9f-0a1b2c3d4e5f', 'christopher.lee@email.com', '$2b$12$hashedpassword021', 'Christopher Lee', '2023-11-05 21:15:00+07');
INSERT INTO public.accounts VALUES ('d2e3f4a5-b6c7-4d5e-9f0a-1b2c3d4e5f6a', 'abigail.walker@email.com', '$2b$12$hashedpassword022', 'Abigail Walker', '2023-11-18 18:50:00+07');
INSERT INTO public.accounts VALUES ('e3f4a5b6-c7d8-4e5f-0a1b-2c3d4e5f6a7b', 'andrew.hall@email.com', '$2b$12$hashedpassword023', 'Andrew Hall', '2023-12-02 23:20:00+07');
INSERT INTO public.accounts VALUES ('f4a5b6c7-d8e9-4f5a-1b2c-3d4e5f6a7b8c', 'emily.allen@email.com', '$2b$12$hashedpassword024', 'Emily Allen', '2023-12-15 15:40:00+07');
INSERT INTO public.accounts VALUES ('a5b6c7d8-e9f0-4a5b-2c3d-4e5f6a7b8c9d', 'joshua.young@email.com', '$2b$12$hashedpassword025', 'Joshua Young', '2024-01-05 20:05:00+07');
INSERT INTO public.accounts VALUES ('b6c7d8e9-f0a1-4b5c-3d4e-5f6a7b8c9d0e', 'elizabeth.hernandez@email.com', '$2b$12$hashedpassword026', 'Elizabeth Hernandez', '2024-01-20 17:30:00+07');
INSERT INTO public.accounts VALUES ('c7d8e9f0-a1b2-4c5d-4e5f-6a7b8c9d0e1f', 'ryan.king@email.com', '$2b$12$hashedpassword027', 'Ryan King', '2024-02-05 22:45:00+07');
INSERT INTO public.accounts VALUES ('d8e9f0a1-b2c3-4d5e-5f6a-7b8c9d0e1f2a', 'sofia.wright@email.com', '$2b$12$hashedpassword028', 'Sofia Wright', '2024-02-18 19:15:00+07');
INSERT INTO public.accounts VALUES ('e9f0a1b2-c3d4-4e5f-6a7b-8c9d0e1f2a3b', 'nathan.lopez@email.com', '$2b$12$hashedpassword029', 'Nathan Lopez', '2024-03-02 16:50:00+07');
INSERT INTO public.accounts VALUES ('f0a1b2c3-d4e5-4f5a-7b8c-9d0e1f2a3b4c', 'grace.hill@email.com', '$2b$12$hashedpassword030', 'Grace Hill', '2024-03-15 21:25:00+07');
INSERT INTO public.accounts VALUES ('a1b2c3d4-e5f6-4a5b-8c9d-0e1f2a3b4c50', 'ethan.scott@email.com', '$2b$12$hashedpassword031', 'Ethan Scott', '2024-04-01 18:10:00+07');
INSERT INTO public.accounts VALUES ('b2c3d4e5-f6a7-4b5c-9d0e-1f2a3b4c5d60', 'chloe.green@email.com', '$2b$12$hashedpassword032', 'Chloe Green', '2024-04-20 23:35:00+07');
INSERT INTO public.accounts VALUES ('c3d4e5f6-a7b8-4c5d-0e1f-2a3b4c5d6e70', 'alexander.adams@email.com', '$2b$12$hashedpassword033', 'Alexander Adams', '2024-05-05 15:55:00+07');
INSERT INTO public.accounts VALUES ('d4e5f6a7-b8c9-4d5e-1f2a-3b4c5d6e7f80', 'lily.baker@email.com', '$2b$12$hashedpassword034', 'Lily Baker', '2024-05-18 20:20:00+07');
INSERT INTO public.accounts VALUES ('e5f6a7b8-c9d0-4e5f-2a3b-4c5d6e7f8a90', 'benjamin.gonzalez@email.com', '$2b$12$hashedpassword035', 'Benjamin Gonzalez', '2024-06-02 17:45:00+07');
INSERT INTO public.accounts VALUES ('f6a7b8c9-d0e1-4f5a-3b4c-5d6e7f8a9ba0', 'zoey.nelson@email.com', '$2b$12$hashedpassword036', 'Zoey Nelson', '2024-06-15 22:10:00+07');
INSERT INTO public.accounts VALUES ('a7b8c9d0-e1f2-4a5b-4c5d-6e7f8a9b0cb0', 'samuel.carter@email.com', '$2b$12$hashedpassword037', 'Samuel Carter', '2024-07-01 19:35:00+07');
INSERT INTO public.accounts VALUES ('b8c9d0e1-f2a3-4b5c-5d6e-7f8a9b0c1dc0', 'hannah.mitchell@email.com', '$2b$12$hashedpassword038', 'Hannah Mitchell', '2024-07-20 16:00:00+07');
INSERT INTO public.accounts VALUES ('c9d0e1f2-a3b4-4c5d-6e7f-8a9b0c1d2ed0', 'lucas.perez@email.com', '$2b$12$hashedpassword039', 'Lucas Perez', '2024-08-05 21:30:00+07');
INSERT INTO public.accounts VALUES ('d0e1f2a3-b4c5-4d5e-7f8a-9b0c1d2e3fe0', 'victoria.roberts@email.com', '$2b$12$hashedpassword040', 'Victoria Roberts', '2024-08-18 18:55:00+07');
INSERT INTO public.accounts VALUES ('e1f2a3b4-c5d6-4e5f-8a9b-0c1d2e3f4af0', 'jack.turner@email.com', '$2b$12$hashedpassword041', 'Jack Turner', '2024-09-02 23:15:00+07');
INSERT INTO public.accounts VALUES ('f2a3b4c5-d6e7-4f5a-9b0c-1d2e3f4a5bf1', 'aria.phillips@email.com', '$2b$12$hashedpassword042', 'Aria Phillips', '2024-09-15 15:40:00+07');
INSERT INTO public.accounts VALUES ('a3b4c5d6-e7f8-4a5b-0c1d-2e3f4a5b6cf2', 'henry.campbell@email.com', '$2b$12$hashedpassword043', 'Henry Campbell', '2024-10-01 20:10:00+07');
INSERT INTO public.accounts VALUES ('b4c5d6e7-f8a9-4b5c-1d2e-3f4a5b6c7df3', 'scarlett.parker@email.com', '$2b$12$hashedpassword044', 'Scarlett Parker', '2024-10-20 17:25:00+07');
INSERT INTO public.accounts VALUES ('c5d6e7f8-a9b0-4c5d-2e3f-4a5b6c7d8ef4', 'sebastian.evans@email.com', '$2b$12$hashedpassword045', 'Sebastian Evans', '2024-11-05 22:50:00+07');
INSERT INTO public.accounts VALUES ('d6e7f8a9-b0c1-4d5e-3f4a-5b6c7d8e9ff5', 'madison.edwards@email.com', '$2b$12$hashedpassword046', 'Madison Edwards', '2024-11-18 19:20:00+07');
INSERT INTO public.accounts VALUES ('e7f8a9b0-c1d2-4e5f-4a5b-6c7d8e9f0af6', 'logan.collins@email.com', '$2b$12$hashedpassword047', 'Logan Collins', '2024-12-02 16:45:00+07');
INSERT INTO public.accounts VALUES ('f8a9b0c1-d2e3-4f5a-5b6c-7d8e9f0a1bf7', 'layla.stewart@email.com', '$2b$12$hashedpassword048', 'Layla Stewart', '2024-12-15 21:10:00+07');
INSERT INTO public.accounts VALUES ('a9b0c1d2-e3f4-4a5b-6c7d-8e9f0a1b2cf8', 'owen.sanchez@email.com', '$2b$12$hashedpassword049', 'Owen Sanchez', '2025-01-05 18:35:00+07');
INSERT INTO public.accounts VALUES ('b0c1d2e3-f4a5-4b5c-7d8e-9f0a1b2c3df9', 'penelope.morris@email.com', '$2b$12$hashedpassword050', 'Penelope Morris', '2025-01-20 23:00:00+07');
INSERT INTO public.accounts VALUES ('bd816d90-9241-44d2-815a-166b15cdea28', 'test.cdc@example.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5NU7X9UPbFoIu', 'CDC Test User', '2025-11-08 23:03:19.241897+07');
INSERT INTO public.accounts VALUES ('7c1a1951-a96c-4af4-a38d-229e10e80a92', 'test.cdc-1@example.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5NU7X9UPbFoIu', 'CDC Test User', '2025-11-08 23:05:59.674978+07');
INSERT INTO public.accounts VALUES ('94d1c3f6-dd15-4445-9567-32640787a591', 'test.cdc-3@example.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5NU7X9UPbFoIu', 'CDC Test User', '2025-11-08 23:08:25.912876+07');
INSERT INTO public.accounts VALUES ('92f70463-4e74-431f-a567-8a0f7226b204', 'test.cdc3@example.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5NU7X9UPbFoIu', 'CDC Test User 3', '2025-11-08 23:09:50.004528+07');
INSERT INTO public.accounts VALUES ('0f349189-0088-44f3-acf5-b8ab67efd959', 'test.cdc4@example.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5NU7X9UPbFoIu', 'CDC Test User - UPDATED', '2025-11-08 23:12:20.599293+07');


--
-- Data for Name: payment_methods; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.payment_methods VALUES ('208241d5-c106-43ac-a5c2-ab61be0c558c', '4713f2b9-f43a-4bb5-b151-36b72374984a', 'fingerprint_abc', 'Visa', '1111');
INSERT INTO public.payment_methods VALUES ('2ef0fe0f-1eb9-4545-89bc-39592746e388', '4713f2b9-f43a-4bb5-b151-36b72374984a', 'fingerprint_def', 'Mastercard', '2222');
INSERT INTO public.payment_methods VALUES ('c92fe3bd-4742-42a4-a4a3-defafd8d99e6', 'cb60bbb3-8ab5-4adc-9265-5c59ed5e1972', 'fingerprint_xyz', 'Visa', '3333');
INSERT INTO public.payment_methods VALUES ('b9a5766b-2d84-48ea-8dd7-2ca154b7782b', '33161cdc-161c-4b57-a22e-291e819061ce', 'fingerprint_abc', 'Visa', '1111');
INSERT INTO public.payment_methods VALUES ('8b496ff7-339a-42f9-b1e5-a0333728a887', 'a1b2c3d4-e5f6-4a5b-8c9d-0e1f2a3b4c5d', 'fp_a1b2c3d4e5f6', 'Visa', '4532');
INSERT INTO public.payment_methods VALUES ('54a2b0e5-8a81-492f-a941-a57a36a79db4', 'b2c3d4e5-f6a7-4b5c-9d0e-1f2a3b4c5d6e', 'fp_b2c3d4e5f6a7', 'Mastercard', '5412');
INSERT INTO public.payment_methods VALUES ('16069583-ab67-4523-ade3-01fa56a9343b', 'c3d4e5f6-a7b8-4c5d-0e1f-2a3b4c5d6e7f', 'fp_c3d4e5f6a7b8', 'Visa', '4916');
INSERT INTO public.payment_methods VALUES ('b31d2d87-b5ac-4eb4-b6fa-ff64d39670b6', 'd4e5f6a7-b8c9-4d5e-1f2a-3b4c5d6e7f8a', 'fp_d4e5f6a7b8c9', 'Amex', '3782');
INSERT INTO public.payment_methods VALUES ('e9cf1988-0d66-4eec-8268-acfd944df423', 'e5f6a7b8-c9d0-4e5f-2a3b-4c5d6e7f8a9b', 'fp_e5f6a7b8c9d0', 'Visa', '4024');
INSERT INTO public.payment_methods VALUES ('3bb466f6-7e03-400d-8732-3fc1e3c516ba', 'f6a7b8c9-d0e1-4f5a-3b4c-5d6e7f8a9b0c', 'fp_f6a7b8c9d0e1', 'Mastercard', '5500');
INSERT INTO public.payment_methods VALUES ('976d66f7-ec18-4e44-9749-bedb1d1e60c2', 'a7b8c9d0-e1f2-4a5b-4c5d-6e7f8a9b0c1d', 'fp_a7b8c9d0e1f2', 'Visa', '4485');
INSERT INTO public.payment_methods VALUES ('9bfb7d45-ff1d-477b-8af3-3e7ddcbc5483', 'b8c9d0e1-f2a3-4b5c-5d6e-7f8a9b0c1d2e', 'fp_b8c9d0e1f2a3', 'Discover', '6011');
INSERT INTO public.payment_methods VALUES ('0b45df68-7d40-408b-ae90-988081424962', 'c9d0e1f2-a3b4-4c5d-6e7f-8a9b0c1d2e3f', 'fp_c9d0e1f2a3b4', 'Visa', '4556');
INSERT INTO public.payment_methods VALUES ('3fd22771-b2e9-4a8e-a9ca-b0a8c24fe71f', 'd0e1f2a3-b4c5-4d5e-7f8a-9b0c1d2e3f4a', 'fp_d0e1f2a3b4c5', 'Mastercard', '5431');
INSERT INTO public.payment_methods VALUES ('a2f29de9-4a5a-4064-8d92-d6235451af56', 'e1f2a3b4-c5d6-4e5f-8a9b-0c1d2e3f4a5b', 'fp_e1f2a3b4c5d6', 'Visa', '4539');
INSERT INTO public.payment_methods VALUES ('a4ae8c6a-381e-4068-ad71-6ec7523a598b', 'f2a3b4c5-d6e7-4f5a-9b0c-1d2e3f4a5b6c', 'fp_f2a3b4c5d6e7', 'Amex', '3714');
INSERT INTO public.payment_methods VALUES ('476ac6de-8df7-4978-80de-cf451091431b', 'a3b4c5d6-e7f8-4a5b-0c1d-2e3f4a5b6c7d', 'fp_a3b4c5d6e7f8', 'Visa', '4716');
INSERT INTO public.payment_methods VALUES ('bd1deebc-3497-42f1-9dd9-78293ce4ba92', 'b4c5d6e7-f8a9-4b5c-1d2e-3f4a5b6c7d8e', 'fp_b4c5d6e7f8a9', 'Mastercard', '5200');
INSERT INTO public.payment_methods VALUES ('50f512db-31bd-4faf-b371-0e29d73e3a3d', 'c5d6e7f8-a9b0-4c5d-2e3f-4a5b6c7d8e9f', 'fp_c5d6e7f8a9b0', 'Visa', '4929');
INSERT INTO public.payment_methods VALUES ('ea119aae-b553-4cef-b1de-f8f0de52b08a', 'd6e7f8a9-b0c1-4d5e-3f4a-5b6c7d8e9f0a', 'fp_d6e7f8a9b0c1', 'Discover', '6501');
INSERT INTO public.payment_methods VALUES ('b9e021a4-3a8f-4753-88d4-0df4ff7b2f5b', 'e7f8a9b0-c1d2-4e5f-4a5b-6c7d8e9f0a1b', 'fp_e7f8a9b0c1d2', 'Visa', '4532');
INSERT INTO public.payment_methods VALUES ('99a17d50-84c4-47a7-a3e1-603a10f1e8b0', 'f8a9b0c1-d2e3-4f5a-5b6c-7d8e9f0a1b2c', 'fp_f8a9b0c1d2e3', 'Mastercard', '5105');
INSERT INTO public.payment_methods VALUES ('1627bb6e-b63a-44f5-a439-3d908995afec', 'a9b0c1d2-e3f4-4a5b-6c7d-8e9f0a1b2c3d', 'fp_a9b0c1d2e3f4', 'Amex', '3737');
INSERT INTO public.payment_methods VALUES ('b08798d6-a091-496c-96e8-4764f2a9c3b1', 'b0c1d2e3-f4a5-4b5c-7d8e-9f0a1b2c3d4e', 'fp_b0c1d2e3f4a5', 'Visa', '4556');
INSERT INTO public.payment_methods VALUES ('49a6e6de-3bb2-4397-8fd0-3e1bc282f182', 'c1d2e3f4-a5b6-4c5d-8e9f-0a1b2c3d4e5f', 'fp_c1d2e3f4a5b6', 'Mastercard', '5425');
INSERT INTO public.payment_methods VALUES ('e32a6091-8939-42a6-aad1-ecce2c17dcba', 'd2e3f4a5-b6c7-4d5e-9f0a-1b2c3d4e5f6a', 'fp_d2e3f4a5b6c7', 'Visa', '4024');
INSERT INTO public.payment_methods VALUES ('0f014e07-33a6-4afc-ad27-0807487af332', 'e3f4a5b6-c7d8-4e5f-0a1b-2c3d4e5f6a7b', 'fp_e3f4a5b6c7d8', 'Discover', '6011');
INSERT INTO public.payment_methods VALUES ('d651959f-ecce-4a3a-8402-917ebd5753bf', 'f4a5b6c7-d8e9-4f5a-1b2c-3d4e5f6a7b8c', 'fp_f4a5b6c7d8e9', 'Visa', '4485');
INSERT INTO public.payment_methods VALUES ('2dadf0a5-6adc-4da5-9c7d-00169907d1b8', 'a5b6c7d8-e9f0-4a5b-2c3d-4e5f6a7b8c9d', 'fp_a5b6c7d8e9f0', 'Amex', '3782');
INSERT INTO public.payment_methods VALUES ('3185d61a-8ac8-48d0-a963-fec9df5d4d95', 'b6c7d8e9-f0a1-4b5c-3d4e-5f6a7b8c9d0e', 'fp_b6c7d8e9f0a1', 'Visa', '4916');
INSERT INTO public.payment_methods VALUES ('527e7ef5-b9a8-4c5b-87fb-684ce528ef15', 'c7d8e9f0-a1b2-4c5d-4e5f-6a7b8c9d0e1f', 'fp_c7d8e9f0a1b2', 'Mastercard', '5555');
INSERT INTO public.payment_methods VALUES ('9f82734f-b7bf-4fa9-8f8f-b278100cb4d4', 'd8e9f0a1-b2c3-4d5e-5f6a-7b8c9d0e1f2a', 'fp_d8e9f0a1b2c3', 'Visa', '4539');
INSERT INTO public.payment_methods VALUES ('1f1668bf-578e-4afb-b1d2-778747286768', 'e9f0a1b2-c3d4-4e5f-6a7b-8c9d0e1f2a3b', 'fp_e9f0a1b2c3d4', 'Discover', '6501');
INSERT INTO public.payment_methods VALUES ('6d2294cb-35d3-41be-80a5-d6549a451393', 'f0a1b2c3-d4e5-4f5a-7b8c-9d0e1f2a3b4c', 'fp_f0a1b2c3d4e5', 'Visa', '4716');
INSERT INTO public.payment_methods VALUES ('1c09be5c-c450-4abe-9221-956768ad99e4', 'a1b2c3d4-e5f6-4a5b-8c9d-0e1f2a3b4c50', 'fp_a1b2c3d4e5f7', 'Mastercard', '5200');
INSERT INTO public.payment_methods VALUES ('56a34699-4270-4815-ad22-28e806460619', 'b2c3d4e5-f6a7-4b5c-9d0e-1f2a3b4c5d60', 'fp_b2c3d4e5f6a8', 'Amex', '3714');
INSERT INTO public.payment_methods VALUES ('347ed8b9-b645-4206-bccd-3c5de3242f52', 'c3d4e5f6-a7b8-4c5d-0e1f-2a3b4c5d6e70', 'fp_c3d4e5f6a7b9', 'Visa', '4929');
INSERT INTO public.payment_methods VALUES ('fbb95650-af92-4bfc-8263-92a48bdf8b9a', 'd4e5f6a7-b8c9-4d5e-1f2a-3b4c5d6e7f80', 'fp_d4e5f6a7b8ca', 'Mastercard', '5431');
INSERT INTO public.payment_methods VALUES ('4a91483b-6f65-4144-a2ef-b2a7f16eda8c', 'e5f6a7b8-c9d0-4e5f-2a3b-4c5d6e7f8a90', 'fp_e5f6a7b8c9d1', 'Visa', '4532');
INSERT INTO public.payment_methods VALUES ('2feb97f8-90a8-48e6-a1dc-9d42712bbcbb', 'f6a7b8c9-d0e1-4f5a-3b4c-5d6e7f8a9ba0', 'fp_f6a7b8c9d0e2', 'Discover', '6011');
INSERT INTO public.payment_methods VALUES ('ada38d04-7bfe-4f65-b561-21da1a0a812a', 'a7b8c9d0-e1f2-4a5b-4c5d-6e7f8a9b0cb0', 'fp_a7b8c9d0e1f3', 'Visa', '4556');
INSERT INTO public.payment_methods VALUES ('16460695-26b6-42e2-a7fa-0731274b9278', 'b8c9d0e1-f2a3-4b5c-5d6e-7f8a9b0c1dc0', 'fp_b8c9d0e1f2a4', 'Mastercard', '5105');
INSERT INTO public.payment_methods VALUES ('9c66cb60-d339-43ac-a3f1-90667d56aa8d', 'c9d0e1f2-a3b4-4c5d-6e7f-8a9b0c1d2ed0', 'fp_c9d0e1f2a3b5', 'Amex', '3737');
INSERT INTO public.payment_methods VALUES ('464355c9-d5c1-4cae-a296-29532de64c39', 'd0e1f2a3-b4c5-4d5e-7f8a-9b0c1d2e3fe0', 'fp_d0e1f2a3b4c6', 'Visa', '4024');
INSERT INTO public.payment_methods VALUES ('3d051107-bdd4-4621-9508-3ebeb091d82f', 'e1f2a3b4-c5d6-4e5f-8a9b-0c1d2e3f4af0', 'fp_e1f2a3b4c5d7', 'Mastercard', '5425');
INSERT INTO public.payment_methods VALUES ('04affc32-1edf-4ee0-9448-f7afe4b8b19c', 'f2a3b4c5-d6e7-4f5a-9b0c-1d2e3f4a5bf1', 'fp_f2a3b4c5d6e8', 'Visa', '4485');
INSERT INTO public.payment_methods VALUES ('f43de608-389f-4d02-8e29-03541d49f8f0', 'a3b4c5d6-e7f8-4a5b-0c1d-2e3f4a5b6cf2', 'fp_a3b4c5d6e7f9', 'Discover', '6501');
INSERT INTO public.payment_methods VALUES ('838d4335-2618-4548-87f9-1d6927a0626b', 'b4c5d6e7-f8a9-4b5c-1d2e-3f4a5b6c7df3', 'fp_b4c5d6e7f8aa', 'Visa', '4716');
INSERT INTO public.payment_methods VALUES ('2c26e2cd-b5a5-4573-a25a-55da453277df', 'c5d6e7f8-a9b0-4c5d-2e3f-4a5b6c7d8ef4', 'fp_c5d6e7f8a9b1', 'Mastercard', '5555');
INSERT INTO public.payment_methods VALUES ('319578b3-4b07-4969-98e5-2590e000e312', 'd6e7f8a9-b0c1-4d5e-3f4a-5b6c7d8e9ff5', 'fp_d6e7f8a9b0c2', 'Amex', '3782');
INSERT INTO public.payment_methods VALUES ('eeff523c-487d-43fd-b80f-96d1a4989ca9', 'e7f8a9b0-c1d2-4e5f-4a5b-6c7d8e9f0af6', 'fp_e7f8a9b0c1d3', 'Visa', '4539');
INSERT INTO public.payment_methods VALUES ('d1584f7c-5b8b-482a-b8d5-70a8cfebb43e', 'f8a9b0c1-d2e3-4f5a-5b6c-7d8e9f0a1bf7', 'fp_f8a9b0c1d2e4', 'Mastercard', '5200');
INSERT INTO public.payment_methods VALUES ('18757282-d517-4a3b-9df1-0a9ad74bef55', 'a9b0c1d2-e3f4-4a5b-6c7d-8e9f0a1b2cf8', 'fp_a9b0c1d2e3f5', 'Visa', '4916');
INSERT INTO public.payment_methods VALUES ('482ae418-987f-4a87-93c5-5cfc3d3c96e3', 'b0c1d2e3-f4a5-4b5c-7d8e-9f0a1b2c3df9', 'fp_b0c1d2e3f4a6', 'Discover', '6011');


--
-- Data for Name: plans; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.plans VALUES (1, 'Basic', 9.99, 1);
INSERT INTO public.plans VALUES (2, 'Standard', 14.99, 2);
INSERT INTO public.plans VALUES (3, 'Premium', 19.99, 4);


--
-- Data for Name: subscriptions; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.subscriptions VALUES ('be638deb-3db3-4a17-bd03-faf4caaad07b', '4713f2b9-f43a-4bb5-b151-36b72374984a', 2, 'Active', '2025-10-03 16:48:05.392773+07', '2025-12-02 16:48:05.392773+07');
INSERT INTO public.subscriptions VALUES ('2281095b-b405-48ac-860d-28a4a0dc3742', 'cb60bbb3-8ab5-4adc-9265-5c59ed5e1972', 1, 'Active', '2025-10-18 16:48:05.392773+07', '2025-11-17 16:48:05.392773+07');
INSERT INTO public.subscriptions VALUES ('e6f4134a-31a2-464d-bc33-6f76161540c2', '33161cdc-161c-4b57-a22e-291e819061ce', 2, 'Canceled', '2025-09-03 16:48:05.392773+07', NULL);
INSERT INTO public.subscriptions VALUES ('11111111-1111-1111-1111-111111111111', 'a1b2c3d4-e5f6-4a5b-8c9d-0e1f2a3b4c5d', 2, 'active', '2023-01-15 17:30:00+07', '2025-12-15 17:30:00+07');
INSERT INTO public.subscriptions VALUES ('22222222-2222-2222-2222-222222222222', 'b2c3d4e5-f6a7-4b5c-9d0e-1f2a3b4c5d6e', 3, 'active', '2023-01-20 21:22:00+07', '2025-12-20 21:22:00+07');
INSERT INTO public.subscriptions VALUES ('33333333-3333-3333-3333-333333333333', 'c3d4e5f6-a7b8-4c5d-0e1f-2a3b4c5d6e7f', 1, 'active', '2023-02-05 16:15:00+07', '2025-12-05 16:15:00+07');
INSERT INTO public.subscriptions VALUES ('44444444-4444-4444-4444-444444444444', 'd4e5f6a7-b8c9-4d5e-1f2a-3b4c5d6e7f8a', 2, 'cancelled', '2023-02-18 23:45:00+07', '2024-02-18 23:45:00+07');
INSERT INTO public.subscriptions VALUES ('55555555-5555-5555-5555-555555555555', 'e5f6a7b8-c9d0-4e5f-2a3b-4c5d6e7f8a9b', 1, 'active', '2023-03-02 18:20:00+07', '2025-12-02 18:20:00+07');
INSERT INTO public.subscriptions VALUES ('66666666-6666-6666-6666-666666666666', 'f6a7b8c9-d0e1-4f5a-3b4c-5d6e7f8a9b0c', 3, 'active', '2023-03-15 20:30:00+07', '2025-12-15 20:30:00+07');
INSERT INTO public.subscriptions VALUES ('77777777-7777-7777-7777-777777777777', 'a7b8c9d0-e1f2-4a5b-4c5d-6e7f8a9b0c1d', 2, 'active', '2023-04-01 15:45:00+07', '2025-12-01 15:45:00+07');
INSERT INTO public.subscriptions VALUES ('88888888-8888-8888-8888-888888888888', 'b8c9d0e1-f2a3-4b5c-5d6e-7f8a9b0c1d2e', 1, 'past_due', '2023-04-20 22:10:00+07', '2025-11-20 22:10:00+07');
INSERT INTO public.subscriptions VALUES ('99999999-9999-9999-9999-999999999999', 'c9d0e1f2-a3b4-4c5d-6e7f-8a9b0c1d2e3f', 2, 'active', '2023-05-05 17:55:00+07', '2025-12-05 17:55:00+07');
INSERT INTO public.subscriptions VALUES ('aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 'd0e1f2a3-b4c5-4d5e-7f8a-9b0c1d2e3f4a', 3, 'active', '2023-05-18 19:40:00+07', '2025-12-18 19:40:00+07');
INSERT INTO public.subscriptions VALUES ('bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb', 'e1f2a3b4-c5d6-4e5f-8a9b-0c1d2e3f4a5b', 1, 'active', '2023-06-02 16:25:00+07', '2025-12-02 16:25:00+07');
INSERT INTO public.subscriptions VALUES ('cccccccc-cccc-cccc-cccc-cccccccccccc', 'f2a3b4c5-d6e7-4f5a-9b0c-1d2e3f4a5b6c', 2, 'active', '2023-06-15 21:50:00+07', '2025-12-15 21:50:00+07');
INSERT INTO public.subscriptions VALUES ('dddddddd-dddd-dddd-dddd-dddddddddddd', 'a3b4c5d6-e7f8-4a5b-0c1d-2e3f4a5b6c7d', 3, 'cancelled', '2023-07-01 18:15:00+07', '2024-07-01 18:15:00+07');
INSERT INTO public.subscriptions VALUES ('eeeeeeee-eeee-eeee-eeee-eeeeeeeeeeee', 'b4c5d6e7-f8a9-4b5c-1d2e-3f4a5b6c7d8e', 1, 'active', '2023-07-20 23:30:00+07', '2025-12-20 23:30:00+07');
INSERT INTO public.subscriptions VALUES ('ffffffff-ffff-ffff-ffff-ffffffffffff', 'c5d6e7f8-a9b0-4c5d-2e3f-4a5b6c7d8e9f', 2, 'active', '2023-08-05 15:20:00+07', '2025-12-05 15:20:00+07');
INSERT INTO public.subscriptions VALUES ('12121212-1212-1212-1212-121212121212', 'd6e7f8a9-b0c1-4d5e-3f4a-5b6c7d8e9f0a', 3, 'active', '2023-08-18 20:45:00+07', '2025-12-18 20:45:00+07');
INSERT INTO public.subscriptions VALUES ('23232323-2323-2323-2323-232323232323', 'e7f8a9b0-c1d2-4e5f-4a5b-6c7d8e9f0a1b', 1, 'active', '2023-09-02 17:10:00+07', '2025-12-02 17:10:00+07');
INSERT INTO public.subscriptions VALUES ('34343434-3434-3434-3434-343434343434', 'f8a9b0c1-d2e3-4f5a-5b6c-7d8e9f0a1b2c', 2, 'active', '2023-09-15 22:25:00+07', '2025-12-15 22:25:00+07');
INSERT INTO public.subscriptions VALUES ('45454545-4545-4545-4545-454545454545', 'a9b0c1d2-e3f4-4a5b-6c7d-8e9f0a1b2c3d', 3, 'past_due', '2023-10-01 19:00:00+07', '2025-11-01 19:00:00+07');
INSERT INTO public.subscriptions VALUES ('56565656-5656-5656-5656-565656565656', 'b0c1d2e3-f4a5-4b5c-7d8e-9f0a1b2c3d4e', 1, 'active', '2023-10-20 16:35:00+07', '2025-12-20 16:35:00+07');
INSERT INTO public.subscriptions VALUES ('67676767-6767-6767-6767-676767676767', 'c1d2e3f4-a5b6-4c5d-8e9f-0a1b2c3d4e5f', 2, 'active', '2023-11-05 21:15:00+07', '2025-12-05 21:15:00+07');
INSERT INTO public.subscriptions VALUES ('78787878-7878-7878-7878-787878787878', 'd2e3f4a5-b6c7-4d5e-9f0a-1b2c3d4e5f6a', 3, 'active', '2023-11-18 18:50:00+07', '2025-12-18 18:50:00+07');
INSERT INTO public.subscriptions VALUES ('89898989-8989-8989-8989-898989898989', 'e3f4a5b6-c7d8-4e5f-0a1b-2c3d4e5f6a7b', 1, 'cancelled', '2023-12-02 23:20:00+07', '2024-12-02 23:20:00+07');
INSERT INTO public.subscriptions VALUES ('9a9a9a9a-9a9a-9a9a-9a9a-9a9a9a9a9a9a', 'f4a5b6c7-d8e9-4f5a-1b2c-3d4e5f6a7b8c', 2, 'active', '2023-12-15 15:40:00+07', '2025-12-15 15:40:00+07');
INSERT INTO public.subscriptions VALUES ('abababab-abab-abab-abab-abababababab', 'a5b6c7d8-e9f0-4a5b-2c3d-4e5f6a7b8c9d', 3, 'active', '2024-01-05 20:05:00+07', '2025-12-05 20:05:00+07');
INSERT INTO public.subscriptions VALUES ('bcbcbcbc-bcbc-bcbc-bcbc-bcbcbcbcbcbc', 'b6c7d8e9-f0a1-4b5c-3d4e-5f6a7b8c9d0e', 1, 'active', '2024-01-20 17:30:00+07', '2025-12-20 17:30:00+07');
INSERT INTO public.subscriptions VALUES ('cdcdcdcd-cdcd-cdcd-cdcd-cdcdcdcdcdcd', 'c7d8e9f0-a1b2-4c5d-4e5f-6a7b8c9d0e1f', 2, 'active', '2024-02-05 22:45:00+07', '2025-12-05 22:45:00+07');
INSERT INTO public.subscriptions VALUES ('dededede-dede-dede-dede-dededededede', 'd8e9f0a1-b2c3-4d5e-5f6a-7b8c9d0e1f2a', 3, 'active', '2024-02-18 19:15:00+07', '2025-12-18 19:15:00+07');
INSERT INTO public.subscriptions VALUES ('efefefef-efef-efef-efef-efefefefefef', 'e9f0a1b2-c3d4-4e5f-6a7b-8c9d0e1f2a3b', 1, 'active', '2024-03-02 16:50:00+07', '2025-12-02 16:50:00+07');
INSERT INTO public.subscriptions VALUES ('f0f0f0f0-f0f0-f0f0-f0f0-f0f0f0f0f0f0', 'f0a1b2c3-d4e5-4f5a-7b8c-9d0e1f2a3b4c', 2, 'active', '2024-03-15 21:25:00+07', '2025-12-15 21:25:00+07');
INSERT INTO public.subscriptions VALUES ('a1a1a1a1-a1a1-a1a1-a1a1-a1a1a1a1a1a1', 'a1b2c3d4-e5f6-4a5b-8c9d-0e1f2a3b4c50', 3, 'active', '2024-04-01 18:10:00+07', '2025-12-01 18:10:00+07');
INSERT INTO public.subscriptions VALUES ('b2b2b2b2-b2b2-b2b2-b2b2-b2b2b2b2b2b2', 'b2c3d4e5-f6a7-4b5c-9d0e-1f2a3b4c5d60', 1, 'active', '2024-04-20 23:35:00+07', '2025-12-20 23:35:00+07');
INSERT INTO public.subscriptions VALUES ('c3c3c3c3-c3c3-c3c3-c3c3-c3c3c3c3c3c3', 'c3d4e5f6-a7b8-4c5d-0e1f-2a3b4c5d6e70', 2, 'active', '2024-05-05 15:55:00+07', '2025-12-05 15:55:00+07');
INSERT INTO public.subscriptions VALUES ('d4d4d4d4-d4d4-d4d4-d4d4-d4d4d4d4d4d4', 'd4e5f6a7-b8c9-4d5e-1f2a-3b4c5d6e7f80', 3, 'active', '2024-05-18 20:20:00+07', '2025-12-18 20:20:00+07');
INSERT INTO public.subscriptions VALUES ('e5e5e5e5-e5e5-e5e5-e5e5-e5e5e5e5e5e5', 'e5f6a7b8-c9d0-4e5f-2a3b-4c5d6e7f8a90', 1, 'active', '2024-06-02 17:45:00+07', '2025-12-02 17:45:00+07');
INSERT INTO public.subscriptions VALUES ('f6f6f6f6-f6f6-f6f6-f6f6-f6f6f6f6f6f6', 'f6a7b8c9-d0e1-4f5a-3b4c-5d6e7f8a9ba0', 2, 'active', '2024-06-15 22:10:00+07', '2025-12-15 22:10:00+07');
INSERT INTO public.subscriptions VALUES ('a7a7a7a7-a7a7-a7a7-a7a7-a7a7a7a7a7a7', 'a7b8c9d0-e1f2-4a5b-4c5d-6e7f8a9b0cb0', 3, 'active', '2024-07-01 19:35:00+07', '2025-12-01 19:35:00+07');
INSERT INTO public.subscriptions VALUES ('b8b8b8b8-b8b8-b8b8-b8b8-b8b8b8b8b8b8', 'b8c9d0e1-f2a3-4b5c-5d6e-7f8a9b0c1dc0', 1, 'active', '2024-07-20 16:00:00+07', '2025-12-20 16:00:00+07');
INSERT INTO public.subscriptions VALUES ('c9c9c9c9-c9c9-c9c9-c9c9-c9c9c9c9c9c9', 'c9d0e1f2-a3b4-4c5d-6e7f-8a9b0c1d2ed0', 2, 'active', '2024-08-05 21:30:00+07', '2025-12-05 21:30:00+07');
INSERT INTO public.subscriptions VALUES ('d0d0d0d0-d0d0-d0d0-d0d0-d0d0d0d0d0d0', 'd0e1f2a3-b4c5-4d5e-7f8a-9b0c1d2e3fe0', 3, 'active', '2024-08-18 18:55:00+07', '2025-12-18 18:55:00+07');
INSERT INTO public.subscriptions VALUES ('e1e1e1e1-e1e1-e1e1-e1e1-e1e1e1e1e1e1', 'e1f2a3b4-c5d6-4e5f-8a9b-0c1d2e3f4af0', 1, 'active', '2024-09-02 23:15:00+07', '2025-12-02 23:15:00+07');
INSERT INTO public.subscriptions VALUES ('f2f2f2f2-f2f2-f2f2-f2f2-f2f2f2f2f2f2', 'f2a3b4c5-d6e7-4f5a-9b0c-1d2e3f4a5bf1', 2, 'active', '2024-09-15 15:40:00+07', '2025-12-15 15:40:00+07');
INSERT INTO public.subscriptions VALUES ('a3a3a3a3-a3a3-a3a3-a3a3-a3a3a3a3a3a3', 'a3b4c5d6-e7f8-4a5b-0c1d-2e3f4a5b6cf2', 3, 'active', '2024-10-01 20:10:00+07', '2025-12-01 20:10:00+07');
INSERT INTO public.subscriptions VALUES ('b4b4b4b4-b4b4-b4b4-b4b4-b4b4b4b4b4b4', 'b4c5d6e7-f8a9-4b5c-1d2e-3f4a5b6c7df3', 1, 'active', '2024-10-20 17:25:00+07', '2025-12-20 17:25:00+07');
INSERT INTO public.subscriptions VALUES ('c5c5c5c5-c5c5-c5c5-c5c5-c5c5c5c5c5c5', 'c5d6e7f8-a9b0-4c5d-2e3f-4a5b6c7d8ef4', 2, 'active', '2024-11-05 22:50:00+07', '2025-12-05 22:50:00+07');
INSERT INTO public.subscriptions VALUES ('d6d6d6d6-d6d6-d6d6-d6d6-d6d6d6d6d6d6', 'd6e7f8a9-b0c1-4d5e-3f4a-5b6c7d8e9ff5', 3, 'active', '2024-11-18 19:20:00+07', '2025-12-18 19:20:00+07');
INSERT INTO public.subscriptions VALUES ('e7e7e7e7-e7e7-e7e7-e7e7-e7e7e7e7e7e7', 'e7f8a9b0-c1d2-4e5f-4a5b-6c7d8e9f0af6', 1, 'active', '2024-12-02 16:45:00+07', '2025-12-02 16:45:00+07');
INSERT INTO public.subscriptions VALUES ('f8f8f8f8-f8f8-f8f8-f8f8-f8f8f8f8f8f8', 'f8a9b0c1-d2e3-4f5a-5b6c-7d8e9f0a1bf7', 2, 'active', '2024-12-15 21:10:00+07', '2025-12-15 21:10:00+07');
INSERT INTO public.subscriptions VALUES ('a9a9a9a9-a9a9-a9a9-a9a9-a9a9a9a9a9a9', 'a9b0c1d2-e3f4-4a5b-6c7d-8e9f0a1b2cf8', 3, 'active', '2025-01-05 18:35:00+07', '2026-01-05 18:35:00+07');
INSERT INTO public.subscriptions VALUES ('b0b0b0b0-b0b0-b0b0-b0b0-b0b0b0b0b0b0', 'b0c1d2e3-f4a5-4b5c-7d8e-9f0a1b2c3df9', 1, 'active', '2025-01-20 23:00:00+07', '2026-01-20 23:00:00+07');


--
-- Name: plans_plan_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.plans_plan_id_seq', 3, true);


--
-- PostgreSQL database dump complete
--


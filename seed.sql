--
-- PostgreSQL database dump
--

-- Dumped from database version 17.4
-- Dumped by pg_dump version 17.4

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Data for Name: neurological_examination; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.neurological_examination VALUES (1, 1, true, NULL, '', true, false, false, true, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false);


--
-- Data for Name: cranial_nerve; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: patient; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.patient OVERRIDING SYSTEM VALUE VALUES (1, 'Giuseppe', 'Mancini', '1946-11-18', 'Taranto', 'Via della Costituzione 12', 'M', 'Pensionato', 'Italiano', 5, 'Vedovo', false, '3471234567', 'giuseppe.mancini@example.com');
INSERT INTO public.patient OVERRIDING SYSTEM VALUE VALUES (5, 'Elena', 'Russo', '1984-03-05', 'Lecce', 'Via Cesarea 9', 'F', 'Infermiera', 'Italiana', 16, 'Sposata', true, '3289988776', 'elena.russo@salento.it');
INSERT INTO public.patient OVERRIDING SYSTEM VALUE VALUES (6, 'Lorenzo', 'Del Vecchio', '2002-07-15', 'Bari', 'Via Archimede 3', 'M', 'Studente', 'Italiano', 13, 'Celibe', false, '3401122334', 'lorenzo.dv@student.uniba.it');
INSERT INTO public.patient OVERRIDING SYSTEM VALUE VALUES (7, 'Rosaria', 'Gentile', '1938-09-27', 'Andria', 'Contrada Santa Lucia 88', 'F', 'Casalinga', 'Italiana', 3, 'Vedova', true, '0883256874', 'rosaria.gentile@libero.it');
INSERT INTO public.patient OVERRIDING SYSTEM VALUE VALUES (8, 'Francesco', 'Lamanna', '1975-02-21', 'Lucera', 'Via Nazzaro Sauro 14', 'M', 'Impiegato amministrativo', 'Italiano', 13, 'Sposato', false, '3475566778', 'francesco.lamanna@email.it');
INSERT INTO public.patient OVERRIDING SYSTEM VALUE VALUES (9, 'Teresa', 'Molfetta', '1969-06-04', 'San Severo', 'Via Giulio Cesare 20', 'F', 'Casalinga', 'Italiana', 5, 'Sposata', true, '3887766550', 'teresa.molfetta@libero.it');
INSERT INTO public.patient OVERRIDING SYSTEM VALUE VALUES (10, 'Antonio', 'De Rosa', '1961-12-13', 'Cerignola', 'Via della Libertà 77', 'M', 'Operaio metalmeccanico', 'Italiano', 8, 'Divorziato', false, '3485566277', 'antonio.derosa@tin.it');


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (1, 'cicciopasticcio', 'qwerty', 'ciccio@pasticcio.com', 'ciccio', 'pasticcio', '2000-01-01', 'via pacinco');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (2, 'wee', 'wee', 'ciccio@wee.com', 'wee', 'wee', '2000-01-01', 'via wewe');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (3, 'ciccio', 'poiuyt', 'ciccio@ciccio.ciccio', 'ciccio', 'ciccio', '1955-05-15', 'via ciccio');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (4, 'cicciopasticcio', 'qwerty', 'ciccio@pasticcio.com', 'ciccio', 'pasticcio', '2000-01-01', 'via pacinco');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (5, 'admin', 'admin', 'admin@admin.admin', 'admin', 'admin', '2025-05-30', '138 Spring Avenue');


--
-- Data for Name: treatment_path; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.treatment_path OVERRIDING SYSTEM VALUE VALUES (1, 'prima visita', '2004-10-27', '2004-10-27', 6, 1, NULL);
INSERT INTO public.treatment_path OVERRIDING SYSTEM VALUE VALUES (2, 'Seconda visita', '2025-06-04', NULL, 5, 1, NULL);


--
-- Data for Name: report; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.report OVERRIDING SYSTEM VALUE VALUES (1, 1, 6, 1, '2025-06-09', NULL, 'non pervenuta', 'Alzheimer');


--
-- Name: neurological_examination_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.neurological_examination_id_seq', 1, true);


--
-- Name: patient_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.patient_id_seq', 10, true);


--
-- Name: report_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.report_id_seq', 1, true);


--
-- Name: treatment_path_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.treatment_path_id_seq', 2, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.users_user_id_seq', 5, true);


--
-- PostgreSQL database dump complete
--


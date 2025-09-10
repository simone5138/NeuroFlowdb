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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: cranial_nerve; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cranial_nerve (
    neurological_examination_id bigint NOT NULL,
    nerve character varying(20) NOT NULL,
    side character varying(20) NOT NULL,
    present boolean DEFAULT false
);


ALTER TABLE public.cranial_nerve OWNER TO postgres;

--
-- Name: neurological_examination_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.neurological_examination_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.neurological_examination_id_seq OWNER TO postgres;

--
-- Name: neurological_examination; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.neurological_examination (
    id bigint DEFAULT nextval('public.neurological_examination_id_seq'::regclass) NOT NULL,
    report_id bigint NOT NULL,
    performed boolean,
    date date,
    reason_not_performed text,
    orientation boolean DEFAULT false,
    apraxia boolean DEFAULT false,
    psychosis boolean DEFAULT false,
    attention boolean DEFAULT false,
    behavieur boolean DEFAULT false,
    memory boolean DEFAULT false,
    mood boolean DEFAULT false,
    language boolean DEFAULT false,
    agnosia boolean DEFAULT false,
    anosognosia boolean DEFAULT false,
    palmomental boolean DEFAULT false,
    pseudodulbar_effect boolean DEFAULT false,
    trornmer boolean DEFAULT false,
    myerson boolean DEFAULT false,
    palmar_grasp boolean DEFAULT false,
    snout boolean DEFAULT false,
    hoffman boolean DEFAULT false,
    yawning boolean DEFAULT false,
    plantar boolean DEFAULT false,
    not_standing boolean DEFAULT false,
    gait_normal boolean DEFAULT false,
    myopathic boolean DEFAULT false,
    choreiform boolean DEFAULT false,
    antalgic boolean DEFAULT false,
    hemiplegic boolean DEFAULT false,
    spastic_displegic boolean DEFAULT false,
    bizarre boolean DEFAULT false,
    parkinsonian boolean DEFAULT false,
    ataxic boolean DEFAULT false,
    neuropathic boolean DEFAULT false,
    sensory boolean DEFAULT false,
    romberg_positive boolean DEFAULT false
);


ALTER TABLE public.neurological_examination OWNER TO postgres;

--
-- Name: patient; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.patient (
    id bigint NOT NULL,
    first_name character varying(255) NOT NULL,
    last_name character varying(255) NOT NULL,
    date_birth date NOT NULL,
    city_birth character varying(255) NOT NULL,
    address character varying(255) NOT NULL,
    gender character varying(1) NOT NULL,
    occupation character varying(255),
    nationality character varying(255),
    study_years integer,
    marital_status character varying(255),
    caregiver boolean,
    phone_number character varying(255),
    mail character varying(255)
);


ALTER TABLE public.patient OWNER TO postgres;

--
-- Name: patient_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.patient ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.patient_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: report; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.report (
    id bigint NOT NULL,
    treatment_path_id bigint NOT NULL,
    patient_id bigint NOT NULL,
    user_id bigint NOT NULL,
    opening_date date NOT NULL,
    closing_date date,
    diagnosis text NOT NULL,
    project_course text NOT NULL
);


ALTER TABLE public.report OWNER TO postgres;

--
-- Name: report_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.report ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.report_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: treatment_path; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.treatment_path (
    id bigint NOT NULL,
    type character varying(255) NOT NULL,
    date_start date NOT NULL,
    date_end date,
    patient_id bigint NOT NULL,
    user_id bigint NOT NULL,
    report_id bigint
);


ALTER TABLE public.treatment_path OWNER TO postgres;

--
-- Name: treatment_path_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.treatment_path ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.treatment_path_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(255) NOT NULL,
    password text NOT NULL,
    email text NOT NULL,
    first_name character varying(255) NOT NULL,
    last_name character varying(255) NOT NULL,
    date_birth date,
    address character varying(255)
);


ALTER TABLE public.users OWNER TO postgres;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.users ALTER COLUMN user_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.users_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Data for Name: cranial_nerve; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cranial_nerve (neurological_examination_id, nerve, side, present) FROM stdin;
\.


--
-- Data for Name: neurological_examination; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.neurological_examination (id, report_id, performed, date, reason_not_performed, orientation, apraxia, psychosis, attention, behavieur, memory, mood, language, agnosia, anosognosia, palmomental, pseudodulbar_effect, trornmer, myerson, palmar_grasp, snout, hoffman, yawning, plantar, not_standing, gait_normal, myopathic, choreiform, antalgic, hemiplegic, spastic_displegic, bizarre, parkinsonian, ataxic, neuropathic, sensory, romberg_positive) FROM stdin;
1	1	t	\N		t	f	f	t	f	t	f	f	f	f	f	f	f	f	f	f	f	f	f	f	f	f	f	f	f	f	f	f	f	f	f	f
\.


--
-- Data for Name: patient; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.patient (id, first_name, last_name, date_birth, city_birth, address, gender, occupation, nationality, study_years, marital_status, caregiver, phone_number, mail) FROM stdin;
1	Giuseppe	Mancini	1946-11-18	Taranto	Via della Costituzione 12	M	Pensionato	Italiano	5	Vedovo	f	3471234567	giuseppe.mancini@example.com
5	Elena	Russo	1984-03-05	Lecce	Via Cesarea 9	F	Infermiera	Italiana	16	Sposata	t	3289988776	elena.russo@salento.it
6	Lorenzo	Del Vecchio	2002-07-15	Bari	Via Archimede 3	M	Studente	Italiano	13	Celibe	f	3401122334	lorenzo.dv@student.uniba.it
7	Rosaria	Gentile	1938-09-27	Andria	Contrada Santa Lucia 88	F	Casalinga	Italiana	3	Vedova	t	0883256874	rosaria.gentile@libero.it
8	Francesco	Lamanna	1975-02-21	Lucera	Via Nazzaro Sauro 14	M	Impiegato amministrativo	Italiano	13	Sposato	f	3475566778	francesco.lamanna@email.it
9	Teresa	Molfetta	1969-06-04	San Severo	Via Giulio Cesare 20	F	Casalinga	Italiana	5	Sposata	t	3887766550	teresa.molfetta@libero.it
10	Antonio	De Rosa	1961-12-13	Cerignola	Via della Libertà 77	M	Operaio metalmeccanico	Italiano	8	Divorziato	f	3485566277	antonio.derosa@tin.it
\.


--
-- Data for Name: report; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.report (id, treatment_path_id, patient_id, user_id, opening_date, closing_date, diagnosis, project_course) FROM stdin;
1	1	6	1	2025-06-09	\N	non pervenuta	Alzheimer
\.


--
-- Data for Name: treatment_path; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.treatment_path (id, type, date_start, date_end, patient_id, user_id, report_id) FROM stdin;
1	prima visita	2004-10-27	2004-10-27	6	1	\N
2	Seconda visita	2025-06-04	\N	5	1	\N
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (user_id, username, password, email, first_name, last_name, date_birth, address) FROM stdin;
1	cicciopasticcio	qwerty	ciccio@pasticcio.com	ciccio	pasticcio	2000-01-01	via pacinco
2	wee	wee	ciccio@wee.com	wee	wee	2000-01-01	via wewe
3	ciccio	poiuyt	ciccio@ciccio.ciccio	ciccio	ciccio	1955-05-15	via ciccio
4	cicciopasticcio	qwerty	ciccio@pasticcio.com	ciccio	pasticcio	2000-01-01	via pacinco
5	admin	admin	admin@admin.admin	admin	admin	2025-05-30	138 Spring Avenue
\.


--
-- Name: neurological_examination_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.neurological_examination_id_seq', 1, true);


--
-- Name: patient_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.patient_id_seq', 10, true);


--
-- Name: report_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.report_id_seq', 1, true);


--
-- Name: treatment_path_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.treatment_path_id_seq', 2, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_user_id_seq', 5, true);


--
-- Name: cranial_nerve cranial_nerve_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cranial_nerve
    ADD CONSTRAINT cranial_nerve_pkey PRIMARY KEY (neurological_examination_id, nerve, side);


--
-- Name: neurological_examination neurological_examination_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.neurological_examination
    ADD CONSTRAINT neurological_examination_pkey PRIMARY KEY (id);


--
-- Name: patient patient_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.patient
    ADD CONSTRAINT patient_pkey PRIMARY KEY (id);


--
-- Name: report report_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.report
    ADD CONSTRAINT report_pkey PRIMARY KEY (id);


--
-- Name: treatment_path treatment_path_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.treatment_path
    ADD CONSTRAINT treatment_path_pkey PRIMARY KEY (id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: cranial_nerve cranial_nerve_neurological_examination_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cranial_nerve
    ADD CONSTRAINT cranial_nerve_neurological_examination_id_fkey FOREIGN KEY (neurological_examination_id) REFERENCES public.neurological_examination(id) ON DELETE CASCADE;


--
-- Name: treatment_path fk_patient; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.treatment_path
    ADD CONSTRAINT fk_patient FOREIGN KEY (patient_id) REFERENCES public.patient(id) ON DELETE CASCADE;


--
-- Name: report fk_patient; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.report
    ADD CONSTRAINT fk_patient FOREIGN KEY (patient_id) REFERENCES public.patient(id) ON DELETE CASCADE;


--
-- Name: treatment_path fk_report; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.treatment_path
    ADD CONSTRAINT fk_report FOREIGN KEY (report_id) REFERENCES public.report(id) ON DELETE CASCADE;


--
-- Name: report fk_treatment_path; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.report
    ADD CONSTRAINT fk_treatment_path FOREIGN KEY (treatment_path_id) REFERENCES public.treatment_path(id) ON DELETE CASCADE;


--
-- Name: treatment_path fk_user; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.treatment_path
    ADD CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- Name: report fk_user; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.report
    ADD CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--


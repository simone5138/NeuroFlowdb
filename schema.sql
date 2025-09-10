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
-- Name: cranial_nerve; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cranial_nerve (
    neurological_examination_id bigint NOT NULL,
    nerve character varying(20) NOT NULL,
    side character varying(20) NOT NULL,
    present boolean DEFAULT false
);


--
-- Name: neurological_examination_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.neurological_examination_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: neurological_examination; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: patient; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: patient_id_seq; Type: SEQUENCE; Schema: public; Owner: -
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
-- Name: report; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: report_id_seq; Type: SEQUENCE; Schema: public; Owner: -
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
-- Name: treatment_path; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: treatment_path_id_seq; Type: SEQUENCE; Schema: public; Owner: -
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
-- Name: users; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: -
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
-- Name: cranial_nerve cranial_nerve_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cranial_nerve
    ADD CONSTRAINT cranial_nerve_pkey PRIMARY KEY (neurological_examination_id, nerve, side);


--
-- Name: neurological_examination neurological_examination_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.neurological_examination
    ADD CONSTRAINT neurological_examination_pkey PRIMARY KEY (id);


--
-- Name: patient patient_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.patient
    ADD CONSTRAINT patient_pkey PRIMARY KEY (id);


--
-- Name: report report_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report
    ADD CONSTRAINT report_pkey PRIMARY KEY (id);


--
-- Name: treatment_path treatment_path_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.treatment_path
    ADD CONSTRAINT treatment_path_pkey PRIMARY KEY (id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: cranial_nerve cranial_nerve_neurological_examination_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cranial_nerve
    ADD CONSTRAINT cranial_nerve_neurological_examination_id_fkey FOREIGN KEY (neurological_examination_id) REFERENCES public.neurological_examination(id) ON DELETE CASCADE;


--
-- Name: treatment_path fk_patient; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.treatment_path
    ADD CONSTRAINT fk_patient FOREIGN KEY (patient_id) REFERENCES public.patient(id) ON DELETE CASCADE;


--
-- Name: report fk_patient; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report
    ADD CONSTRAINT fk_patient FOREIGN KEY (patient_id) REFERENCES public.patient(id) ON DELETE CASCADE;


--
-- Name: treatment_path fk_report; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.treatment_path
    ADD CONSTRAINT fk_report FOREIGN KEY (report_id) REFERENCES public.report(id) ON DELETE CASCADE;


--
-- Name: report fk_treatment_path; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report
    ADD CONSTRAINT fk_treatment_path FOREIGN KEY (treatment_path_id) REFERENCES public.treatment_path(id) ON DELETE CASCADE;


--
-- Name: treatment_path fk_user; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.treatment_path
    ADD CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- Name: report fk_user; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report
    ADD CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--


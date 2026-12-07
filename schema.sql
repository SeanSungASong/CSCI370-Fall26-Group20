--
-- PostgreSQL database dump
--

\restrict DIAGb6bsS3tKdVuMk34MKDku62BVuJb3UImni2GIe6Y7OKzGmZzOVsF94oYzFze

-- Dumped from database version 17.11 (Debian 17.11-1.pgdg13+2)
-- Dumped by pg_dump version 17.11 (Debian 17.11-1.pgdg13+2)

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
-- Name: climate_analysis; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA climate_analysis;


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: emission_from_fire; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.emission_from_fire (
    domain_code character varying(10) NOT NULL,
    domain character varying(100),
    area_code integer NOT NULL,
    area character varying(100),
    element_code integer NOT NULL,
    element character varying(100),
    item_code integer NOT NULL,
    item character varying(100),
    year_code integer NOT NULL,
    year integer NOT NULL,
    source_code integer NOT NULL,
    source character varying(100),
    unit character varying(10),
    value numeric(20,6) NOT NULL,
    flag character(1),
    flag_description character varying(100),
    CONSTRAINT chk_fire_value CHECK ((value >= (0)::numeric))
);


--
-- Name: annual_fire_ch4; Type: VIEW; Schema: climate_analysis; Owner: -
--

CREATE VIEW climate_analysis.annual_fire_ch4 AS
 SELECT area_code,
    year,
    round(sum(value), 3) AS total_fire_ch4_kt
   FROM public.emission_from_fire
  WHERE ((element_code = 7225) AND ((unit)::text = 'kt'::text))
  GROUP BY area_code, year;


--
-- Name: temp_change_land; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.temp_change_land (
    domain_code character varying(10) NOT NULL,
    domain character varying(100),
    area_code integer NOT NULL,
    area character varying(100),
    element_code integer NOT NULL,
    element character varying(100),
    month_code integer NOT NULL,
    month character varying(50),
    year_code integer NOT NULL,
    year integer NOT NULL,
    unit character varying(10),
    value numeric(20,6) NOT NULL,
    flag character(1),
    flag_description character varying(100),
    CONSTRAINT chk_temp_year CHECK ((year = year_code))
);


--
-- Name: annual_temperature; Type: VIEW; Schema: climate_analysis; Owner: -
--

CREATE VIEW climate_analysis.annual_temperature AS
 SELECT area_code,
    year,
    round(avg(value), 3) AS avg_temperature_change
   FROM public.temp_change_land
  WHERE ((element_code = 7271) AND ((month_code >= 7001) AND (month_code <= 7012)))
  GROUP BY area_code, year;


--
-- Name: temperature_fire_comparison; Type: VIEW; Schema: climate_analysis; Owner: -
--

CREATE VIEW climate_analysis.temperature_fire_comparison AS
 SELECT t.area_code,
    t.year,
    t.avg_temperature_change,
    f.total_fire_ch4_kt
   FROM (climate_analysis.annual_temperature t
     JOIN climate_analysis.annual_fire_ch4 f ON (((t.area_code = f.area_code) AND (t.year = f.year))));


--
-- Name: agemissions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.agemissions (
    domain_code character varying(10) NOT NULL,
    domain character varying(100),
    area_code integer NOT NULL,
    area character varying(100),
    element_code integer NOT NULL,
    element character varying(100),
    item_code integer NOT NULL,
    item character varying(100),
    year_code integer NOT NULL,
    year integer NOT NULL,
    unit character varying(10),
    value numeric(20,6) NOT NULL,
    flag character(1),
    flag_description character varying(100),
    CONSTRAINT chk_ag_unit CHECK (((unit)::text = ANY ((ARRAY['kt'::character varying, 'TJ'::character varying])::text[])))
);


--
-- Name: area; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.area (
    area_code integer NOT NULL,
    area character varying(100) NOT NULL
);


--
-- Name: climate_report_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.climate_report_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: climate_report; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.climate_report (
    report_id integer DEFAULT nextval('public.climate_report_id_seq'::regclass) NOT NULL,
    report_name character varying(100) NOT NULL,
    area_code integer
);


--
-- Name: agemissions agemissions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.agemissions
    ADD CONSTRAINT agemissions_pkey PRIMARY KEY (area_code, element_code, item_code, year);


--
-- Name: area area_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.area
    ADD CONSTRAINT area_pkey PRIMARY KEY (area_code);


--
-- Name: climate_report climate_report_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.climate_report
    ADD CONSTRAINT climate_report_pkey PRIMARY KEY (report_id);


--
-- Name: emission_from_fire emission_from_fire_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.emission_from_fire
    ADD CONSTRAINT emission_from_fire_pkey PRIMARY KEY (area_code, item_code, element_code, year, source_code);


--
-- Name: temp_change_land temp_change_land_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.temp_change_land
    ADD CONSTRAINT temp_change_land_pkey PRIMARY KEY (area_code, element_code, month_code, year_code);


--
-- Name: climate_report climate_report_area_code_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.climate_report
    ADD CONSTRAINT climate_report_area_code_fkey FOREIGN KEY (area_code) REFERENCES public.area(area_code);


--
-- Name: temp_change_land fk_temp_area; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.temp_change_land
    ADD CONSTRAINT fk_temp_area FOREIGN KEY (area_code) REFERENCES public.area(area_code);


--
-- PostgreSQL database dump complete
--

\unrestrict DIAGb6bsS3tKdVuMk34MKDku62BVuJb3UImni2GIe6Y7OKzGmZzOVsF94oYzFze


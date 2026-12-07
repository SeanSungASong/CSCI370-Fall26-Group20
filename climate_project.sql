--
-- PostgreSQL database dump
--

\restrict 9aLuiIshGzZjmdYs7QiXYVfc22FhrR1yaab9VKoqJxkFtcFh2YJIzeTbBi3gtpQ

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
-- Data for Name: agemissions; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.agemissions (domain_code, domain, area_code, area, element_code, element, item_code, item, year_code, year, unit, value, flag, flag_description) FROM stdin;
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6504	Fertilizers Manufacturing	1990	1990	kt	16040.820514	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6504	Fertilizers Manufacturing	1991	1991	kt	15986.921149	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6504	Fertilizers Manufacturing	1992	1992	kt	15686.658655	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6504	Fertilizers Manufacturing	1993	1993	kt	15340.383364	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6504	Fertilizers Manufacturing	1994	1994	kt	15556.430295	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6504	Fertilizers Manufacturing	1995	1995	kt	15470.740804	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6504	Fertilizers Manufacturing	1996	1996	kt	15630.596288	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6504	Fertilizers Manufacturing	1997	1997	kt	15873.656644	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6504	Fertilizers Manufacturing	1998	1998	kt	16025.749867	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6504	Fertilizers Manufacturing	1999	1999	kt	16297.567274	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6504	Fertilizers Manufacturing	2000	2000	kt	16254.052514	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6504	Fertilizers Manufacturing	2001	2001	kt	16341.208842	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6504	Fertilizers Manufacturing	2002	2002	kt	16500.400719	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6504	Fertilizers Manufacturing	2003	2003	kt	16747.265877	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6504	Fertilizers Manufacturing	2004	2004	kt	16225.965881	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6504	Fertilizers Manufacturing	2005	2005	kt	16145.819413	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6504	Fertilizers Manufacturing	2006	2006	kt	16698.558181	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6504	Fertilizers Manufacturing	2007	2007	kt	16069.148825	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6504	Fertilizers Manufacturing	2008	2008	kt	16170.345727	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6504	Fertilizers Manufacturing	2009	2009	kt	15766.700206	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6504	Fertilizers Manufacturing	2010	2010	kt	15989.095992	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6504	Fertilizers Manufacturing	2011	2011	kt	17025.793538	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6504	Fertilizers Manufacturing	2012	2012	kt	15887.735821	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6504	Fertilizers Manufacturing	2013	2013	kt	20688.347394	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6504	Fertilizers Manufacturing	2014	2014	kt	21881.061821	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6504	Fertilizers Manufacturing	2015	2015	kt	21627.872844	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6504	Fertilizers Manufacturing	2016	2016	kt	22486.636570	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6504	Fertilizers Manufacturing	2017	2017	kt	25492.116625	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6504	Fertilizers Manufacturing	2018	2018	kt	27599.362949	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6504	Fertilizers Manufacturing	2019	2019	kt	28225.971567	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6504	Fertilizers Manufacturing	2020	2020	kt	27547.329077	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6504	Fertilizers Manufacturing	2021	2021	kt	28635.404643	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6504	Fertilizers Manufacturing	2022	2022	kt	28635.404643	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6504	Fertilizers Manufacturing	2023	2023	kt	28635.404643	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6504	Fertilizers Manufacturing	1990	1990	kt	25.800065	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6504	Fertilizers Manufacturing	1991	1991	kt	25.713373	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6504	Fertilizers Manufacturing	1992	1992	kt	25.230430	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6504	Fertilizers Manufacturing	1993	1993	kt	24.673481	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6504	Fertilizers Manufacturing	1994	1994	kt	25.020971	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6504	Fertilizers Manufacturing	1995	1995	kt	24.883148	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6504	Fertilizers Manufacturing	1996	1996	kt	25.140260	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6504	Fertilizers Manufacturing	1997	1997	kt	25.531198	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6504	Fertilizers Manufacturing	1998	1998	kt	25.775825	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6504	Fertilizers Manufacturing	1999	1999	kt	26.213016	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6504	Fertilizers Manufacturing	2000	2000	kt	26.143027	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6504	Fertilizers Manufacturing	2001	2001	kt	26.283209	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6504	Fertilizers Manufacturing	2002	2002	kt	26.539254	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6504	Fertilizers Manufacturing	2003	2003	kt	26.936312	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6504	Fertilizers Manufacturing	2004	2004	kt	26.097852	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6504	Fertilizers Manufacturing	2005	2005	kt	25.968945	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6504	Fertilizers Manufacturing	2006	2006	kt	26.857970	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6504	Fertilizers Manufacturing	2007	2007	kt	25.845628	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6504	Fertilizers Manufacturing	2008	2008	kt	26.008393	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6504	Fertilizers Manufacturing	2009	2009	kt	24.021356	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6504	Fertilizers Manufacturing	2010	2010	kt	24.729441	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6504	Fertilizers Manufacturing	2011	2011	kt	27.465058	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6504	Fertilizers Manufacturing	2012	2012	kt	24.748631	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6504	Fertilizers Manufacturing	2013	2013	kt	25.394499	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6504	Fertilizers Manufacturing	2014	2014	kt	24.615026	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6504	Fertilizers Manufacturing	2015	2015	kt	21.238930	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6504	Fertilizers Manufacturing	2016	2016	kt	23.287168	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6504	Fertilizers Manufacturing	2017	2017	kt	25.360313	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6504	Fertilizers Manufacturing	2018	2018	kt	26.268869	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6504	Fertilizers Manufacturing	2019	2019	kt	25.305742	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6504	Fertilizers Manufacturing	2020	2020	kt	31.226686	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6504	Fertilizers Manufacturing	2021	2021	kt	32.372354	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6504	Fertilizers Manufacturing	2022	2022	kt	32.372354	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6504	Fertilizers Manufacturing	2023	2023	kt	32.372354	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6504	Fertilizers Manufacturing	1990	1990	kt	22877.837739	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6504	Fertilizers Manufacturing	1991	1991	kt	22800.964994	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6504	Fertilizers Manufacturing	1992	1992	kt	22372.722605	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6504	Fertilizers Manufacturing	1993	1993	kt	21878.855829	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6504	Fertilizers Manufacturing	1994	1994	kt	22186.987610	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6504	Fertilizers Manufacturing	1995	1995	kt	22064.775024	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6504	Fertilizers Manufacturing	1996	1996	kt	22292.765188	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6504	Fertilizers Manufacturing	1997	1997	kt	22639.424114	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6504	Fertilizers Manufacturing	1998	1998	kt	22856.343492	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6504	Fertilizers Manufacturing	1999	1999	kt	23244.016514	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6504	Fertilizers Manufacturing	2000	2000	kt	23181.954669	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6504	Fertilizers Manufacturing	2001	2001	kt	23306.259227	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6504	Fertilizers Manufacturing	2002	2002	kt	23533.303029	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6504	Fertilizers Manufacturing	2003	2003	kt	23885.388557	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6504	Fertilizers Manufacturing	2004	2004	kt	23141.896661	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6504	Fertilizers Manufacturing	2005	2005	kt	23027.589838	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6504	Fertilizers Manufacturing	2006	2006	kt	23815.920231	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6504	Fertilizers Manufacturing	2007	2007	kt	22918.240245	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6504	Fertilizers Manufacturing	2008	2008	kt	23062.569872	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6504	Fertilizers Manufacturing	2009	2009	kt	22132.359546	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6504	Fertilizers Manufacturing	2010	2010	kt	22542.397857	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6504	Fertilizers Manufacturing	2011	2011	kt	24304.033908	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6504	Fertilizers Manufacturing	2012	2012	kt	22446.123036	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6504	Fertilizers Manufacturing	2013	2013	kt	27417.889629	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6504	Fertilizers Manufacturing	2014	2014	kt	28404.043711	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6504	Fertilizers Manufacturing	2015	2015	kt	27256.189294	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6504	Fertilizers Manufacturing	2016	2016	kt	28657.736090	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6504	Fertilizers Manufacturing	2017	2017	kt	32212.599570	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6504	Fertilizers Manufacturing	2018	2018	kt	34560.613234	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6504	Fertilizers Manufacturing	2019	2019	kt	34931.993197	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6504	Fertilizers Manufacturing	2020	2020	kt	35822.400867	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6504	Fertilizers Manufacturing	2021	2021	kt	37214.078453	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6504	Fertilizers Manufacturing	2022	2022	kt	37214.078453	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6504	Fertilizers Manufacturing	2023	2023	kt	37214.078453	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6997	Pesticides Manufacturing	1990	1990	kt	13718.093336	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6997	Pesticides Manufacturing	1991	1991	kt	13087.587239	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6997	Pesticides Manufacturing	1992	1992	kt	14055.143539	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6997	Pesticides Manufacturing	1993	1993	kt	12897.879014	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6997	Pesticides Manufacturing	1994	1994	kt	14345.731316	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6997	Pesticides Manufacturing	1995	1995	kt	14329.614945	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6997	Pesticides Manufacturing	1996	1996	kt	15347.844015	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6997	Pesticides Manufacturing	1997	1997	kt	15690.283458	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6997	Pesticides Manufacturing	1998	1998	kt	15280.070836	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6997	Pesticides Manufacturing	1999	1999	kt	14203.654484	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6997	Pesticides Manufacturing	2000	2000	kt	13955.582582	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6997	Pesticides Manufacturing	2001	2001	kt	13898.187548	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6997	Pesticides Manufacturing	2002	2002	kt	13010.942043	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6997	Pesticides Manufacturing	2003	2003	kt	12204.552229	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6997	Pesticides Manufacturing	2004	2004	kt	12781.514135	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6997	Pesticides Manufacturing	2005	2005	kt	12486.867480	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6997	Pesticides Manufacturing	2006	2006	kt	12120.620950	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6997	Pesticides Manufacturing	2007	2007	kt	12952.490087	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6997	Pesticides Manufacturing	2008	2008	kt	13258.283226	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6997	Pesticides Manufacturing	2009	2009	kt	12459.298665	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6997	Pesticides Manufacturing	2010	2010	kt	13739.024898	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6997	Pesticides Manufacturing	2011	2011	kt	14219.985279	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6997	Pesticides Manufacturing	2012	2012	kt	14701.593137	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6997	Pesticides Manufacturing	2013	2013	kt	15154.642806	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6997	Pesticides Manufacturing	2014	2014	kt	14804.913309	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6997	Pesticides Manufacturing	2015	2015	kt	13896.328902	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6997	Pesticides Manufacturing	2016	2016	kt	14527.763714	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6997	Pesticides Manufacturing	2017	2017	kt	14866.886117	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6997	Pesticides Manufacturing	2018	2018	kt	14099.272302	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6997	Pesticides Manufacturing	2019	2019	kt	15750.587891	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6997	Pesticides Manufacturing	2020	2020	kt	15546.089168	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6997	Pesticides Manufacturing	2021	2021	kt	15307.040333	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6997	Pesticides Manufacturing	2022	2022	kt	14835.445388	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6997	Pesticides Manufacturing	2023	2023	kt	14931.201552	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6997	Pesticides Manufacturing	1990	1990	kt	0.365843	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6997	Pesticides Manufacturing	1991	1991	kt	0.350359	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6997	Pesticides Manufacturing	1992	1992	kt	0.369187	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6997	Pesticides Manufacturing	1993	1993	kt	0.340497	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6997	Pesticides Manufacturing	1994	1994	kt	0.379322	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6997	Pesticides Manufacturing	1995	1995	kt	0.379602	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6997	Pesticides Manufacturing	1996	1996	kt	0.404733	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6997	Pesticides Manufacturing	1997	1997	kt	0.392992	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6997	Pesticides Manufacturing	1998	1998	kt	0.384727	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6997	Pesticides Manufacturing	1999	1999	kt	0.363120	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6997	Pesticides Manufacturing	2000	2000	kt	0.361843	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6997	Pesticides Manufacturing	2001	2001	kt	0.349494	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6997	Pesticides Manufacturing	2002	2002	kt	0.348436	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6997	Pesticides Manufacturing	2003	2003	kt	0.325914	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6997	Pesticides Manufacturing	2004	2004	kt	0.342100	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6997	Pesticides Manufacturing	2005	2005	kt	0.334975	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6997	Pesticides Manufacturing	2006	2006	kt	0.292565	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6997	Pesticides Manufacturing	2007	2007	kt	0.351998	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6997	Pesticides Manufacturing	2008	2008	kt	0.322337	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6997	Pesticides Manufacturing	2009	2009	kt	0.310985	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6997	Pesticides Manufacturing	2010	2010	kt	0.341402	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6997	Pesticides Manufacturing	2011	2011	kt	0.359944	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6997	Pesticides Manufacturing	2012	2012	kt	0.380533	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6997	Pesticides Manufacturing	2013	2013	kt	0.391498	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6997	Pesticides Manufacturing	2014	2014	kt	0.383826	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6997	Pesticides Manufacturing	2015	2015	kt	0.371198	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6997	Pesticides Manufacturing	2016	2016	kt	0.397049	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6997	Pesticides Manufacturing	2017	2017	kt	0.411382	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6997	Pesticides Manufacturing	2018	2018	kt	0.394951	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6997	Pesticides Manufacturing	2019	2019	kt	0.453221	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6997	Pesticides Manufacturing	2020	2020	kt	0.447303	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6997	Pesticides Manufacturing	2021	2021	kt	0.440334	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6997	Pesticides Manufacturing	2022	2022	kt	0.426782	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6997	Pesticides Manufacturing	2023	2023	kt	0.429544	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6997	Pesticides Manufacturing	1990	1990	kt	0.164032	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6997	Pesticides Manufacturing	1991	1991	kt	0.157106	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6997	Pesticides Manufacturing	1992	1992	kt	0.165528	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6997	Pesticides Manufacturing	1993	1993	kt	0.152658	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6997	Pesticides Manufacturing	1994	1994	kt	0.170071	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6997	Pesticides Manufacturing	1995	1995	kt	0.170215	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6997	Pesticides Manufacturing	1996	1996	kt	0.181474	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6997	Pesticides Manufacturing	1997	1997	kt	0.186084	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6997	Pesticides Manufacturing	1998	1998	kt	0.177318	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6997	Pesticides Manufacturing	1999	1999	kt	0.162803	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6997	Pesticides Manufacturing	2000	2000	kt	0.162254	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6997	Pesticides Manufacturing	2001	2001	kt	0.161083	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6997	Pesticides Manufacturing	2002	2002	kt	0.151863	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6997	Pesticides Manufacturing	2003	2003	kt	0.142051	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6997	Pesticides Manufacturing	2004	2004	kt	0.144818	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6997	Pesticides Manufacturing	2005	2005	kt	0.141788	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6997	Pesticides Manufacturing	2006	2006	kt	0.136360	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6997	Pesticides Manufacturing	2007	2007	kt	0.148998	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6997	Pesticides Manufacturing	2008	2008	kt	0.150254	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6997	Pesticides Manufacturing	2009	2009	kt	0.140494	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6997	Pesticides Manufacturing	2010	2010	kt	0.154223	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6997	Pesticides Manufacturing	2011	2011	kt	0.157484	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6997	Pesticides Manufacturing	2012	2012	kt	0.155654	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6997	Pesticides Manufacturing	2013	2013	kt	0.160154	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6997	Pesticides Manufacturing	2014	2014	kt	0.157032	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6997	Pesticides Manufacturing	2015	2015	kt	0.141271	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6997	Pesticides Manufacturing	2016	2016	kt	0.145453	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6997	Pesticides Manufacturing	2017	2017	kt	0.150700	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6997	Pesticides Manufacturing	2018	2018	kt	0.133447	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6997	Pesticides Manufacturing	2019	2019	kt	0.146688	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6997	Pesticides Manufacturing	2020	2020	kt	0.144771	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6997	Pesticides Manufacturing	2021	2021	kt	0.142523	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6997	Pesticides Manufacturing	2022	2022	kt	0.138138	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6997	Pesticides Manufacturing	2023	2023	kt	0.139033	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6997	Pesticides Manufacturing	1990	1990	kt	13771.805457	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6997	Pesticides Manufacturing	1991	1991	kt	13139.030390	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6997	Pesticides Manufacturing	1992	1992	kt	14109.345791	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6997	Pesticides Manufacturing	1993	1993	kt	12947.867315	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6997	Pesticides Manufacturing	1994	1994	kt	14401.421028	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6997	Pesticides Manufacturing	1995	1995	kt	14385.350685	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6997	Pesticides Manufacturing	1996	1996	kt	15407.267074	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6997	Pesticides Manufacturing	1997	1997	kt	15750.599388	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6997	Pesticides Manufacturing	1998	1998	kt	15337.832383	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6997	Pesticides Manufacturing	1999	1999	kt	14256.964625	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6997	Pesticides Manufacturing	2000	2000	kt	14008.711466	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6997	Pesticides Manufacturing	2001	2001	kt	13950.660423	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6997	Pesticides Manufacturing	2002	2002	kt	13060.941856	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6997	Pesticides Manufacturing	2003	2003	kt	12251.321438	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6997	Pesticides Manufacturing	2004	2004	kt	12829.469809	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6997	Pesticides Manufacturing	2005	2005	kt	12533.820648	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6997	Pesticides Manufacturing	2006	2006	kt	12164.948261	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6997	Pesticides Manufacturing	2007	2007	kt	13001.830514	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6997	Pesticides Manufacturing	2008	2008	kt	13307.125897	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6997	Pesticides Manufacturing	2009	2009	kt	12505.237171	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6997	Pesticides Manufacturing	2010	2010	kt	13789.453268	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6997	Pesticides Manufacturing	2011	2011	kt	14271.796918	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6997	Pesticides Manufacturing	2012	2012	kt	14753.496248	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6997	Pesticides Manufacturing	2013	2013	kt	15208.045527	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6997	Pesticides Manufacturing	2014	2014	kt	14857.273924	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6997	Pesticides Manufacturing	2015	2015	kt	13944.159162	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6997	Pesticides Manufacturing	2016	2016	kt	14577.426146	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6997	Pesticides Manufacturing	2017	2017	kt	14918.340309	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6997	Pesticides Manufacturing	2018	2018	kt	14145.694321	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6997	Pesticides Manufacturing	2019	2019	kt	15802.150445	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6997	Pesticides Manufacturing	2020	2020	kt	15596.978064	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6997	Pesticides Manufacturing	2021	2021	kt	15357.138261	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6997	Pesticides Manufacturing	2022	2022	kt	14884.001787	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6997	Pesticides Manufacturing	2023	2023	kt	14980.072557	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6507	Food Processing	1990	1990	kt	66233.196963	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6507	Food Processing	1991	1991	kt	69897.602380	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6507	Food Processing	1992	1992	kt	57456.442076	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6507	Food Processing	1993	1993	kt	52070.591654	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6507	Food Processing	1994	1994	kt	51230.986371	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6507	Food Processing	1995	1995	kt	95609.974672	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6507	Food Processing	1996	1996	kt	96571.708956	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6507	Food Processing	1997	1997	kt	108809.609607	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6507	Food Processing	1998	1998	kt	107683.264145	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6507	Food Processing	1999	1999	kt	107357.313477	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6507	Food Processing	2000	2000	kt	115020.741279	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6507	Food Processing	2001	2001	kt	123461.985190	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6507	Food Processing	2002	2002	kt	115248.964260	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6507	Food Processing	2003	2003	kt	118839.462155	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6507	Food Processing	2004	2004	kt	121669.185701	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6507	Food Processing	2005	2005	kt	121445.876375	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6507	Food Processing	2006	2006	kt	128324.573191	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6507	Food Processing	2007	2007	kt	126123.156904	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6507	Food Processing	2008	2008	kt	128057.617350	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6507	Food Processing	2009	2009	kt	117313.172614	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6507	Food Processing	2010	2010	kt	119238.812683	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6507	Food Processing	2011	2011	kt	109406.529390	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6507	Food Processing	2012	2012	kt	104940.388121	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6507	Food Processing	2013	2013	kt	107114.522111	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6507	Food Processing	2014	2014	kt	108399.860726	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6507	Food Processing	2015	2015	kt	101961.475659	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6507	Food Processing	2016	2016	kt	105120.146473	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6507	Food Processing	2017	2017	kt	102188.657378	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6507	Food Processing	2018	2018	kt	103172.988784	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6507	Food Processing	2019	2019	kt	95150.869141	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6507	Food Processing	2020	2020	kt	96959.021637	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6507	Food Processing	2021	2021	kt	107477.452820	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6507	Food Processing	2022	2022	kt	106272.233906	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6507	Food Processing	2023	2023	kt	106272.233906	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6507	Food Processing	1990	1990	kt	29.470081	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6507	Food Processing	1991	1991	kt	32.101466	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6507	Food Processing	1992	1992	kt	20.918619	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6507	Food Processing	1993	1993	kt	14.831158	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6507	Food Processing	1994	1994	kt	12.535743	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6507	Food Processing	1995	1995	kt	13.481981	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6507	Food Processing	1996	1996	kt	13.177072	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6507	Food Processing	1997	1997	kt	15.556567	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6507	Food Processing	1998	1998	kt	15.109696	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6507	Food Processing	1999	1999	kt	15.768364	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6507	Food Processing	2000	2000	kt	15.825596	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6507	Food Processing	2001	2001	kt	20.339496	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6507	Food Processing	2002	2002	kt	18.340544	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6507	Food Processing	2003	2003	kt	19.831227	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6507	Food Processing	2004	2004	kt	22.045656	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6507	Food Processing	2005	2005	kt	19.740865	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6507	Food Processing	2006	2006	kt	22.615426	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6507	Food Processing	2007	2007	kt	17.536590	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6507	Food Processing	2008	2008	kt	24.308104	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6507	Food Processing	2009	2009	kt	20.836391	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6507	Food Processing	2010	2010	kt	23.905592	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6507	Food Processing	2011	2011	kt	22.118533	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6507	Food Processing	2012	2012	kt	18.321855	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6507	Food Processing	2013	2013	kt	20.203790	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6507	Food Processing	2014	2014	kt	20.254020	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6507	Food Processing	2015	2015	kt	16.017906	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6507	Food Processing	2016	2016	kt	14.968326	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6507	Food Processing	2017	2017	kt	14.907574	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6507	Food Processing	2018	2018	kt	14.481918	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6507	Food Processing	2019	2019	kt	13.877796	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6507	Food Processing	2020	2020	kt	12.241581	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6507	Food Processing	2021	2021	kt	11.818095	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6507	Food Processing	2022	2022	kt	10.741491	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6507	Food Processing	2023	2023	kt	10.741491	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6507	Food Processing	1990	1990	kt	0.968349	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6507	Food Processing	1991	1991	kt	1.021169	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6507	Food Processing	1992	1992	kt	0.844117	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6507	Food Processing	1993	1993	kt	0.786717	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6507	Food Processing	1994	1994	kt	0.784665	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6507	Food Processing	1995	1995	kt	0.972704	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6507	Food Processing	1996	1996	kt	0.972545	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6507	Food Processing	1997	1997	kt	1.084940	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6507	Food Processing	1998	1998	kt	1.073635	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6507	Food Processing	1999	1999	kt	1.213564	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6507	Food Processing	2000	2000	kt	1.261032	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6507	Food Processing	2001	2001	kt	1.413857	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6507	Food Processing	2002	2002	kt	1.277131	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6507	Food Processing	2003	2003	kt	1.336374	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6507	Food Processing	2004	2004	kt	1.341121	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6507	Food Processing	2005	2005	kt	1.370317	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6507	Food Processing	2006	2006	kt	1.409692	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6507	Food Processing	2007	2007	kt	1.363659	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6507	Food Processing	2008	2008	kt	1.338575	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6507	Food Processing	2009	2009	kt	1.243519	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6507	Food Processing	2010	2010	kt	1.225838	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6507	Food Processing	2011	2011	kt	1.134843	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6507	Food Processing	2012	2012	kt	1.022914	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6507	Food Processing	2013	2013	kt	1.042506	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6507	Food Processing	2014	2014	kt	1.034558	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6507	Food Processing	2015	2015	kt	0.951636	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6507	Food Processing	2016	2016	kt	0.936455	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6507	Food Processing	2017	2017	kt	0.940938	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6507	Food Processing	2018	2018	kt	0.948699	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6507	Food Processing	2019	2019	kt	0.938588	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6507	Food Processing	2020	2020	kt	0.865377	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6507	Food Processing	2021	2021	kt	0.874812	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6507	Food Processing	2022	2022	kt	0.899741	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6507	Food Processing	2023	2023	kt	0.899741	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6507	Food Processing	1992	1992	kt	12.015900	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6507	Food Processing	1993	1993	kt	34.620300	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6507	Food Processing	1994	1994	kt	68.409900	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6507	Food Processing	1995	1995	kt	106.241656	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6507	Food Processing	1996	1996	kt	149.887836	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6507	Food Processing	1997	1997	kt	200.561967	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6507	Food Processing	1998	1998	kt	258.310865	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6507	Food Processing	1999	1999	kt	324.821971	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6507	Food Processing	2000	2000	kt	400.273665	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6507	Food Processing	2001	2001	kt	484.390336	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6507	Food Processing	2002	2002	kt	577.642093	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6507	Food Processing	2003	2003	kt	680.446274	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6507	Food Processing	2004	2004	kt	793.202319	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6507	Food Processing	2005	2005	kt	904.848365	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6507	Food Processing	2006	2006	kt	1027.037819	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6507	Food Processing	2007	2007	kt	1160.249669	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6507	Food Processing	2008	2008	kt	1305.048122	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6507	Food Processing	2009	2009	kt	1964.376834	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6507	Food Processing	2010	2010	kt	2781.903260	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6507	Food Processing	2011	2011	kt	3580.886318	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6507	Food Processing	2012	2012	kt	4399.919156	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6507	Food Processing	2013	2013	kt	5239.357834	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6507	Food Processing	2014	2014	kt	6099.802169	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6507	Food Processing	2015	2015	kt	6981.857275	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6507	Food Processing	2016	2016	kt	7885.782761	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6507	Food Processing	2017	2017	kt	8822.412998	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6507	Food Processing	2018	2018	kt	9772.764548	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6507	Food Processing	2019	2019	kt	10736.786648	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6507	Food Processing	2020	2020	kt	11687.121279	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6507	Food Processing	2021	2021	kt	12722.729321	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6507	Food Processing	2022	2022	kt	12722.729321	I	Value imputed by a receiving agency
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6507	Food Processing	2023	2023	kt	12722.729321	I	Value imputed by a receiving agency
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6507	Food Processing	1990	1990	kt	67314.971837	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6507	Food Processing	1991	1991	kt	71067.053222	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6507	Food Processing	1992	1992	kt	58277.870339	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6507	Food Processing	1993	1993	kt	52728.964365	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6507	Food Processing	1994	1994	kt	51858.333374	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6507	Food Processing	1995	1995	kt	96351.478482	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6507	Food Processing	1996	1996	kt	97348.279311	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6507	Food Processing	1997	1997	kt	109733.264575	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6507	Food Processing	1998	1998	kt	108649.159684	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6507	Food Processing	1999	1999	kt	108445.244083	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6507	Food Processing	2000	2000	kt	116198.305225	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6507	Food Processing	2001	2001	kt	124890.553589	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6507	Food Processing	2002	2002	kt	116678.581205	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6507	Food Processing	2003	2003	kt	120429.321882	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6507	Food Processing	2004	2004	kt	123435.063523	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6507	Food Processing	2005	2005	kt	123266.603061	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6507	Food Processing	2006	2006	kt	130358.411200	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6507	Food Processing	2007	2007	kt	128135.800750	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6507	Food Processing	2008	2008	kt	130398.014800	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6507	Food Processing	2009	2009	kt	120190.500853	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6507	Food Processing	2010	2010	kt	123014.919507	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6507	Food Processing	2011	2011	kt	113907.467909	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6507	Food Processing	2012	2012	kt	110124.391411	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6507	Food Processing	2013	2013	kt	113195.850164	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6507	Food Processing	2014	2014	kt	115340.933202	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6507	Food Processing	2015	2015	kt	109644.017979	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6507	Food Processing	2016	2016	kt	113673.202981	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6507	Food Processing	2017	2017	kt	111677.831120	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6507	Food Processing	2018	2018	kt	113602.652398	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6507	Food Processing	2019	2019	kt	106524.959972	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6507	Food Processing	2020	2020	kt	109218.232147	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6507	Food Processing	2021	2021	kt	120762.913961	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6507	Food Processing	2022	2022	kt	119534.156331	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6507	Food Processing	2023	2023	kt	119534.156331	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6507	Food Processing	1995	1995	TJ	576137.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6507	Food Processing	1996	1996	TJ	586445.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6507	Food Processing	1997	1997	TJ	669125.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6507	Food Processing	1998	1998	TJ	639051.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6507	Food Processing	1999	1999	TJ	578119.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6507	Food Processing	2000	2000	TJ	683874.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6507	Food Processing	2001	2001	TJ	611115.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6507	Food Processing	2002	2002	TJ	654055.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6507	Food Processing	2003	2003	TJ	649537.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6507	Food Processing	2004	2004	TJ	629420.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6507	Food Processing	2005	2005	TJ	599619.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6507	Food Processing	2006	2006	TJ	671177.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6507	Food Processing	2007	2007	TJ	701499.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6507	Food Processing	2008	2008	TJ	725946.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6507	Food Processing	2009	2009	TJ	671909.776000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6507	Food Processing	2010	2010	TJ	689265.750000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6507	Food Processing	2011	2011	TJ	686763.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6507	Food Processing	2012	2012	TJ	725971.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6507	Food Processing	2013	2013	TJ	742912.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6507	Food Processing	2014	2014	TJ	784733.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6507	Food Processing	2015	2015	TJ	750536.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6507	Food Processing	2016	2016	TJ	822648.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6507	Food Processing	2017	2017	TJ	797969.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6507	Food Processing	2018	2018	TJ	810194.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6507	Food Processing	2019	2019	TJ	718091.133000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6507	Food Processing	2020	2020	TJ	804131.482000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6507	Food Processing	2021	2021	TJ	905973.120000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6507	Food Processing	2022	2022	TJ	851285.065000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6507	Food Processing	2023	2023	TJ	851285.065000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6507	Food Processing	1990	1990	TJ	264279.922437	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6507	Food Processing	1991	1991	TJ	287373.455443	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6507	Food Processing	1992	1992	TJ	187321.114400	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6507	Food Processing	1993	1993	TJ	130577.524171	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6507	Food Processing	1994	1994	TJ	109552.883580	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6507	Food Processing	1995	1995	TJ	108545.747148	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6507	Food Processing	1996	1996	TJ	106272.575888	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6507	Food Processing	1997	1997	TJ	127840.700239	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6507	Food Processing	1998	1998	TJ	123695.889566	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6507	Food Processing	1999	1999	TJ	118500.062193	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6507	Food Processing	2000	2000	TJ	116592.295716	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6507	Food Processing	2001	2001	TJ	156898.769356	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6507	Food Processing	2002	2002	TJ	137995.331070	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6507	Food Processing	2003	2003	TJ	152379.885576	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6507	Food Processing	2004	2004	TJ	171555.051333	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6507	Food Processing	2005	2005	TJ	148166.718020	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6507	Food Processing	2006	2006	TJ	177410.674469	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6507	Food Processing	2007	2007	TJ	128254.504150	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6507	Food Processing	2008	2008	TJ	199866.054915	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6507	Food Processing	2009	2009	TJ	168419.411416	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6507	Food Processing	2010	2010	TJ	197126.036000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6507	Food Processing	2011	2011	TJ	183386.008000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6507	Food Processing	2012	2012	TJ	148287.844000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6507	Food Processing	2013	2013	TJ	165359.960000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6507	Food Processing	2014	2014	TJ	166058.168000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6507	Food Processing	2015	2015	TJ	124279.468000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6507	Food Processing	2016	2016	TJ	113723.420000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6507	Food Processing	2017	2017	TJ	111954.808000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6507	Food Processing	2018	2018	TJ	102240.493000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6507	Food Processing	2019	2019	TJ	93691.740000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6507	Food Processing	2020	2020	TJ	82730.024000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6507	Food Processing	2021	2021	TJ	82824.500000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6507	Food Processing	2022	2022	TJ	71904.178000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6507	Food Processing	2023	2023	TJ	71904.178000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6507	Food Processing	1990	1990	TJ	214617.600000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6507	Food Processing	1991	1991	TJ	219337.200000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6507	Food Processing	1992	1992	TJ	209761.200000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6507	Food Processing	1993	1993	TJ	213505.200000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6507	Food Processing	1994	1994	TJ	221252.400000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6507	Food Processing	1995	1995	TJ	244674.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6507	Food Processing	1996	1996	TJ	244299.600000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6507	Food Processing	1997	1997	TJ	253717.200000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6507	Food Processing	1998	1998	TJ	262364.400000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6507	Food Processing	1999	1999	TJ	266173.200000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6507	Food Processing	2000	2000	TJ	272977.200000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6507	Food Processing	2001	2001	TJ	288403.200000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6507	Food Processing	2002	2002	TJ	277066.800000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6507	Food Processing	2003	2003	TJ	293065.200000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6507	Food Processing	2004	2004	TJ	287283.600000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6507	Food Processing	2005	2005	TJ	296971.200000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6507	Food Processing	2006	2006	TJ	305308.800000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6507	Food Processing	2007	2007	TJ	302727.600000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6507	Food Processing	2008	2008	TJ	306342.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6507	Food Processing	2009	2009	TJ	303760.800000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6507	Food Processing	2010	2010	TJ	278190.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6507	Food Processing	2011	2011	TJ	277290.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6507	Food Processing	2012	2012	TJ	277416.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6507	Food Processing	2013	2013	TJ	267325.200000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6507	Food Processing	2014	2014	TJ	266590.800000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6507	Food Processing	2015	2015	TJ	278874.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6507	Food Processing	2016	2016	TJ	290138.400000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6507	Food Processing	2017	2017	TJ	286100.305200	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6507	Food Processing	2018	2018	TJ	288163.490400	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6507	Food Processing	2019	2019	TJ	279334.825200	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6507	Food Processing	2020	2020	TJ	279057.272400	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6507	Food Processing	2021	2021	TJ	349716.812400	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6507	Food Processing	2022	2022	TJ	369475.369200	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6507	Food Processing	2023	2023	TJ	369475.369200	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6507	Food Processing	1992	1992	TJ	19635.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6507	Food Processing	1993	1993	TJ	20030.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6507	Food Processing	1994	1994	TJ	20819.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6507	Food Processing	1995	1995	TJ	19531.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6507	Food Processing	1996	1996	TJ	19495.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6507	Food Processing	1997	1997	TJ	20288.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6507	Food Processing	1998	1998	TJ	20998.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6507	Food Processing	1999	1999	TJ	21337.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6507	Food Processing	2000	2000	TJ	19307.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6507	Food Processing	2001	2001	TJ	18926.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6507	Food Processing	2002	2002	TJ	17699.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6507	Food Processing	2003	2003	TJ	17496.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6507	Food Processing	2004	2004	TJ	11263.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6507	Food Processing	2005	2005	TJ	11915.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6507	Food Processing	2006	2006	TJ	25843.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6507	Food Processing	2007	2007	TJ	26317.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6507	Food Processing	2008	2008	TJ	25457.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6507	Food Processing	2009	2009	TJ	24830.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6507	Food Processing	2010	2010	TJ	24259.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6507	Food Processing	2011	2011	TJ	24275.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6507	Food Processing	2012	2012	TJ	23889.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6507	Food Processing	2013	2013	TJ	21448.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6507	Food Processing	2014	2014	TJ	20445.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6507	Food Processing	2015	2015	TJ	19948.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6507	Food Processing	2016	2016	TJ	24232.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6507	Food Processing	2017	2017	TJ	21422.934000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6507	Food Processing	2018	2018	TJ	22724.823000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6507	Food Processing	2019	2019	TJ	22052.598000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6507	Food Processing	2020	2020	TJ	21812.124000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6507	Food Processing	2021	2021	TJ	20524.511000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6507	Food Processing	2022	2022	TJ	19982.194000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6507	Food Processing	2023	2023	TJ	19982.194000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6815	Food Transport	1990	1990	kt	41976.729405	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6815	Food Transport	1991	1991	kt	41153.971746	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6815	Food Transport	1992	1992	kt	42690.870174	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6815	Food Transport	1993	1993	kt	43334.297543	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6815	Food Transport	1994	1994	kt	44781.196677	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6815	Food Transport	1995	1995	kt	46138.970998	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6815	Food Transport	1996	1996	kt	47065.212416	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6815	Food Transport	1997	1997	kt	47638.912461	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6815	Food Transport	1998	1998	kt	48661.538458	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6815	Food Transport	1999	1999	kt	49948.528953	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6815	Food Transport	2000	2000	kt	51164.671287	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6815	Food Transport	2001	2001	kt	51307.789237	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6815	Food Transport	2002	2002	kt	52638.147283	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6815	Food Transport	2003	2003	kt	53880.431397	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6815	Food Transport	2004	2004	kt	54885.979131	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6815	Food Transport	2005	2005	kt	56127.993085	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6815	Food Transport	2006	2006	kt	57278.793788	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6815	Food Transport	2007	2007	kt	57532.995106	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6815	Food Transport	2008	2008	kt	54524.751848	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6815	Food Transport	2009	2009	kt	52047.986047	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6815	Food Transport	2010	2010	kt	53863.870575	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6815	Food Transport	2011	2011	kt	54415.172250	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6815	Food Transport	2012	2012	kt	52821.789734	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6815	Food Transport	2013	2013	kt	54747.775567	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6815	Food Transport	2014	2014	kt	54719.990064	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6815	Food Transport	2015	2015	kt	57021.192531	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6815	Food Transport	2016	2016	kt	57393.768869	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6815	Food Transport	2017	2017	kt	57455.221325	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6815	Food Transport	2018	2018	kt	59300.850616	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6815	Food Transport	2019	2019	kt	58773.977643	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6815	Food Transport	2020	2020	kt	50903.088655	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6815	Food Transport	2021	2021	kt	55643.677441	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6815	Food Transport	2022	2022	kt	56417.782878	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6815	Food Transport	2023	2023	kt	56417.782878	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6815	Food Transport	1990	1990	kt	10.990158	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6815	Food Transport	1991	1991	kt	10.898157	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6815	Food Transport	1992	1992	kt	11.195520	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6815	Food Transport	1993	1993	kt	11.415153	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6815	Food Transport	1994	1994	kt	11.762825	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6815	Food Transport	1995	1995	kt	12.052930	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6815	Food Transport	1996	1996	kt	12.232516	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6815	Food Transport	1997	1997	kt	12.411029	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6815	Food Transport	1998	1998	kt	12.778351	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6815	Food Transport	1999	1999	kt	13.080100	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6815	Food Transport	2000	2000	kt	13.245167	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6815	Food Transport	2001	2001	kt	13.343867	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6815	Food Transport	2002	2002	kt	13.680138	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6815	Food Transport	2003	2003	kt	13.841370	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6815	Food Transport	2004	2004	kt	14.119752	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6815	Food Transport	2005	2005	kt	14.214108	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6815	Food Transport	2006	2006	kt	14.374438	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6815	Food Transport	2007	2007	kt	14.450861	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6815	Food Transport	2008	2008	kt	14.026132	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6815	Food Transport	2009	2009	kt	13.770385	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6815	Food Transport	2010	2010	kt	14.266550	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6815	Food Transport	2011	2011	kt	13.718134	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6815	Food Transport	2012	2012	kt	13.517608	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6815	Food Transport	2013	2013	kt	13.796712	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6815	Food Transport	2014	2014	kt	13.901245	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6815	Food Transport	2015	2015	kt	14.352048	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6815	Food Transport	2016	2016	kt	14.559863	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6815	Food Transport	2017	2017	kt	14.500320	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6815	Food Transport	2018	2018	kt	14.623816	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6815	Food Transport	2019	2019	kt	14.578515	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6815	Food Transport	2020	2020	kt	12.647670	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6815	Food Transport	2021	2021	kt	13.851519	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6815	Food Transport	2022	2022	kt	13.994022	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6815	Food Transport	2023	2023	kt	13.994022	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6815	Food Transport	1990	1990	kt	5.635560	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6815	Food Transport	1991	1991	kt	5.484797	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6815	Food Transport	1992	1992	kt	5.723756	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6815	Food Transport	1993	1993	kt	5.638612	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6815	Food Transport	1994	1994	kt	5.860137	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6815	Food Transport	1995	1995	kt	6.041567	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6815	Food Transport	1996	1996	kt	6.148482	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6815	Food Transport	1997	1997	kt	6.096163	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6815	Food Transport	1998	1998	kt	6.080509	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6815	Food Transport	1999	1999	kt	6.160678	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6815	Food Transport	2000	2000	kt	6.392319	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6815	Food Transport	2001	2001	kt	6.374683	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6815	Food Transport	2002	2002	kt	6.565608	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6815	Food Transport	2003	2003	kt	6.653667	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6815	Food Transport	2004	2004	kt	6.863513	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6815	Food Transport	2005	2005	kt	7.130168	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6815	Food Transport	2006	2006	kt	7.434366	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6815	Food Transport	2007	2007	kt	7.380418	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6815	Food Transport	2008	2008	kt	6.708930	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6815	Food Transport	2009	2009	kt	6.226097	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6815	Food Transport	2010	2010	kt	6.488746	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6815	Food Transport	2011	2011	kt	6.878280	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6815	Food Transport	2012	2012	kt	6.529112	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6815	Food Transport	2013	2013	kt	6.813867	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6815	Food Transport	2014	2014	kt	6.848192	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6815	Food Transport	2015	2015	kt	7.171940	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6815	Food Transport	2016	2016	kt	7.202431	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6815	Food Transport	2017	2017	kt	7.182088	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6815	Food Transport	2018	2018	kt	7.684754	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6815	Food Transport	2019	2019	kt	7.585854	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6815	Food Transport	2020	2020	kt	6.407262	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6815	Food Transport	2021	2021	kt	6.953170	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6815	Food Transport	2022	2022	kt	7.042511	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6815	Food Transport	2023	2023	kt	7.042511	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6815	Food Transport	1990	1990	kt	1712.944858	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6815	Food Transport	1991	1991	kt	1735.987883	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6815	Food Transport	1992	1992	kt	1760.231779	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6815	Food Transport	1993	1993	kt	27.954586	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6815	Food Transport	1994	1994	kt	76.036812	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6815	Food Transport	1995	1995	kt	145.416821	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6815	Food Transport	1996	1996	kt	244.003043	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6815	Food Transport	1997	1997	kt	345.259106	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6815	Food Transport	1998	1998	kt	448.108665	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6815	Food Transport	1999	1999	kt	592.173565	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6815	Food Transport	2000	2000	kt	704.490512	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6815	Food Transport	2001	2001	kt	842.525845	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6815	Food Transport	2002	2002	kt	976.846663	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6815	Food Transport	2003	2003	kt	1120.016145	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6815	Food Transport	2004	2004	kt	1260.673112	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6815	Food Transport	2005	2005	kt	1401.112628	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6815	Food Transport	2006	2006	kt	1503.439745	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6815	Food Transport	2007	2007	kt	1758.281338	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6815	Food Transport	2008	2008	kt	1948.738588	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6815	Food Transport	2009	2009	kt	2169.581151	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6815	Food Transport	2010	2010	kt	2597.519957	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6815	Food Transport	2011	2011	kt	3030.162177	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6815	Food Transport	2012	2012	kt	3496.624680	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6815	Food Transport	2013	2013	kt	3966.676966	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6815	Food Transport	2014	2014	kt	4386.189318	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6815	Food Transport	2015	2015	kt	4821.249619	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6815	Food Transport	2016	2016	kt	5268.330298	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6815	Food Transport	2017	2017	kt	5721.652410	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6815	Food Transport	2018	2018	kt	6196.523127	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6815	Food Transport	2019	2019	kt	6648.581502	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6815	Food Transport	2020	2020	kt	7108.665236	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6815	Food Transport	2021	2021	kt	7600.901645	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6815	Food Transport	2022	2022	kt	7600.901645	I	Value imputed by a receiving agency
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6815	Food Transport	2023	2023	kt	7600.901645	I	Value imputed by a receiving agency
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6815	Food Transport	1990	1990	kt	45490.822150	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6815	Food Transport	1991	1991	kt	44648.579193	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6815	Food Transport	1992	1992	kt	46281.371800	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6815	Food Transport	1993	1993	kt	45176.108617	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6815	Food Transport	1994	1994	kt	46739.528854	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6815	Food Transport	1995	1995	kt	48222.885074	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6815	Food Transport	1996	1996	kt	49281.073640	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6815	Food Transport	1997	1997	kt	49947.163548	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6815	Food Transport	1998	1998	kt	51078.775835	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6815	Food Transport	1999	1999	kt	52539.524939	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6815	Food Transport	2000	2000	kt	53933.990905	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6815	Food Transport	2001	2001	kt	54213.234423	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6815	Food Transport	2002	2002	kt	55737.924059	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6815	Food Transport	2003	2003	kt	57151.227780	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6815	Food Transport	2004	2004	kt	58360.836348	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6815	Food Transport	2005	2005	kt	59816.595208	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6815	Food Transport	2006	2006	kt	61154.824677	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6815	Food Transport	2007	2007	kt	61651.711209	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6815	Food Transport	2008	2008	kt	58644.088549	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6815	Food Transport	2009	2009	kt	56253.053743	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6815	Food Transport	2010	2010	kt	58580.371522	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6815	Food Transport	2011	2011	kt	59652.186447	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6815	Food Transport	2012	2012	kt	58427.121988	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6815	Food Transport	2013	2013	kt	60906.435125	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6815	Food Transport	2014	2014	kt	61310.185211	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6815	Food Transport	2015	2015	kt	64144.863593	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6815	Food Transport	2016	2016	kt	64978.419646	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6815	Food Transport	2017	2017	kt	65486.136113	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6815	Food Transport	2018	2018	kt	67943.300521	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6815	Food Transport	2019	2019	kt	67841.008777	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6815	Food Transport	2020	2020	kt	60063.813098	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6815	Food Transport	2021	2021	kt	65475.011545	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6815	Food Transport	2022	2022	kt	66276.782534	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6815	Food Transport	2023	2023	kt	66276.782534	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6815	Food Transport	1991	1991	TJ	12.369000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6815	Food Transport	1992	1992	TJ	17.236000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6815	Food Transport	1993	1993	TJ	32.271000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6815	Food Transport	1994	1994	TJ	58.528000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6815	Food Transport	1995	1995	TJ	89.900000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6815	Food Transport	1996	1996	TJ	98.487000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6815	Food Transport	1997	1997	TJ	148.459000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6815	Food Transport	1998	1998	TJ	171.275000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6815	Food Transport	1999	1999	TJ	190.960000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6815	Food Transport	2000	2000	TJ	363.630000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6815	Food Transport	2001	2001	TJ	490.172000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6815	Food Transport	2002	2002	TJ	503.161000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6815	Food Transport	2003	2003	TJ	617.334000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6815	Food Transport	2004	2004	TJ	689.099000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6815	Food Transport	2005	2005	TJ	770.195000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6815	Food Transport	2006	2006	TJ	798.188000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6815	Food Transport	2007	2007	TJ	830.614000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6815	Food Transport	2008	2008	TJ	872.774000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6815	Food Transport	2009	2009	TJ	1011.643336	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6815	Food Transport	2010	2010	TJ	1000.418050	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6815	Food Transport	2011	2011	TJ	1001.951000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6815	Food Transport	2012	2012	TJ	1004.772000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6815	Food Transport	2013	2013	TJ	1007.252000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6815	Food Transport	2014	2014	TJ	1187.393000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6815	Food Transport	2015	2015	TJ	1335.666000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6815	Food Transport	2016	2016	TJ	1421.815000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6815	Food Transport	2017	2017	TJ	1648.797000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6815	Food Transport	2018	2018	TJ	1708.410000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6815	Food Transport	2019	2019	TJ	1736.594053	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6815	Food Transport	2020	2020	TJ	1666.406054	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6815	Food Transport	2021	2021	TJ	1847.835042	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6815	Food Transport	2022	2022	TJ	2202.360125	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6815	Food Transport	2023	2023	TJ	2202.360125	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6506	Food Packaging	1990	1990	kt	36803.572705	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6506	Food Packaging	1991	1991	kt	43929.486109	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6506	Food Packaging	1992	1992	kt	36180.805988	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6506	Food Packaging	1993	1993	kt	34789.380094	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6506	Food Packaging	1994	1994	kt	32897.479509	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6506	Food Packaging	1995	1995	kt	49364.054252	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6506	Food Packaging	1996	1996	kt	49595.956399	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6506	Food Packaging	1997	1997	kt	51392.722671	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6506	Food Packaging	1998	1998	kt	41237.544552	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6506	Food Packaging	1999	1999	kt	39490.473192	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6506	Food Packaging	2000	2000	kt	42400.543658	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6506	Food Packaging	2001	2001	kt	41258.724907	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6506	Food Packaging	2002	2002	kt	31044.071259	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6506	Food Packaging	2003	2003	kt	31207.424617	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6506	Food Packaging	2004	2004	kt	31065.150944	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6506	Food Packaging	2005	2005	kt	30287.489246	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6506	Food Packaging	2006	2006	kt	29192.977874	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6506	Food Packaging	2007	2007	kt	30489.296229	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6506	Food Packaging	2008	2008	kt	30256.067299	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6506	Food Packaging	2009	2009	kt	25790.897680	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6506	Food Packaging	2010	2010	kt	26933.752456	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6506	Food Packaging	2011	2011	kt	25439.907410	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6506	Food Packaging	2012	2012	kt	24001.332272	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6506	Food Packaging	2013	2013	kt	23307.755615	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6506	Food Packaging	2014	2014	kt	25465.275819	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6506	Food Packaging	2015	2015	kt	24715.867686	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6506	Food Packaging	2016	2016	kt	23964.374391	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6506	Food Packaging	2017	2017	kt	20446.164204	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6506	Food Packaging	2018	2018	kt	19538.541015	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6506	Food Packaging	2019	2019	kt	18841.095473	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6506	Food Packaging	2020	2020	kt	18619.670118	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6506	Food Packaging	2021	2021	kt	20732.527336	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6506	Food Packaging	2022	2022	kt	21385.057117	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6506	Food Packaging	2023	2023	kt	21385.057117	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6506	Food Packaging	1990	1990	kt	12.070718	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6506	Food Packaging	1991	1991	kt	12.160496	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6506	Food Packaging	1992	1992	kt	6.117454	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6506	Food Packaging	1993	1993	kt	6.362339	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6506	Food Packaging	1994	1994	kt	5.373539	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6506	Food Packaging	1995	1995	kt	5.282137	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6506	Food Packaging	1996	1996	kt	5.280052	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6506	Food Packaging	1997	1997	kt	5.480136	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6506	Food Packaging	1998	1998	kt	4.020276	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6506	Food Packaging	1999	1999	kt	3.822699	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6506	Food Packaging	2000	2000	kt	3.927334	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6506	Food Packaging	2001	2001	kt	3.142286	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6506	Food Packaging	2002	2002	kt	3.999405	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6506	Food Packaging	2003	2003	kt	4.189679	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6506	Food Packaging	2004	2004	kt	3.778580	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6506	Food Packaging	2005	2005	kt	3.991614	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6506	Food Packaging	2006	2006	kt	4.117618	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6506	Food Packaging	2007	2007	kt	4.169876	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6506	Food Packaging	2008	2008	kt	4.344600	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6506	Food Packaging	2009	2009	kt	3.796471	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6506	Food Packaging	2010	2010	kt	4.648565	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6506	Food Packaging	2011	2011	kt	3.609367	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6506	Food Packaging	2012	2012	kt	2.919116	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6506	Food Packaging	2013	2013	kt	2.926297	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6506	Food Packaging	2014	2014	kt	3.527783	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6506	Food Packaging	2015	2015	kt	3.100040	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6506	Food Packaging	2016	2016	kt	2.477900	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6506	Food Packaging	2017	2017	kt	1.951793	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6506	Food Packaging	2018	2018	kt	1.426237	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6506	Food Packaging	2019	2019	kt	1.273334	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6506	Food Packaging	2020	2020	kt	1.069555	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6506	Food Packaging	2021	2021	kt	1.147819	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6506	Food Packaging	2022	2022	kt	1.060446	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6506	Food Packaging	2023	2023	kt	1.060446	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6506	Food Packaging	1990	1990	kt	0.523005	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6506	Food Packaging	1991	1991	kt	0.648099	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6506	Food Packaging	1992	1992	kt	0.533990	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6506	Food Packaging	1993	1993	kt	0.512630	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6506	Food Packaging	1994	1994	kt	0.488913	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6506	Food Packaging	1995	1995	kt	0.544890	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6506	Food Packaging	1996	1996	kt	0.542591	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6506	Food Packaging	1997	1997	kt	0.569049	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6506	Food Packaging	1998	1998	kt	0.442652	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6506	Food Packaging	1999	1999	kt	0.416754	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6506	Food Packaging	2000	2000	kt	0.435726	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6506	Food Packaging	2001	2001	kt	0.435511	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6506	Food Packaging	2002	2002	kt	0.330013	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6506	Food Packaging	2003	2003	kt	0.333176	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6506	Food Packaging	2004	2004	kt	0.320755	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6506	Food Packaging	2005	2005	kt	0.319584	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6506	Food Packaging	2006	2006	kt	0.301403	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6506	Food Packaging	2007	2007	kt	0.331059	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6506	Food Packaging	2008	2008	kt	0.331265	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6506	Food Packaging	2009	2009	kt	0.281862	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6506	Food Packaging	2010	2010	kt	0.276163	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6506	Food Packaging	2011	2011	kt	0.260394	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6506	Food Packaging	2012	2012	kt	0.227825	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6506	Food Packaging	2013	2013	kt	0.218737	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6506	Food Packaging	2014	2014	kt	0.239243	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6506	Food Packaging	2015	2015	kt	0.231571	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6506	Food Packaging	2016	2016	kt	0.218413	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6506	Food Packaging	2017	2017	kt	0.176270	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6506	Food Packaging	2018	2018	kt	0.147485	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6506	Food Packaging	2019	2019	kt	0.135682	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6506	Food Packaging	2020	2020	kt	0.124318	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6506	Food Packaging	2021	2021	kt	0.140214	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6506	Food Packaging	2022	2022	kt	0.143346	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6506	Food Packaging	2023	2023	kt	0.143346	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6506	Food Packaging	1990	1990	kt	37280.149048	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6506	Food Packaging	1991	1991	kt	44441.726222	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6506	Food Packaging	1992	1992	kt	36493.602070	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6506	Food Packaging	1993	1993	kt	35103.372669	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6506	Food Packaging	1994	1994	kt	33177.500669	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6506	Food Packaging	1995	1995	kt	49656.350036	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6506	Food Packaging	1996	1996	kt	49887.584571	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6506	Food Packaging	1997	1997	kt	51696.964450	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6506	Food Packaging	1998	1998	kt	41467.414985	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6506	Food Packaging	1999	1999	kt	39707.948572	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6506	Food Packaging	2000	2000	kt	42625.976275	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6506	Food Packaging	2001	2001	kt	41462.119449	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6506	Food Packaging	2002	2002	kt	31243.508119	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6506	Food Packaging	2003	2003	kt	31413.027165	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6506	Food Packaging	2004	2004	kt	31255.951324	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6506	Food Packaging	2005	2005	kt	30483.944324	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6506	Food Packaging	2006	2006	kt	29388.142885	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6506	Food Packaging	2007	2007	kt	30693.783496	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6506	Food Packaging	2008	2008	kt	30465.501348	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6506	Food Packaging	2009	2009	kt	25971.892210	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6506	Food Packaging	2010	2010	kt	27137.095427	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6506	Food Packaging	2011	2011	kt	25609.974183	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6506	Food Packaging	2012	2012	kt	24143.441016	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6506	Food Packaging	2013	2013	kt	23447.657116	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6506	Food Packaging	2014	2014	kt	25627.453122	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6506	Food Packaging	2015	2015	kt	24864.035145	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6506	Food Packaging	2016	2016	kt	24091.635039	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6506	Food Packaging	2017	2017	kt	20547.525965	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6506	Food Packaging	2018	2018	kt	19617.559164	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6506	Food Packaging	2019	2019	kt	18912.704597	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6506	Food Packaging	2020	2020	kt	18682.561942	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6506	Food Packaging	2021	2021	kt	20801.823061	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6506	Food Packaging	2022	2022	kt	21452.736317	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6506	Food Packaging	2023	2023	kt	21452.736317	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6506	Food Packaging	1990	1990	TJ	9635.340000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6506	Food Packaging	1991	1991	TJ	9033.545000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6506	Food Packaging	1992	1992	TJ	8943.465000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6506	Food Packaging	1993	1993	TJ	9452.360000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6506	Food Packaging	1994	1994	TJ	9592.115000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6506	Food Packaging	1995	1995	TJ	57552.690000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6506	Food Packaging	1996	1996	TJ	248943.617334	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6506	Food Packaging	1997	1997	TJ	247132.499324	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6506	Food Packaging	1998	1998	TJ	197824.751522	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6506	Food Packaging	1999	1999	TJ	202061.070221	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6506	Food Packaging	2000	2000	TJ	243241.644342	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6506	Food Packaging	2001	2001	TJ	219990.352493	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6506	Food Packaging	2002	2002	TJ	169542.785755	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6506	Food Packaging	2003	2003	TJ	163922.055017	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6506	Food Packaging	2004	2004	TJ	160806.629205	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6506	Food Packaging	2005	2005	TJ	149597.398802	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6506	Food Packaging	2006	2006	TJ	147482.003500	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6506	Food Packaging	2007	2007	TJ	148220.350208	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6506	Food Packaging	2008	2008	TJ	139485.985802	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6506	Food Packaging	2009	2009	TJ	122271.274705	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6506	Food Packaging	2010	2010	TJ	140849.477615	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6506	Food Packaging	2011	2011	TJ	139171.468902	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6506	Food Packaging	2012	2012	TJ	141372.845828	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6506	Food Packaging	2013	2013	TJ	144781.186864	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6506	Food Packaging	2014	2014	TJ	163596.923489	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6506	Food Packaging	2015	2015	TJ	148825.810091	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6506	Food Packaging	2016	2016	TJ	153409.333079	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6506	Food Packaging	2017	2017	TJ	152064.057001	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6506	Food Packaging	2018	2018	TJ	157334.118169	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6506	Food Packaging	2019	2019	TJ	162040.651362	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6506	Food Packaging	2020	2020	TJ	177373.844730	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6506	Food Packaging	2021	2021	TJ	193911.223896	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6506	Food Packaging	2022	2022	TJ	203270.431725	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6506	Food Packaging	2023	2023	TJ	203270.431725	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6506	Food Packaging	1990	1990	TJ	109417.868239	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6506	Food Packaging	1991	1991	TJ	109128.311500	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6506	Food Packaging	1992	1992	TJ	53539.396417	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6506	Food Packaging	1993	1993	TJ	55910.340260	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6506	Food Packaging	1994	1994	TJ	46906.102565	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6506	Food Packaging	1995	1995	TJ	42508.122944	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6506	Food Packaging	1996	1996	TJ	42807.559387	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6506	Food Packaging	1997	1997	TJ	45017.687904	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6506	Food Packaging	1998	1998	TJ	33057.859179	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6506	Food Packaging	1999	1999	TJ	31221.106617	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6506	Food Packaging	2000	2000	TJ	31548.274122	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6506	Food Packaging	2001	2001	TJ	24319.673973	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6506	Food Packaging	2002	2002	TJ	31992.735206	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6506	Food Packaging	2003	2003	TJ	33837.112611	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6506	Food Packaging	2004	2004	TJ	29677.118742	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6506	Food Packaging	2005	2005	TJ	32042.402002	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6506	Food Packaging	2006	2006	TJ	34124.869456	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6506	Food Packaging	2007	2007	TJ	33694.654733	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6506	Food Packaging	2008	2008	TJ	36445.352874	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6506	Food Packaging	2009	2009	TJ	31808.959188	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6506	Food Packaging	2010	2010	TJ	39472.754809	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6506	Food Packaging	2011	2011	TJ	30341.255187	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6506	Food Packaging	2012	2012	TJ	24024.395163	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6506	Food Packaging	2013	2013	TJ	24323.742523	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6506	Food Packaging	2014	2014	TJ	29775.523053	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6506	Food Packaging	2015	2015	TJ	25440.382959	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6506	Food Packaging	2016	2016	TJ	19534.372093	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6506	Food Packaging	2017	2017	TJ	15053.617982	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6506	Food Packaging	2018	2018	TJ	10142.337829	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6506	Food Packaging	2019	2019	TJ	8729.263942	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6506	Food Packaging	2020	2020	TJ	6867.547269	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6506	Food Packaging	2021	2021	TJ	7191.324151	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6506	Food Packaging	2022	2022	TJ	6271.491907	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6506	Food Packaging	2023	2023	TJ	6271.491907	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6506	Food Packaging	1990	1990	TJ	139378.773315	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6506	Food Packaging	1991	1991	TJ	185138.938828	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6506	Food Packaging	1992	1992	TJ	166321.012562	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6506	Food Packaging	1993	1993	TJ	158084.301995	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6506	Food Packaging	1994	1994	TJ	152791.380333	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6506	Food Packaging	1995	1995	TJ	158886.989886	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6506	Food Packaging	1996	1996	TJ	157422.810110	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6506	Food Packaging	1997	1997	TJ	155956.699126	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6506	Food Packaging	1998	1998	TJ	126904.774582	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6506	Food Packaging	1999	1999	TJ	123940.129113	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6506	Food Packaging	2000	2000	TJ	128615.287978	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6506	Food Packaging	2001	2001	TJ	127423.857855	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6506	Food Packaging	2002	2002	TJ	97035.827799	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6506	Food Packaging	2003	2003	TJ	96547.793069	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6506	Food Packaging	2004	2004	TJ	95200.637365	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6506	Food Packaging	2005	2005	TJ	95440.077715	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6506	Food Packaging	2006	2006	TJ	89527.231747	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6506	Food Packaging	2007	2007	TJ	99324.236939	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6506	Food Packaging	2008	2008	TJ	103754.075498	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6506	Food Packaging	2009	2009	TJ	90897.730629	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6506	Food Packaging	2010	2010	TJ	81483.482292	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6506	Food Packaging	2011	2011	TJ	87699.844390	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6506	Food Packaging	2012	2012	TJ	85364.942182	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6506	Food Packaging	2013	2013	TJ	81918.031717	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6506	Food Packaging	2014	2014	TJ	88366.264692	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6506	Food Packaging	2015	2015	TJ	98853.128706	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6506	Food Packaging	2016	2016	TJ	101348.458459	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6506	Food Packaging	2017	2017	TJ	80410.812922	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6506	Food Packaging	2018	2018	TJ	76550.344417	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6506	Food Packaging	2019	2019	TJ	75384.434802	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6506	Food Packaging	2020	2020	TJ	67780.184064	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6506	Food Packaging	2021	2021	TJ	77258.353518	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6506	Food Packaging	2022	2022	TJ	79898.449887	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6506	Food Packaging	2023	2023	TJ	79898.449887	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6506	Food Packaging	1992	1992	TJ	4115.716433	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6506	Food Packaging	1993	1993	TJ	4094.349475	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6506	Food Packaging	1994	1994	TJ	4069.294682	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6506	Food Packaging	1995	1995	TJ	5861.143479	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6506	Food Packaging	1996	1996	TJ	6079.243438	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6506	Food Packaging	1997	1997	TJ	5954.502317	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6506	Food Packaging	1998	1998	TJ	3963.759925	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6506	Food Packaging	1999	1999	TJ	3923.616553	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6506	Food Packaging	2000	2000	TJ	2678.414488	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6506	Food Packaging	2001	2001	TJ	2273.148284	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6506	Food Packaging	2002	2002	TJ	2488.148019	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6506	Food Packaging	2003	2003	TJ	2455.928721	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6506	Food Packaging	2004	2004	TJ	1551.244608	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6506	Food Packaging	2005	2005	TJ	1649.674920	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6506	Food Packaging	2006	2006	TJ	3568.158274	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6506	Food Packaging	2007	2007	TJ	3660.871737	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6506	Food Packaging	2008	2008	TJ	3677.929341	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6506	Food Packaging	2009	2009	TJ	3952.366327	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6506	Food Packaging	2010	2010	TJ	4177.247409	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6506	Food Packaging	2011	2011	TJ	3671.455426	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6506	Food Packaging	2012	2012	TJ	3561.829279	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6506	Food Packaging	2013	2013	TJ	3293.697968	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6506	Food Packaging	2014	2014	TJ	3727.216930	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6506	Food Packaging	2015	2015	TJ	3629.445835	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6506	Food Packaging	2016	2016	TJ	4416.738653	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6506	Food Packaging	2017	2017	TJ	3901.434868	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6506	Food Packaging	2018	2018	TJ	3390.280663	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6506	Food Packaging	2019	2019	TJ	3369.692613	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6506	Food Packaging	2020	2020	TJ	3332.947499	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6506	Food Packaging	2021	2021	TJ	3136.196997	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6506	Food Packaging	2022	2022	TJ	3053.329646	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6506	Food Packaging	2023	2023	TJ	3053.329646	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6508	Food Retail	1990	1990	kt	45027.302477	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6508	Food Retail	1991	1991	kt	45300.912077	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6508	Food Retail	1992	1992	kt	45877.533178	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6508	Food Retail	1993	1993	kt	47263.064159	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6508	Food Retail	1994	1994	kt	48257.012333	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6508	Food Retail	1995	1995	kt	49805.782792	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6508	Food Retail	1996	1996	kt	51860.154838	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6508	Food Retail	1997	1997	kt	56851.444618	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6508	Food Retail	1998	1998	kt	56976.357935	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6508	Food Retail	1999	1999	kt	57323.176177	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6508	Food Retail	2000	2000	kt	59119.752545	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6508	Food Retail	2001	2001	kt	62686.069825	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6508	Food Retail	2002	2002	kt	58387.549827	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6508	Food Retail	2003	2003	kt	59066.999693	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6508	Food Retail	2004	2004	kt	60027.185673	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6508	Food Retail	2005	2005	kt	60525.552392	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6508	Food Retail	2006	2006	kt	58617.919448	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6508	Food Retail	2007	2007	kt	61200.044624	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6508	Food Retail	2008	2008	kt	60212.255084	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6508	Food Retail	2009	2009	kt	57167.540426	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6508	Food Retail	2010	2010	kt	57885.335837	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6508	Food Retail	2011	2011	kt	55877.759758	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6508	Food Retail	2012	2012	kt	52186.855022	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6508	Food Retail	2013	2013	kt	54131.594503	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6508	Food Retail	2014	2014	kt	54859.133367	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6508	Food Retail	2015	2015	kt	52029.331785	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6508	Food Retail	2016	2016	kt	50358.646116	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6508	Food Retail	2017	2017	kt	48986.171304	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6508	Food Retail	2018	2018	kt	49840.348623	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6508	Food Retail	2019	2019	kt	47270.189003	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6508	Food Retail	2020	2020	kt	43905.690603	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6508	Food Retail	2021	2021	kt	45520.512765	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6508	Food Retail	2022	2022	kt	46891.584751	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6508	Food Retail	2023	2023	kt	46864.999677	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6508	Food Retail	1990	1990	kt	0.995105	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6508	Food Retail	1991	1991	kt	0.996830	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6508	Food Retail	1992	1992	kt	0.933390	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6508	Food Retail	1993	1993	kt	1.034311	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6508	Food Retail	1994	1994	kt	1.049774	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6508	Food Retail	1995	1995	kt	1.072241	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6508	Food Retail	1996	1996	kt	1.123405	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6508	Food Retail	1997	1997	kt	1.112402	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6508	Food Retail	1998	1998	kt	1.118773	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6508	Food Retail	1999	1999	kt	1.146400	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6508	Food Retail	2000	2000	kt	1.210394	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6508	Food Retail	2001	2001	kt	1.220090	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6508	Food Retail	2002	2002	kt	1.291400	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6508	Food Retail	2003	2003	kt	1.356264	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6508	Food Retail	2004	2004	kt	1.400881	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6508	Food Retail	2005	2005	kt	1.390794	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6508	Food Retail	2006	2006	kt	1.084474	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6508	Food Retail	2007	2007	kt	1.401141	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6508	Food Retail	2008	2008	kt	1.132860	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6508	Food Retail	2009	2009	kt	1.124338	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6508	Food Retail	2010	2010	kt	1.080998	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6508	Food Retail	2011	2011	kt	1.047564	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6508	Food Retail	2012	2012	kt	0.972493	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6508	Food Retail	2013	2013	kt	1.007923	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6508	Food Retail	2014	2014	kt	1.058973	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6508	Food Retail	2015	2015	kt	1.051460	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6508	Food Retail	2016	2016	kt	1.043810	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6508	Food Retail	2017	2017	kt	1.037166	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6508	Food Retail	2018	2018	kt	1.077659	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6508	Food Retail	2019	2019	kt	1.054626	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6508	Food Retail	2020	2020	kt	0.996172	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6508	Food Retail	2021	2021	kt	1.009102	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6508	Food Retail	2022	2022	kt	1.007092	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6508	Food Retail	2023	2023	kt	1.002924	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6508	Food Retail	1990	1990	kt	0.567660	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6508	Food Retail	1991	1991	kt	0.573486	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6508	Food Retail	1992	1992	kt	0.560877	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6508	Food Retail	1993	1993	kt	0.591714	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6508	Food Retail	1994	1994	kt	0.609115	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6508	Food Retail	1995	1995	kt	0.631305	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6508	Food Retail	1996	1996	kt	0.652237	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6508	Food Retail	1997	1997	kt	0.719508	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6508	Food Retail	1998	1998	kt	0.716915	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6508	Food Retail	1999	1999	kt	0.713998	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6508	Food Retail	2000	2000	kt	0.749715	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6508	Food Retail	2001	2001	kt	0.797936	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6508	Food Retail	2002	2002	kt	0.755532	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6508	Food Retail	2003	2003	kt	0.762048	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6508	Food Retail	2004	2004	kt	0.755127	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6508	Food Retail	2005	2005	kt	0.773798	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6508	Food Retail	2006	2006	kt	0.753350	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6508	Food Retail	2007	2007	kt	0.804136	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6508	Food Retail	2008	2008	kt	0.775363	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6508	Food Retail	2009	2009	kt	0.732077	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6508	Food Retail	2010	2010	kt	0.736105	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6508	Food Retail	2011	2011	kt	0.699059	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6508	Food Retail	2012	2012	kt	0.626020	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6508	Food Retail	2013	2013	kt	0.634681	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6508	Food Retail	2014	2014	kt	0.645159	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6508	Food Retail	2015	2015	kt	0.586744	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6508	Food Retail	2016	2016	kt	0.556159	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6508	Food Retail	2017	2017	kt	0.551502	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6508	Food Retail	2018	2018	kt	0.499982	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6508	Food Retail	2019	2019	kt	0.463462	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6508	Food Retail	2020	2020	kt	0.434453	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6508	Food Retail	2021	2021	kt	0.447521	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6508	Food Retail	2022	2022	kt	0.453405	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6508	Food Retail	2023	2023	kt	0.452850	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6508	Food Retail	1990	1990	kt	136.377524	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6508	Food Retail	1991	1991	kt	138.669125	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6508	Food Retail	1992	1992	kt	141.304507	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6508	Food Retail	1993	1993	kt	296.631785	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6508	Food Retail	1994	1994	kt	552.213020	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6508	Food Retail	1995	1995	kt	1077.930156	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6508	Food Retail	1996	1996	kt	1669.207770	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6508	Food Retail	1997	1997	kt	2690.510679	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6508	Food Retail	1998	1998	kt	3717.502092	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6508	Food Retail	1999	1999	kt	5084.569384	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6508	Food Retail	2000	2000	kt	6116.148902	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6508	Food Retail	2001	2001	kt	7383.177870	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6508	Food Retail	2002	2002	kt	8807.283267	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6508	Food Retail	2003	2003	kt	10290.779938	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6508	Food Retail	2004	2004	kt	11601.507578	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6508	Food Retail	2005	2005	kt	14137.826172	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6508	Food Retail	2006	2006	kt	16928.633070	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6508	Food Retail	2007	2007	kt	20459.250771	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6508	Food Retail	2008	2008	kt	24510.223737	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6508	Food Retail	2009	2009	kt	28574.640171	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6508	Food Retail	2010	2010	kt	31793.646418	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6508	Food Retail	2011	2011	kt	34673.182788	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6508	Food Retail	2012	2012	kt	36782.338670	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6508	Food Retail	2013	2013	kt	38504.184873	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6508	Food Retail	2014	2014	kt	39714.327770	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6508	Food Retail	2015	2015	kt	40265.896146	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6508	Food Retail	2016	2016	kt	40381.889677	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6508	Food Retail	2017	2017	kt	39234.633417	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6508	Food Retail	2018	2018	kt	38324.847280	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6508	Food Retail	2019	2019	kt	38965.856615	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6508	Food Retail	2020	2020	kt	38493.845594	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6508	Food Retail	2021	2021	kt	38095.626785	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6508	Food Retail	2022	2022	kt	38095.626785	I	Value imputed by a receiving agency
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6508	Food Retail	2023	2023	kt	38095.626785	I	Value imputed by a receiving agency
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6508	Food Retail	1990	1990	kt	45341.972896	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6508	Food Retail	1991	1991	kt	45619.466349	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6508	Food Retail	1992	1992	kt	46193.605046	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6508	Food Retail	1993	1993	kt	47745.460823	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6508	Food Retail	1994	1994	kt	49000.034416	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6508	Food Retail	1995	1995	kt	51081.031463	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6508	Food Retail	1996	1996	kt	53733.660794	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6508	Food Retail	1997	1997	kt	59763.772302	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6508	Food Retail	1998	1998	kt	60915.168169	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6508	Food Retail	1999	1999	kt	62629.054326	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6508	Food Retail	2000	2000	kt	65468.466985	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6508	Food Retail	2001	2001	kt	70314.863184	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6508	Food Retail	2002	2002	kt	67431.208334	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6508	Food Retail	2003	2003	kt	69597.697821	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6508	Food Retail	2004	2004	kt	71868.026528	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6508	Food Retail	2005	2005	kt	74907.377368	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6508	Food Retail	2006	2006	kt	75776.555646	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6508	Food Retail	2007	2007	kt	81911.623347	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6508	Food Retail	2008	2008	kt	84959.670160	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6508	Food Retail	2009	2009	kt	85967.662379	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6508	Food Retail	2010	2010	kt	89904.318053	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6508	Food Retail	2011	2011	kt	90765.524981	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6508	Food Retail	2012	2012	kt	89162.318684	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6508	Food Retail	2013	2013	kt	92832.191669	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6508	Food Retail	2014	2014	kt	94774.079517	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6508	Food Retail	2015	2015	kt	92480.156090	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6508	Food Retail	2016	2016	kt	90917.144578	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6508	Food Retail	2017	2017	kt	88395.993270	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6508	Food Retail	2018	2018	kt	88327.865662	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6508	Food Retail	2019	2019	kt	86388.392695	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6508	Food Retail	2020	2020	kt	82542.559159	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6508	Food Retail	2021	2021	kt	83762.987429	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6508	Food Retail	2022	2022	kt	85135.562474	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6508	Food Retail	2023	2023	kt	85108.713443	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6508	Food Retail	1990	1990	TJ	513045.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6508	Food Retail	1991	1991	TJ	534271.140000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6508	Food Retail	1992	1992	TJ	548793.900000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6508	Food Retail	1993	1993	TJ	558680.400000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6508	Food Retail	1994	1994	TJ	565209.900000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6508	Food Retail	1995	1995	TJ	591774.480000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6508	Food Retail	1996	1996	TJ	616002.120000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6508	Food Retail	1997	1997	TJ	627306.480000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6508	Food Retail	1998	1998	TJ	587316.780000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6508	Food Retail	1999	1999	TJ	594956.520000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6508	Food Retail	2000	2000	TJ	612907.380000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6508	Food Retail	2001	2001	TJ	584834.760000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6508	Food Retail	2002	2002	TJ	608115.960000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6508	Food Retail	2003	2003	TJ	616264.380000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6508	Food Retail	2004	2004	TJ	601326.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6508	Food Retail	2005	2005	TJ	576723.780000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6508	Food Retail	2006	2006	TJ	546153.660000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6508	Food Retail	2007	2007	TJ	582722.280000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6508	Food Retail	2008	2008	TJ	608385.060000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6508	Food Retail	2009	2009	TJ	601056.354240	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6508	Food Retail	2010	2010	TJ	596879.919000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6508	Food Retail	2011	2011	TJ	603279.900000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6508	Food Retail	2012	2012	TJ	551257.020000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6508	Food Retail	2013	2013	TJ	628473.420000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6508	Food Retail	2014	2014	TJ	664994.880000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6508	Food Retail	2015	2015	TJ	615530.160000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6508	Food Retail	2016	2016	TJ	611610.120000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6508	Food Retail	2017	2017	TJ	622548.360000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6508	Food Retail	2018	2018	TJ	691622.100000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6508	Food Retail	2019	2019	TJ	692457.373440	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6508	Food Retail	2020	2020	TJ	624359.067120	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6508	Food Retail	2021	2021	TJ	649568.219580	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6508	Food Retail	2022	2022	TJ	690428.220120	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6508	Food Retail	2023	2023	TJ	690428.220120	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6508	Food Retail	1990	1990	TJ	35930.554497	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6508	Food Retail	1991	1991	TJ	34974.217612	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6508	Food Retail	1992	1992	TJ	15268.278439	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6508	Food Retail	1993	1993	TJ	15113.869916	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6508	Food Retail	1994	1994	TJ	14578.780896	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6508	Food Retail	1995	1995	TJ	14200.118857	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6508	Food Retail	1996	1996	TJ	21040.931924	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6508	Food Retail	1997	1997	TJ	13592.704291	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6508	Food Retail	1998	1998	TJ	12227.377946	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6508	Food Retail	1999	1999	TJ	12115.225659	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6508	Food Retail	2000	2000	TJ	12089.947369	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6508	Food Retail	2001	2001	TJ	14862.174688	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6508	Food Retail	2002	2002	TJ	30069.599865	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6508	Food Retail	2003	2003	TJ	27442.541943	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6508	Food Retail	2004	2004	TJ	33296.278137	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6508	Food Retail	2005	2005	TJ	27358.272586	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6508	Food Retail	2006	2006	TJ	19952.947833	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6508	Food Retail	2007	2007	TJ	23261.284530	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6508	Food Retail	2008	2008	TJ	23581.632526	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6508	Food Retail	2009	2009	TJ	21484.247157	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6508	Food Retail	2010	2010	TJ	20398.543380	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6508	Food Retail	2011	2011	TJ	17316.695880	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6508	Food Retail	2012	2012	TJ	11471.351220	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6508	Food Retail	2013	2013	TJ	10177.773840	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6508	Food Retail	2014	2014	TJ	10878.048720	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6508	Food Retail	2015	2015	TJ	8195.348880	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6508	Food Retail	2016	2016	TJ	6430.561920	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6508	Food Retail	2017	2017	TJ	5505.348780	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6508	Food Retail	2018	2018	TJ	4874.622660	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6508	Food Retail	2019	2019	TJ	4267.452240	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6508	Food Retail	2020	2020	TJ	3569.160240	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6508	Food Retail	2021	2021	TJ	3631.294080	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6508	Food Retail	2022	2022	TJ	3554.957826	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6508	Food Retail	2023	2023	TJ	3554.957826	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6508	Food Retail	1990	1990	TJ	543599.424000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6508	Food Retail	1991	1991	TJ	554638.104000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6508	Food Retail	1992	1992	TJ	551258.784000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6508	Food Retail	1993	1993	TJ	573907.032000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6508	Food Retail	1994	1994	TJ	592360.776000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6508	Food Retail	1995	1995	TJ	618347.520000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6508	Food Retail	1996	1996	TJ	635704.848000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6508	Food Retail	1997	1997	TJ	665617.176000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6508	Food Retail	1998	1998	TJ	691977.816000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6508	Food Retail	1999	1999	TJ	715800.240000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6508	Food Retail	2000	2000	TJ	751879.584000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6508	Food Retail	2001	2001	TJ	776510.064000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6508	Food Retail	2002	2002	TJ	780530.256000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6508	Food Retail	2003	2003	TJ	776775.744000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6508	Food Retail	2004	2004	TJ	797319.288000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6508	Food Retail	2005	2005	TJ	826251.192000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6508	Food Retail	2006	2006	TJ	842234.760000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6508	Food Retail	2007	2007	TJ	865932.768000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6508	Food Retail	2008	2008	TJ	865716.336000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6508	Food Retail	2009	2009	TJ	847043.568000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6508	Food Retail	2010	2010	TJ	861970.896000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6508	Food Retail	2011	2011	TJ	860582.880000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6508	Food Retail	2012	2012	TJ	857851.560000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6508	Food Retail	2013	2013	TJ	867279.312000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6508	Food Retail	2014	2014	TJ	874753.992000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6508	Food Retail	2015	2015	TJ	880943.040000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6508	Food Retail	2016	2016	TJ	881373.960000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6508	Food Retail	2017	2017	TJ	875160.410472	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6508	Food Retail	2018	2018	TJ	889293.516624	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6508	Food Retail	2019	2019	TJ	883885.258080	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6508	Food Retail	2020	2020	TJ	823341.742632	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6508	Food Retail	2021	2021	TJ	854508.451536	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6508	Food Retail	2022	2022	TJ	872544.779208	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6508	Food Retail	2023	2023	TJ	872544.779208	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6508	Food Retail	1990	1990	TJ	16212.600000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6508	Food Retail	1991	1991	TJ	12367.440000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6508	Food Retail	1992	1992	TJ	11456.640000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6508	Food Retail	1993	1993	TJ	11897.820000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6508	Food Retail	1994	1994	TJ	15845.220000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6508	Food Retail	1995	1995	TJ	16014.780000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6508	Food Retail	1996	1996	TJ	16930.260000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6508	Food Retail	1997	1997	TJ	16658.100000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6508	Food Retail	1998	1998	TJ	13964.760000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6508	Food Retail	1999	1999	TJ	13816.080000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6508	Food Retail	2000	2000	TJ	8353.620000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6508	Food Retail	2001	2001	TJ	7667.280000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6508	Food Retail	2002	2002	TJ	7657.920000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6508	Food Retail	2003	2003	TJ	7570.260000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6508	Food Retail	2004	2004	TJ	4873.140000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6508	Food Retail	2005	2005	TJ	5155.380000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6508	Food Retail	2006	2006	TJ	11181.960000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6508	Food Retail	2007	2007	TJ	11387.160000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6508	Food Retail	2008	2008	TJ	11014.920000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6508	Food Retail	2009	2009	TJ	10743.660000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6508	Food Retail	2010	2010	TJ	10496.340000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6508	Food Retail	2011	2011	TJ	10503.360000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6508	Food Retail	2012	2012	TJ	10336.500000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6508	Food Retail	2013	2013	TJ	9280.260000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6508	Food Retail	2014	2014	TJ	8846.460000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6508	Food Retail	2015	2015	TJ	8631.540000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6508	Food Retail	2016	2016	TJ	10485.360000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6508	Food Retail	2017	2017	TJ	9269.746740	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6508	Food Retail	2018	2018	TJ	9833.076540	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6508	Food Retail	2019	2019	TJ	9542.203560	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6508	Food Retail	2020	2020	TJ	9438.149880	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6508	Food Retail	2021	2021	TJ	8880.997140	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6508	Food Retail	2022	2022	TJ	8646.335640	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723119	Energy Use (Heat)	6508	Food Retail	2023	2023	TJ	8646.335640	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6505	Food Household Consumption	1990	1990	kt	100924.873173	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6505	Food Household Consumption	1991	1991	kt	103970.235121	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6505	Food Household Consumption	1992	1992	kt	105931.149006	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6505	Food Household Consumption	1993	1993	kt	111538.933191	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6505	Food Household Consumption	1994	1994	kt	111734.145604	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6505	Food Household Consumption	1995	1995	kt	114191.961558	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6505	Food Household Consumption	1996	1996	kt	120590.179521	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6505	Food Household Consumption	1997	1997	kt	127494.892742	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6505	Food Household Consumption	1998	1998	kt	127861.870012	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6505	Food Household Consumption	1999	1999	kt	128529.037863	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6505	Food Household Consumption	2000	2000	kt	131516.882114	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6505	Food Household Consumption	2001	2001	kt	135903.239477	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6505	Food Household Consumption	2002	2002	kt	125984.293890	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6505	Food Household Consumption	2003	2003	kt	124657.207441	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6505	Food Household Consumption	2004	2004	kt	121071.419471	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6505	Food Household Consumption	2005	2005	kt	123772.031320	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6505	Food Household Consumption	2006	2006	kt	116083.502537	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6505	Food Household Consumption	2007	2007	kt	118024.744822	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6505	Food Household Consumption	2008	2008	kt	114430.932010	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6505	Food Household Consumption	2009	2009	kt	107145.777921	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6505	Food Household Consumption	2010	2010	kt	107531.951449	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6505	Food Household Consumption	2011	2011	kt	102636.928796	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6505	Food Household Consumption	2012	2012	kt	93206.222997	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6505	Food Household Consumption	2013	2013	kt	99116.865358	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6505	Food Household Consumption	2014	2014	kt	100776.421322	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6505	Food Household Consumption	2015	2015	kt	93407.645717	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6505	Food Household Consumption	2016	2016	kt	88939.981859	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6505	Food Household Consumption	2017	2017	kt	85956.403320	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6505	Food Household Consumption	2018	2018	kt	91808.043289	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6505	Food Household Consumption	2019	2019	kt	86985.911706	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6505	Food Household Consumption	2020	2020	kt	86442.549348	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6505	Food Household Consumption	2021	2021	kt	87101.976661	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6505	Food Household Consumption	2022	2022	kt	89354.240455	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6505	Food Household Consumption	2023	2023	kt	89354.240455	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6505	Food Household Consumption	1990	1990	kt	5.067299	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6505	Food Household Consumption	1991	1991	kt	5.147331	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6505	Food Household Consumption	1992	1992	kt	5.204039	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6505	Food Household Consumption	1993	1993	kt	5.441564	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6505	Food Household Consumption	1994	1994	kt	5.355565	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6505	Food Household Consumption	1995	1995	kt	5.388517	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6505	Food Household Consumption	1996	1996	kt	5.646943	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6505	Food Household Consumption	1997	1997	kt	6.391341	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6505	Food Household Consumption	1998	1998	kt	5.524327	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6505	Food Household Consumption	1999	1999	kt	5.707516	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6505	Food Household Consumption	2000	2000	kt	5.558014	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6505	Food Household Consumption	2001	2001	kt	5.513735	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6505	Food Household Consumption	2002	2002	kt	4.549800	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6505	Food Household Consumption	2003	2003	kt	4.613671	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6505	Food Household Consumption	2004	2004	kt	4.441848	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6505	Food Household Consumption	2005	2005	kt	4.482145	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6505	Food Household Consumption	2006	2006	kt	3.631840	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6505	Food Household Consumption	2007	2007	kt	4.358868	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6505	Food Household Consumption	2008	2008	kt	3.868016	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6505	Food Household Consumption	2009	2009	kt	3.763499	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6505	Food Household Consumption	2010	2010	kt	3.762470	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6505	Food Household Consumption	2011	2011	kt	3.672260	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6505	Food Household Consumption	2012	2012	kt	3.305335	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6505	Food Household Consumption	2013	2013	kt	3.746941	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6505	Food Household Consumption	2014	2014	kt	3.850490	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6505	Food Household Consumption	2015	2015	kt	3.621324	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6505	Food Household Consumption	2016	2016	kt	3.478744	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6505	Food Household Consumption	2017	2017	kt	3.476178	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6505	Food Household Consumption	2018	2018	kt	3.877483	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6505	Food Household Consumption	2019	2019	kt	3.870593	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6505	Food Household Consumption	2020	2020	kt	3.704030	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6505	Food Household Consumption	2021	2021	kt	3.736851	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6505	Food Household Consumption	2022	2022	kt	3.887728	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6505	Food Household Consumption	2023	2023	kt	3.887728	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6505	Food Household Consumption	1990	1990	kt	1.248620	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6505	Food Household Consumption	1991	1991	kt	1.290803	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6505	Food Household Consumption	1992	1992	kt	1.267182	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6505	Food Household Consumption	1993	1993	kt	1.345977	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6505	Food Household Consumption	1994	1994	kt	1.362333	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6505	Food Household Consumption	1995	1995	kt	1.406211	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6505	Food Household Consumption	1996	1996	kt	1.462136	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6505	Food Household Consumption	1997	1997	kt	1.561986	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6505	Food Household Consumption	1998	1998	kt	1.569838	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6505	Food Household Consumption	1999	1999	kt	1.539126	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6505	Food Household Consumption	2000	2000	kt	1.601655	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6505	Food Household Consumption	2001	2001	kt	1.662127	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6505	Food Household Consumption	2002	2002	kt	1.560848	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6505	Food Household Consumption	2003	2003	kt	1.513222	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6505	Food Household Consumption	2004	2004	kt	1.427075	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6505	Food Household Consumption	2005	2005	kt	1.479277	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6505	Food Household Consumption	2006	2006	kt	1.401278	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6505	Food Household Consumption	2007	2007	kt	1.436835	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6505	Food Household Consumption	2008	2008	kt	1.352097	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6505	Food Household Consumption	2009	2009	kt	1.259885	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6505	Food Household Consumption	2010	2010	kt	1.254810	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6505	Food Household Consumption	2011	2011	kt	1.180621	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6505	Food Household Consumption	2012	2012	kt	1.032028	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6505	Food Household Consumption	2013	2013	kt	1.052411	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6505	Food Household Consumption	2014	2014	kt	1.072713	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6505	Food Household Consumption	2015	2015	kt	0.951553	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6505	Food Household Consumption	2016	2016	kt	0.900667	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6505	Food Household Consumption	2017	2017	kt	0.879295	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6505	Food Household Consumption	2018	2018	kt	0.828920	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6505	Food Household Consumption	2019	2019	kt	0.761612	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6505	Food Household Consumption	2020	2020	kt	0.779361	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6505	Food Household Consumption	2021	2021	kt	0.784537	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6505	Food Household Consumption	2022	2022	kt	0.796264	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6505	Food Household Consumption	2023	2023	kt	0.796264	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6505	Food Household Consumption	1990	1990	kt	351.757545	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6505	Food Household Consumption	1991	1991	kt	356.489489	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6505	Food Household Consumption	1992	1992	kt	361.468034	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6505	Food Household Consumption	1993	1993	kt	366.266207	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6505	Food Household Consumption	1994	1994	kt	12.212906	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6505	Food Household Consumption	1995	1995	kt	24.507468	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6505	Food Household Consumption	1996	1996	kt	38.820836	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6505	Food Household Consumption	1997	1997	kt	52.663419	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6505	Food Household Consumption	1998	1998	kt	68.647028	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6505	Food Household Consumption	1999	1999	kt	85.553889	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6505	Food Household Consumption	2000	2000	kt	102.346475	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6505	Food Household Consumption	2001	2001	kt	119.745317	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6505	Food Household Consumption	2002	2002	kt	138.438617	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6505	Food Household Consumption	2003	2003	kt	157.327044	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6505	Food Household Consumption	2004	2004	kt	177.860794	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6505	Food Household Consumption	2005	2005	kt	193.620983	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6505	Food Household Consumption	2006	2006	kt	209.214375	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6505	Food Household Consumption	2007	2007	kt	223.528685	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6505	Food Household Consumption	2008	2008	kt	583.535085	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6505	Food Household Consumption	2009	2009	kt	942.210988	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6505	Food Household Consumption	2010	2010	kt	968.069284	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6505	Food Household Consumption	2011	2011	kt	962.019496	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6505	Food Household Consumption	2012	2012	kt	1036.030375	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6505	Food Household Consumption	2013	2013	kt	1085.809666	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6505	Food Household Consumption	2014	2014	kt	1089.562758	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6505	Food Household Consumption	2015	2015	kt	1113.432047	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6505	Food Household Consumption	2016	2016	kt	1169.375814	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6505	Food Household Consumption	2017	2017	kt	1184.098213	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6505	Food Household Consumption	2018	2018	kt	1260.162750	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6505	Food Household Consumption	2019	2019	kt	1247.089315	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6505	Food Household Consumption	2020	2020	kt	1272.986640	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6505	Food Household Consumption	2021	2021	kt	1300.435114	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6505	Food Household Consumption	2022	2022	kt	1300.435114	I	Value imputed by a receiving agency
GPP	Emissions from pre and post agricultural production	840	United States of America	717815	Emissions (CO2eq) from F-gases (AR5)	6505	Food Household Consumption	2023	2023	kt	1300.435114	I	Value imputed by a receiving agency
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6505	Food Household Consumption	1990	1990	kt	101749.399454	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6505	Food Household Consumption	1991	1991	kt	104812.912719	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6505	Food Household Consumption	1992	1992	kt	106774.133401	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6505	Food Household Consumption	1993	1993	kt	112414.247036	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6505	Food Household Consumption	1994	1994	kt	112257.332701	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6505	Food Household Consumption	1995	1995	kt	114739.993530	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6505	Food Household Consumption	1996	1996	kt	121174.580772	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6505	Food Household Consumption	1997	1997	kt	128140.439980	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6505	Food Household Consumption	1998	1998	kt	128501.205400	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6505	Food Household Consumption	1999	1999	kt	129182.270595	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6505	Food Household Consumption	2000	2000	kt	132199.291510	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6505	Food Household Consumption	2001	2001	kt	136617.832911	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6505	Food Household Consumption	2002	2002	kt	126663.751594	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6505	Food Household Consumption	2003	2003	kt	125344.721093	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6505	Food Household Consumption	2004	2004	kt	121751.826903	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6505	Food Household Consumption	2005	2005	kt	124483.160744	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6505	Food Household Consumption	2006	2006	kt	116765.747065	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6505	Food Household Consumption	2007	2007	kt	118751.083132	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6505	Food Household Consumption	2008	2008	kt	115481.077337	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6505	Food Household Consumption	2009	2009	kt	108527.236485	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6505	Food Household Consumption	2010	2010	kt	108937.894584	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6505	Food Household Consumption	2011	2011	kt	104014.636023	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6505	Food Household Consumption	2012	2012	kt	94608.290074	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6505	Food Household Consumption	2013	2013	kt	100586.478196	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6505	Food Household Consumption	2014	2014	kt	102258.066758	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6505	Food Household Consumption	2015	2015	kt	94874.636443	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6505	Food Household Consumption	2016	2016	kt	90445.439331	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6505	Food Household Consumption	2017	2017	kt	87470.847687	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6505	Food Household Consumption	2018	2018	kt	93396.439481	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6505	Food Household Consumption	2019	2019	kt	88543.204758	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6505	Food Household Consumption	2020	2020	kt	88025.779562	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6505	Food Household Consumption	2021	2021	kt	88714.945918	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6505	Food Household Consumption	2022	2022	kt	90974.541940	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6505	Food Household Consumption	2023	2023	kt	90974.541940	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6505	Food Household Consumption	1990	1990	TJ	477228.400000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6505	Food Household Consumption	1991	1991	TJ	495568.300000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6505	Food Household Consumption	1992	1992	TJ	510189.100000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6505	Food Household Consumption	1993	1993	TJ	537597.300000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6505	Food Household Consumption	1994	1994	TJ	525802.500000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6505	Food Household Consumption	1995	1995	TJ	526086.200000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6505	Food Household Consumption	1996	1996	TJ	567953.200000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6505	Food Household Consumption	1997	1997	TJ	539509.600000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6505	Food Household Consumption	1998	1998	TJ	491719.300000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6505	Food Household Consumption	1999	1999	TJ	512068.000000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6505	Food Household Consumption	2000	2000	TJ	540852.700000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6505	Food Household Consumption	2001	2001	TJ	519030.200000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6505	Food Household Consumption	2002	2002	TJ	530777.700000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6505	Food Household Consumption	2003	2003	TJ	553607.800000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6505	Food Household Consumption	2004	2004	TJ	527576.900000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6505	Food Household Consumption	2005	2005	TJ	524041.900000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6505	Food Household Consumption	2006	2006	TJ	473822.500000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6505	Food Household Consumption	2007	2007	TJ	513203.700000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6505	Food Household Consumption	2008	2008	TJ	530121.100000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6505	Food Household Consumption	2009	2009	TJ	516781.600000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6505	Food Household Consumption	2010	2010	TJ	516197.900000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6505	Food Household Consumption	2011	2011	TJ	508292.300000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6505	Food Household Consumption	2012	2012	TJ	448761.100000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6505	Food Household Consumption	2013	2013	TJ	529639.800000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6505	Food Household Consumption	2014	2014	TJ	552328.600000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6505	Food Household Consumption	2015	2015	TJ	504361.800000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6505	Food Household Consumption	2016	2016	TJ	475406.700000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6505	Food Household Consumption	2017	2017	TJ	482299.300000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6505	Food Household Consumption	2018	2018	TJ	546130.600000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6505	Food Household Consumption	2019	2019	TJ	549305.730900	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6505	Food Household Consumption	2020	2020	TJ	511434.456100	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6505	Food Household Consumption	2021	2021	TJ	516018.569000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6505	Food Household Consumption	2022	2022	TJ	542624.734900	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723116	Energy Use (Natural Gas, including LNG)	6505	Food Household Consumption	2023	2023	TJ	542624.734900	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6505	Food Household Consumption	1990	1990	TJ	6340.246112	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6505	Food Household Consumption	1991	1991	TJ	6023.433913	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6505	Food Household Consumption	1992	1992	TJ	6080.107423	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6505	Food Household Consumption	1993	1993	TJ	6155.530195	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6505	Food Household Consumption	1994	1994	TJ	5894.426911	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6505	Food Household Consumption	1995	1995	TJ	5801.056052	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6505	Food Household Consumption	1996	1996	TJ	5707.519664	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6505	Food Household Consumption	1997	1997	TJ	10151.437069	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6505	Food Household Consumption	1998	1998	TJ	6681.393982	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6505	Food Household Consumption	1999	1999	TJ	6715.173454	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6505	Food Household Consumption	2000	2000	TJ	4870.050821	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723117	Energy Use (Coal)	6505	Food Household Consumption	2001	2001	TJ	5257.872781	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6505	Food Household Consumption	1990	1990	TJ	437495.760627	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6505	Food Household Consumption	1991	1991	TJ	452362.277716	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6505	Food Household Consumption	1992	1992	TJ	443140.008859	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6505	Food Household Consumption	1993	1993	TJ	470999.991615	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6505	Food Household Consumption	1994	1994	TJ	477487.018293	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6505	Food Household Consumption	1995	1995	TJ	493594.029499	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6505	Food Household Consumption	1996	1996	TJ	512528.136267	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6505	Food Household Consumption	1997	1997	TJ	509344.517014	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6505	Food Household Consumption	1998	1998	TJ	533949.859863	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6505	Food Household Consumption	1999	1999	TJ	542087.880046	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6505	Food Household Consumption	2000	2000	TJ	564588.644135	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6505	Food Household Consumption	2001	2001	TJ	565793.988890	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6505	Food Household Consumption	2002	2002	TJ	573931.918656	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6505	Food Household Consumption	2003	2003	TJ	554836.695644	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6505	Food Household Consumption	2004	2004	TJ	544840.999565	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6505	Food Household Consumption	2005	2005	TJ	565765.952159	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6505	Food Household Consumption	2006	2006	TJ	560319.866709	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6505	Food Household Consumption	2007	2007	TJ	549490.311677	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6505	Food Household Consumption	2008	2008	TJ	537587.251135	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6505	Food Household Consumption	2009	2009	TJ	522686.540487	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6505	Food Household Consumption	2010	2010	TJ	520456.320000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6505	Food Household Consumption	2011	2011	TJ	512207.640000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6505	Food Household Consumption	2012	2012	TJ	494853.840000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6505	Food Household Consumption	2013	2013	TJ	500771.520000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6505	Food Household Consumption	2014	2014	TJ	510111.720000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6505	Food Household Consumption	2015	2015	TJ	504581.760000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6505	Food Household Consumption	2016	2016	TJ	507547.800000	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6505	Food Household Consumption	2017	2017	TJ	494527.045320	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6505	Food Household Consumption	2018	2018	TJ	526235.377320	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6505	Food Household Consumption	2019	2019	TJ	517157.571240	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6505	Food Household Consumption	2020	2020	TJ	533091.552120	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6505	Food Household Consumption	2021	2021	TJ	536507.611920	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6505	Food Household Consumption	2022	2022	TJ	543090.738600	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723118	Energy Use (Electricity)	6505	Food Household Consumption	2023	2023	TJ	543090.738600	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6987	Solid Food Waste	1990	1990	kt	1358.351455	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6987	Solid Food Waste	1991	1991	kt	1374.703450	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6987	Solid Food Waste	1992	1992	kt	1387.625319	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6987	Solid Food Waste	1993	1993	kt	1397.880093	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6987	Solid Food Waste	1994	1994	kt	1406.282970	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6987	Solid Food Waste	1995	1995	kt	1413.119671	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6987	Solid Food Waste	1996	1996	kt	1418.903862	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6987	Solid Food Waste	1997	1997	kt	1423.967339	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6987	Solid Food Waste	1998	1998	kt	1428.415153	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6987	Solid Food Waste	1999	1999	kt	1432.484634	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6987	Solid Food Waste	2000	2000	kt	1436.287078	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6987	Solid Food Waste	2001	2001	kt	1439.487077	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6987	Solid Food Waste	2002	2002	kt	1442.270862	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6987	Solid Food Waste	2003	2003	kt	1444.938696	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6987	Solid Food Waste	2004	2004	kt	1447.732694	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6987	Solid Food Waste	2005	2005	kt	1450.616715	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6987	Solid Food Waste	2006	2006	kt	1453.471551	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6987	Solid Food Waste	2007	2007	kt	1456.162941	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6987	Solid Food Waste	2008	2008	kt	1458.395942	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6987	Solid Food Waste	2009	2009	kt	1459.782068	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6987	Solid Food Waste	2010	2010	kt	1461.341625	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6987	Solid Food Waste	2011	2011	kt	1462.943723	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6987	Solid Food Waste	2012	2012	kt	1464.647456	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6987	Solid Food Waste	2013	2013	kt	1466.379833	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6987	Solid Food Waste	2014	2014	kt	1468.193669	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6987	Solid Food Waste	2015	2015	kt	1470.012936	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6987	Solid Food Waste	2016	2016	kt	1471.698054	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6987	Solid Food Waste	2017	2017	kt	1473.483490	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6987	Solid Food Waste	2018	2018	kt	1475.460610	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6987	Solid Food Waste	2019	2019	kt	1477.440726	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6987	Solid Food Waste	2020	2020	kt	1478.767661	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6987	Solid Food Waste	2021	2021	kt	1481.124122	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6987	Solid Food Waste	2022	2022	kt	1484.023016	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6987	Solid Food Waste	2023	2023	kt	1486.942697	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6987	Solid Food Waste	1990	1990	kt	38033.840737	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6987	Solid Food Waste	1991	1991	kt	38491.696586	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6987	Solid Food Waste	1992	1992	kt	38853.508935	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6987	Solid Food Waste	1993	1993	kt	39140.642599	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6987	Solid Food Waste	1994	1994	kt	39375.923152	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6987	Solid Food Waste	1995	1995	kt	39567.350776	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6987	Solid Food Waste	1996	1996	kt	39729.308141	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6987	Solid Food Waste	1997	1997	kt	39871.085501	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6987	Solid Food Waste	1998	1998	kt	39995.624286	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6987	Solid Food Waste	1999	1999	kt	40109.569760	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6987	Solid Food Waste	2000	2000	kt	40216.038180	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6987	Solid Food Waste	2001	2001	kt	40305.638153	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6987	Solid Food Waste	2002	2002	kt	40383.584132	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6987	Solid Food Waste	2003	2003	kt	40458.283485	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6987	Solid Food Waste	2004	2004	kt	40536.515442	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6987	Solid Food Waste	2005	2005	kt	40617.268023	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6987	Solid Food Waste	2006	2006	kt	40697.203439	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6987	Solid Food Waste	2007	2007	kt	40772.562351	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6987	Solid Food Waste	2008	2008	kt	40835.086363	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6987	Solid Food Waste	2009	2009	kt	40873.897890	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6987	Solid Food Waste	2010	2010	kt	40917.565494	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6987	Solid Food Waste	2011	2011	kt	40962.424257	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6987	Solid Food Waste	2012	2012	kt	41010.128771	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6987	Solid Food Waste	2013	2013	kt	41058.635324	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6987	Solid Food Waste	2014	2014	kt	41109.422731	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6987	Solid Food Waste	2015	2015	kt	41160.362213	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6987	Solid Food Waste	2016	2016	kt	41207.545518	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6987	Solid Food Waste	2017	2017	kt	41257.537709	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6987	Solid Food Waste	2018	2018	kt	41312.897077	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6987	Solid Food Waste	2019	2019	kt	41368.340335	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6987	Solid Food Waste	2020	2020	kt	41405.494498	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6987	Solid Food Waste	2021	2021	kt	41471.475413	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6987	Solid Food Waste	2022	2022	kt	41552.644451	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6987	Solid Food Waste	2023	2023	kt	41634.395522	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6988	Domestic Wastewater	1990	1990	kt	631.155967	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6988	Domestic Wastewater	1991	1991	kt	638.873210	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6988	Domestic Wastewater	1992	1992	kt	646.681524	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6988	Domestic Wastewater	1993	1993	kt	654.222343	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6988	Domestic Wastewater	1994	1994	kt	661.300749	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6988	Domestic Wastewater	1995	1995	kt	668.103663	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6988	Domestic Wastewater	1996	1996	kt	674.717051	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6988	Domestic Wastewater	1997	1997	kt	681.211908	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6988	Domestic Wastewater	1998	1998	kt	687.816376	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6988	Domestic Wastewater	1999	1999	kt	694.457788	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6988	Domestic Wastewater	2000	2000	kt	701.180148	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6988	Domestic Wastewater	2001	2001	kt	708.143790	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6988	Domestic Wastewater	2002	2002	kt	715.130327	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6988	Domestic Wastewater	2003	2003	kt	722.164350	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6988	Domestic Wastewater	2004	2004	kt	729.333861	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6988	Domestic Wastewater	2005	2005	kt	736.633548	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6988	Domestic Wastewater	2006	2006	kt	744.140325	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6988	Domestic Wastewater	2007	2007	kt	751.897374	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6988	Domestic Wastewater	2008	2008	kt	759.684542	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6988	Domestic Wastewater	2009	2009	kt	767.289901	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6988	Domestic Wastewater	2010	2010	kt	774.860921	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6988	Domestic Wastewater	2011	2011	kt	782.439295	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6988	Domestic Wastewater	2012	2012	kt	789.937929	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6988	Domestic Wastewater	2013	2013	kt	797.399514	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6988	Domestic Wastewater	2014	2014	kt	804.884052	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6988	Domestic Wastewater	2015	2015	kt	812.384786	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6988	Domestic Wastewater	2016	2016	kt	819.989669	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6988	Domestic Wastewater	2017	2017	kt	827.525558	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6988	Domestic Wastewater	2018	2018	kt	834.629516	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6988	Domestic Wastewater	2019	2019	kt	841.438870	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6988	Domestic Wastewater	2020	2020	kt	845.539304	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6988	Domestic Wastewater	2021	2021	kt	847.345990	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6988	Domestic Wastewater	2022	2022	kt	850.765162	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6988	Domestic Wastewater	2023	2023	kt	855.605919	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6988	Domestic Wastewater	1990	1990	kt	10.789508	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6988	Domestic Wastewater	1991	1991	kt	11.085467	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6988	Domestic Wastewater	1992	1992	kt	11.273225	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6988	Domestic Wastewater	1993	1993	kt	11.453413	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6988	Domestic Wastewater	1994	1994	kt	11.859274	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6988	Domestic Wastewater	1995	1995	kt	11.824557	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6988	Domestic Wastewater	1996	1996	kt	11.944814	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6988	Domestic Wastewater	1997	1997	kt	12.122415	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6988	Domestic Wastewater	1998	1998	kt	12.308622	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6988	Domestic Wastewater	1999	1999	kt	12.635495	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6988	Domestic Wastewater	2000	2000	kt	12.701130	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6988	Domestic Wastewater	2001	2001	kt	12.657795	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6988	Domestic Wastewater	2002	2002	kt	12.962890	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6988	Domestic Wastewater	2003	2003	kt	13.112140	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6988	Domestic Wastewater	2004	2004	kt	13.348660	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6988	Domestic Wastewater	2005	2005	kt	13.436731	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6988	Domestic Wastewater	2006	2006	kt	13.513510	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6988	Domestic Wastewater	2007	2007	kt	13.686553	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6988	Domestic Wastewater	2008	2008	kt	13.592311	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6988	Domestic Wastewater	2009	2009	kt	13.486385	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6988	Domestic Wastewater	2010	2010	kt	13.586300	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6988	Domestic Wastewater	2011	2011	kt	13.469919	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6988	Domestic Wastewater	2012	2012	kt	13.731720	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6988	Domestic Wastewater	2013	2013	kt	13.851316	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6988	Domestic Wastewater	2014	2014	kt	14.939354	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6988	Domestic Wastewater	2015	2015	kt	15.209905	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6988	Domestic Wastewater	2016	2016	kt	15.503043	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6988	Domestic Wastewater	2017	2017	kt	15.750443	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6988	Domestic Wastewater	2018	2018	kt	16.101273	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6988	Domestic Wastewater	2019	2019	kt	16.450013	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6988	Domestic Wastewater	2020	2020	kt	16.838400	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6988	Domestic Wastewater	2021	2021	kt	16.397626	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6988	Domestic Wastewater	2022	2022	kt	16.559528	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6988	Domestic Wastewater	2023	2023	kt	16.653750	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6988	Domestic Wastewater	1990	1990	kt	20531.586650	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6988	Domestic Wastewater	1991	1991	kt	20826.098613	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6988	Domestic Wastewater	1992	1992	kt	21094.487328	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6988	Domestic Wastewater	1993	1993	kt	21353.380156	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6988	Domestic Wastewater	1994	1994	kt	21659.128527	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6988	Domestic Wastewater	1995	1995	kt	21840.410275	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6988	Domestic Wastewater	1996	1996	kt	22057.453091	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6988	Domestic Wastewater	1997	1997	kt	22286.373471	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6988	Domestic Wastewater	1998	1998	kt	22520.643410	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6988	Domestic Wastewater	1999	1999	kt	22793.224271	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6988	Domestic Wastewater	2000	2000	kt	22998.843652	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6988	Domestic Wastewater	2001	2001	kt	23182.341854	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6988	Domestic Wastewater	2002	2002	kt	23458.815045	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6988	Domestic Wastewater	2003	2003	kt	23695.318873	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6988	Domestic Wastewater	2004	2004	kt	23958.743067	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6988	Domestic Wastewater	2005	2005	kt	24186.472951	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6988	Domestic Wastewater	2006	2006	kt	24417.009385	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6988	Domestic Wastewater	2007	2007	kt	24680.063103	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6988	Domestic Wastewater	2008	2008	kt	24873.129468	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6988	Domestic Wastewater	2009	2009	kt	25058.009252	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6988	Domestic Wastewater	2010	2010	kt	25296.475263	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6988	Domestic Wastewater	2011	2011	kt	25477.828734	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6988	Domestic Wastewater	2012	2012	kt	25757.167768	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6988	Domestic Wastewater	2013	2013	kt	25997.785211	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6988	Domestic Wastewater	2014	2014	kt	26495.682343	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6988	Domestic Wastewater	2015	2015	kt	26777.398899	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6988	Domestic Wastewater	2016	2016	kt	27068.017044	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6988	Domestic Wastewater	2017	2017	kt	27344.583140	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6988	Domestic Wastewater	2018	2018	kt	27636.463745	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6988	Domestic Wastewater	2019	2019	kt	27919.541841	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6988	Domestic Wastewater	2020	2020	kt	28137.276462	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6988	Domestic Wastewater	2021	2021	kt	28071.058498	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6988	Domestic Wastewater	2022	2022	kt	28209.699440	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6988	Domestic Wastewater	2023	2023	kt	28370.209432	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6989	Industrial Wastewater	1990	1990	kt	158.762005	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6989	Industrial Wastewater	1991	1991	kt	159.247700	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6989	Industrial Wastewater	1992	1992	kt	159.317672	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6989	Industrial Wastewater	1993	1993	kt	159.416276	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6989	Industrial Wastewater	1994	1994	kt	159.907945	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6989	Industrial Wastewater	1995	1995	kt	172.605165	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6989	Industrial Wastewater	1996	1996	kt	174.797255	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6989	Industrial Wastewater	1997	1997	kt	176.281384	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6989	Industrial Wastewater	1998	1998	kt	175.500001	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6989	Industrial Wastewater	1999	1999	kt	179.641535	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6989	Industrial Wastewater	2000	2000	kt	180.124092	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6989	Industrial Wastewater	2001	2001	kt	175.974046	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6989	Industrial Wastewater	2002	2002	kt	175.770745	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6989	Industrial Wastewater	2003	2003	kt	170.821626	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6989	Industrial Wastewater	2004	2004	kt	169.885445	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6989	Industrial Wastewater	2005	2005	kt	169.937992	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6989	Industrial Wastewater	2006	2006	kt	171.241317	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6989	Industrial Wastewater	2007	2007	kt	173.234764	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6989	Industrial Wastewater	2008	2008	kt	172.665148	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6989	Industrial Wastewater	2009	2009	kt	172.605749	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6989	Industrial Wastewater	2010	2010	kt	173.842448	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6989	Industrial Wastewater	2011	2011	kt	177.187864	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6989	Industrial Wastewater	2012	2012	kt	180.969905	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6989	Industrial Wastewater	2013	2013	kt	181.450220	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6989	Industrial Wastewater	2014	2014	kt	181.284846	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6989	Industrial Wastewater	2015	2015	kt	169.821774	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6989	Industrial Wastewater	2016	2016	kt	169.992298	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6989	Industrial Wastewater	2017	2017	kt	169.992298	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6989	Industrial Wastewater	2018	2018	kt	169.992298	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6989	Industrial Wastewater	2019	2019	kt	169.992298	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6989	Industrial Wastewater	2020	2020	kt	169.992298	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6989	Industrial Wastewater	2021	2021	kt	169.992298	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6989	Industrial Wastewater	2022	2022	kt	169.992298	I	Value imputed by a receiving agency
GPP	Emissions from pre and post agricultural production	840	United States of America	7225	Emissions (CH4)	6989	Industrial Wastewater	2023	2023	kt	169.992298	I	Value imputed by a receiving agency
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6989	Industrial Wastewater	1990	1990	kt	1.722851	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6989	Industrial Wastewater	1991	1991	kt	1.723256	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6989	Industrial Wastewater	1992	1992	kt	1.722851	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6989	Industrial Wastewater	1993	1993	kt	1.722851	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6989	Industrial Wastewater	1994	1994	kt	1.723054	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6989	Industrial Wastewater	1995	1995	kt	1.722284	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6989	Industrial Wastewater	1996	1996	kt	1.744713	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6989	Industrial Wastewater	1997	1997	kt	1.750455	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6989	Industrial Wastewater	1998	1998	kt	1.741936	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6989	Industrial Wastewater	1999	1999	kt	1.590972	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6989	Industrial Wastewater	2000	2000	kt	1.624195	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6989	Industrial Wastewater	2001	2001	kt	1.613554	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6989	Industrial Wastewater	2002	2002	kt	1.616381	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6989	Industrial Wastewater	2003	2003	kt	1.637573	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6989	Industrial Wastewater	2004	2004	kt	1.651960	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6989	Industrial Wastewater	2005	2005	kt	1.677089	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6989	Industrial Wastewater	2006	2006	kt	1.712552	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6989	Industrial Wastewater	2007	2007	kt	1.760955	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6989	Industrial Wastewater	2008	2008	kt	1.775729	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6989	Industrial Wastewater	2009	2009	kt	1.759619	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6989	Industrial Wastewater	2010	2010	kt	1.777003	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6989	Industrial Wastewater	2011	2011	kt	1.864040	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6989	Industrial Wastewater	2012	2012	kt	1.871893	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6989	Industrial Wastewater	2013	2013	kt	1.900031	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6989	Industrial Wastewater	2014	2014	kt	1.897435	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6989	Industrial Wastewater	2015	2015	kt	1.830376	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6989	Industrial Wastewater	2016	2016	kt	1.834107	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6989	Industrial Wastewater	2017	2017	kt	1.853824	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6989	Industrial Wastewater	2018	2018	kt	1.865704	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6989	Industrial Wastewater	2019	2019	kt	1.865704	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6989	Industrial Wastewater	2020	2020	kt	1.865704	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6989	Industrial Wastewater	2021	2021	kt	1.885931	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6989	Industrial Wastewater	2022	2022	kt	1.885931	I	Value imputed by a receiving agency
GPP	Emissions from pre and post agricultural production	840	United States of America	7230	Emissions (N2O)	6989	Industrial Wastewater	2023	2023	kt	1.885931	I	Value imputed by a receiving agency
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6989	Industrial Wastewater	1990	1990	kt	4901.891655	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6989	Industrial Wastewater	1991	1991	kt	4915.598440	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6989	Industrial Wastewater	1992	1992	kt	4917.450331	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6989	Industrial Wastewater	1993	1993	kt	4920.211243	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6989	Industrial Wastewater	1994	1994	kt	4934.031770	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6989	Industrial Wastewater	1995	1995	kt	5289.349880	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6989	Industrial Wastewater	1996	1996	kt	5356.672085	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6989	Industrial Wastewater	1997	1997	kt	5399.749327	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6989	Industrial Wastewater	1998	1998	kt	5375.613068	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6989	Industrial Wastewater	1999	1999	kt	5451.570560	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6989	Industrial Wastewater	2000	2000	kt	5473.886251	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6989	Industrial Wastewater	2001	2001	kt	5354.865098	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6989	Industrial Wastewater	2002	2002	kt	5349.921825	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6989	Industrial Wastewater	2003	2003	kt	5216.962373	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6989	Industrial Wastewater	2004	2004	kt	5194.561860	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6989	Industrial Wastewater	2005	2005	kt	5202.692361	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6989	Industrial Wastewater	2006	2006	kt	5248.583156	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6989	Industrial Wastewater	2007	2007	kt	5317.226467	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6989	Industrial Wastewater	2008	2008	kt	5305.192329	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6989	Industrial Wastewater	2009	2009	kt	5299.260007	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6989	Industrial Wastewater	2010	2010	kt	5338.494339	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6989	Industrial Wastewater	2011	2011	kt	5455.230792	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6989	Industrial Wastewater	2012	2012	kt	5563.208985	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6989	Industrial Wastewater	2013	2013	kt	5584.114375	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6989	Industrial Wastewater	2014	2014	kt	5578.795963	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6989	Industrial Wastewater	2015	2015	kt	5240.059312	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6989	Industrial Wastewater	2016	2016	kt	5245.822699	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6989	Industrial Wastewater	2017	2017	kt	5251.047704	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6989	Industrial Wastewater	2018	2018	kt	5254.195904	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6989	Industrial Wastewater	2019	2019	kt	5254.195904	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6989	Industrial Wastewater	2020	2020	kt	5254.195904	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6989	Industrial Wastewater	2021	2021	kt	5259.556059	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6989	Industrial Wastewater	2022	2022	kt	5259.556059	I	Value imputed by a receiving agency
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6989	Industrial Wastewater	2023	2023	kt	5259.556059	I	Value imputed by a receiving agency
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6990	Incineration	1990	1990	kt	1865.660794	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6990	Incineration	1991	1991	kt	1867.701405	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6990	Incineration	1992	1992	kt	1871.326070	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6990	Incineration	1993	1993	kt	1874.533500	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6990	Incineration	1994	1994	kt	1878.378583	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6990	Incineration	1995	1995	kt	1881.374665	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6990	Incineration	1996	1996	kt	1884.874007	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6990	Incineration	1997	1997	kt	1888.717906	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6990	Incineration	1998	1998	kt	1892.208110	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6990	Incineration	1999	1999	kt	1896.065748	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6990	Incineration	2000	2000	kt	1900.021103	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6990	Incineration	2001	2001	kt	1902.036474	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6990	Incineration	2002	2002	kt	1904.083860	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6990	Incineration	2003	2003	kt	1907.072507	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6990	Incineration	2004	2004	kt	1911.150008	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6990	Incineration	2005	2005	kt	1915.279763	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6990	Incineration	2006	2006	kt	1918.947913	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6990	Incineration	2007	2007	kt	1921.901636	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6990	Incineration	2008	2008	kt	1923.183970	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6990	Incineration	2009	2009	kt	1921.918455	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6990	Incineration	2010	2010	kt	1924.371284	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6990	Incineration	2011	2011	kt	1926.650932	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6990	Incineration	2012	2012	kt	1929.256527	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6990	Incineration	2013	2013	kt	1931.655956	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6990	Incineration	2014	2014	kt	1934.331809	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6990	Incineration	2015	2015	kt	1936.758820	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6990	Incineration	2016	2016	kt	1938.502248	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6990	Incineration	2017	2017	kt	1941.167790	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6990	Incineration	2018	2018	kt	1944.458376	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6990	Incineration	2019	2019	kt	1947.114491	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6990	Incineration	2020	2020	kt	1946.564822	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6990	Incineration	2021	2021	kt	1953.124957	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6990	Incineration	2022	2022	kt	1959.066416	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	7273	Emissions (CO2)	6990	Incineration	2023	2023	kt	1963.113890	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6990	Incineration	1990	1990	kt	1865.660794	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6990	Incineration	1991	1991	kt	1867.701405	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6990	Incineration	1992	1992	kt	1871.326070	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6990	Incineration	1993	1993	kt	1874.533500	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6990	Incineration	1994	1994	kt	1878.378583	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6990	Incineration	1995	1995	kt	1881.374665	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6990	Incineration	1996	1996	kt	1884.874007	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6990	Incineration	1997	1997	kt	1888.717906	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6990	Incineration	1998	1998	kt	1892.208110	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6990	Incineration	1999	1999	kt	1896.065748	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6990	Incineration	2000	2000	kt	1900.021103	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6990	Incineration	2001	2001	kt	1902.036474	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6990	Incineration	2002	2002	kt	1904.083860	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6990	Incineration	2003	2003	kt	1907.072507	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6990	Incineration	2004	2004	kt	1911.150008	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6990	Incineration	2005	2005	kt	1915.279763	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6990	Incineration	2006	2006	kt	1918.947913	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6990	Incineration	2007	2007	kt	1921.901636	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6990	Incineration	2008	2008	kt	1923.183970	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6990	Incineration	2009	2009	kt	1921.918455	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6990	Incineration	2010	2010	kt	1924.371284	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6990	Incineration	2011	2011	kt	1926.650932	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6990	Incineration	2012	2012	kt	1929.256527	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6990	Incineration	2013	2013	kt	1931.655956	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6990	Incineration	2014	2014	kt	1934.331809	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6990	Incineration	2015	2015	kt	1936.758820	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6990	Incineration	2016	2016	kt	1938.502248	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6990	Incineration	2017	2017	kt	1941.167790	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6990	Incineration	2018	2018	kt	1944.458376	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6990	Incineration	2019	2019	kt	1947.114491	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6990	Incineration	2020	2020	kt	1946.564822	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6990	Incineration	2021	2021	kt	1953.124957	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6990	Incineration	2022	2022	kt	1959.066416	E	Estimated value
GPP	Emissions from pre and post agricultural production	840	United States of America	723113	Emissions (CO2eq) (AR5)	6990	Incineration	2023	2023	kt	1963.113890	E	Estimated value
\.


--
-- Data for Name: area; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.area (area_code, area) FROM stdin;
840	United States of America
\.


--
-- Data for Name: climate_report; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.climate_report (report_id, report_name, area_code) FROM stdin;
1	Temperature Trends	840
2	Fire Emissions Comparison	840
3	Agricultural Emissions	840
\.


--
-- Data for Name: emission_from_fire; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.emission_from_fire (domain_code, domain, area_code, area, element_code, element, item_code, item, year_code, year, source_code, source, unit, value, flag, flag_description) FROM stdin;
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6796	Humid tropical forest	1990	1990	3050	FAO TIER 1	t	43753.375400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6796	Humid tropical forest	1990	1990	3050	FAO TIER 1	ha	808.750000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6796	Humid tropical forest	1990	1990	3050	FAO TIER 1	kt	0.246800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6796	Humid tropical forest	1990	1990	3050	FAO TIER 1	kt	0.008900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6796	Humid tropical forest	1991	1991	3050	FAO TIER 1	t	43753.375400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6796	Humid tropical forest	1991	1991	3050	FAO TIER 1	ha	808.750000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6796	Humid tropical forest	1991	1991	3050	FAO TIER 1	kt	0.246800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6796	Humid tropical forest	1991	1991	3050	FAO TIER 1	kt	0.008900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6796	Humid tropical forest	1992	1992	3050	FAO TIER 1	t	43753.375400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6796	Humid tropical forest	1992	1992	3050	FAO TIER 1	ha	808.750000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6796	Humid tropical forest	1992	1992	3050	FAO TIER 1	kt	0.246800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6796	Humid tropical forest	1992	1992	3050	FAO TIER 1	kt	0.008900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6796	Humid tropical forest	1993	1993	3050	FAO TIER 1	t	43753.375400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6796	Humid tropical forest	1993	1993	3050	FAO TIER 1	ha	808.750000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6796	Humid tropical forest	1993	1993	3050	FAO TIER 1	kt	0.246800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6796	Humid tropical forest	1993	1993	3050	FAO TIER 1	kt	0.008900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6796	Humid tropical forest	1994	1994	3050	FAO TIER 1	t	43753.375400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6796	Humid tropical forest	1994	1994	3050	FAO TIER 1	ha	808.750000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6796	Humid tropical forest	1994	1994	3050	FAO TIER 1	kt	0.246800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6796	Humid tropical forest	1994	1994	3050	FAO TIER 1	kt	0.008900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6796	Humid tropical forest	1995	1995	3050	FAO TIER 1	t	43753.375400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6796	Humid tropical forest	1995	1995	3050	FAO TIER 1	ha	808.750000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6796	Humid tropical forest	1995	1995	3050	FAO TIER 1	kt	0.246800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6796	Humid tropical forest	1995	1995	3050	FAO TIER 1	kt	0.008900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6796	Humid tropical forest	1996	1996	3050	FAO TIER 1	t	130699.019200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6796	Humid tropical forest	1996	1996	3050	FAO TIER 1	ha	2415.878400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6796	Humid tropical forest	1996	1996	3050	FAO TIER 1	kt	0.888800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6796	Humid tropical forest	1996	1996	3050	FAO TIER 1	kt	0.026100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6796	Humid tropical forest	1997	1997	3050	FAO TIER 1	t	82567.714600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6796	Humid tropical forest	1997	1997	3050	FAO TIER 1	ha	1526.205500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6796	Humid tropical forest	1997	1997	3050	FAO TIER 1	kt	0.561500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6796	Humid tropical forest	1997	1997	3050	FAO TIER 1	kt	0.016500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6796	Humid tropical forest	1998	1998	3050	FAO TIER 1	t	140056.393700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6796	Humid tropical forest	1998	1998	3050	FAO TIER 1	ha	2588.842800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6796	Humid tropical forest	1998	1998	3050	FAO TIER 1	kt	0.952400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6796	Humid tropical forest	1998	1998	3050	FAO TIER 1	kt	0.028000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6796	Humid tropical forest	1999	1999	3050	FAO TIER 1	t	430008.250800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6796	Humid tropical forest	1999	1999	3050	FAO TIER 1	ha	7948.396600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6796	Humid tropical forest	1999	1999	3050	FAO TIER 1	kt	2.924100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6796	Humid tropical forest	1999	1999	3050	FAO TIER 1	kt	0.086000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6796	Humid tropical forest	2000	2000	3050	FAO TIER 1	t	158643.722000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6796	Humid tropical forest	2000	2000	3050	FAO TIER 1	ha	2932.416400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6796	Humid tropical forest	2000	2000	3050	FAO TIER 1	kt	1.078800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6796	Humid tropical forest	2000	2000	3050	FAO TIER 1	kt	0.031700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6796	Humid tropical forest	2001	2001	3050	FAO TIER 1	t	68394.177900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6796	Humid tropical forest	2001	2001	3050	FAO TIER 1	ha	1264.217700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6796	Humid tropical forest	2001	2001	3050	FAO TIER 1	kt	0.157300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6796	Humid tropical forest	2001	2001	3050	FAO TIER 1	kt	0.014400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6796	Humid tropical forest	2001	2001	3050	FAO TIER 1	kt	110.319800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6796	Humid tropical forest	2002	2002	3050	FAO TIER 1	t	2318.452400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6796	Humid tropical forest	2002	2002	3050	FAO TIER 1	ha	42.854900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6796	Humid tropical forest	2002	2002	3050	FAO TIER 1	kt	0.005300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6796	Humid tropical forest	2002	2002	3050	FAO TIER 1	kt	0.000500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6796	Humid tropical forest	2002	2002	3050	FAO TIER 1	kt	3.739700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6796	Humid tropical forest	2003	2003	3050	FAO TIER 1	t	1159.237000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6796	Humid tropical forest	2003	2003	3050	FAO TIER 1	ha	21.427700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6796	Humid tropical forest	2003	2003	3050	FAO TIER 1	kt	0.002700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6796	Humid tropical forest	2003	2003	3050	FAO TIER 1	kt	0.000200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6796	Humid tropical forest	2003	2003	3050	FAO TIER 1	kt	1.869800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6796	Humid tropical forest	2004	2004	3050	FAO TIER 1	t	8113.848500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6796	Humid tropical forest	2004	2004	3050	FAO TIER 1	ha	149.978700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6796	Humid tropical forest	2004	2004	3050	FAO TIER 1	kt	0.018700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6796	Humid tropical forest	2004	2004	3050	FAO TIER 1	kt	0.001700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6796	Humid tropical forest	2004	2004	3050	FAO TIER 1	kt	13.087600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6796	Humid tropical forest	2005	2005	3050	FAO TIER 1	t	5795.660200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6796	Humid tropical forest	2005	2005	3050	FAO TIER 1	ha	107.128700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6796	Humid tropical forest	2005	2005	3050	FAO TIER 1	kt	0.013300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6796	Humid tropical forest	2005	2005	3050	FAO TIER 1	kt	0.001200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6796	Humid tropical forest	2005	2005	3050	FAO TIER 1	kt	9.348400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6796	Humid tropical forest	2006	2006	3050	FAO TIER 1	t	1159.287900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6796	Humid tropical forest	2006	2006	3050	FAO TIER 1	ha	21.428600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6796	Humid tropical forest	2006	2006	3050	FAO TIER 1	kt	0.002700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6796	Humid tropical forest	2006	2006	3050	FAO TIER 1	kt	0.000200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6796	Humid tropical forest	2006	2006	3050	FAO TIER 1	kt	1.869900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6796	Humid tropical forest	2007	2007	3050	FAO TIER 1	t	27820.433900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6796	Humid tropical forest	2007	2007	3050	FAO TIER 1	ha	514.240900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6796	Humid tropical forest	2007	2007	3050	FAO TIER 1	kt	0.064000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6796	Humid tropical forest	2007	2007	3050	FAO TIER 1	kt	0.005800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6796	Humid tropical forest	2007	2007	3050	FAO TIER 1	kt	44.874400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6796	Humid tropical forest	2008	2008	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6796	Humid tropical forest	2008	2008	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6796	Humid tropical forest	2008	2008	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6796	Humid tropical forest	2008	2008	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6796	Humid tropical forest	2008	2008	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6796	Humid tropical forest	2009	2009	3050	FAO TIER 1	t	25498.777600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6796	Humid tropical forest	2009	2009	3050	FAO TIER 1	ha	471.326800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6796	Humid tropical forest	2009	2009	3050	FAO TIER 1	kt	0.058600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6796	Humid tropical forest	2009	2009	3050	FAO TIER 1	kt	0.005400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6796	Humid tropical forest	2009	2009	3050	FAO TIER 1	kt	41.129500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6796	Humid tropical forest	2010	2010	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6796	Humid tropical forest	2010	2010	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6796	Humid tropical forest	2010	2010	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6796	Humid tropical forest	2010	2010	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6796	Humid tropical forest	2010	2010	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6796	Humid tropical forest	2011	2011	3050	FAO TIER 1	t	8112.776600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6796	Humid tropical forest	2011	2011	3050	FAO TIER 1	ha	149.958900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6796	Humid tropical forest	2011	2011	3050	FAO TIER 1	kt	0.018700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6796	Humid tropical forest	2011	2011	3050	FAO TIER 1	kt	0.001700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6796	Humid tropical forest	2011	2011	3050	FAO TIER 1	kt	13.085900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6796	Humid tropical forest	2012	2012	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6796	Humid tropical forest	2012	2012	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6796	Humid tropical forest	2012	2012	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6796	Humid tropical forest	2012	2012	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6796	Humid tropical forest	2012	2012	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6796	Humid tropical forest	2013	2013	3050	FAO TIER 1	t	1159.120900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6796	Humid tropical forest	2013	2013	3050	FAO TIER 1	ha	21.425500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6796	Humid tropical forest	2013	2013	3050	FAO TIER 1	kt	0.002700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6796	Humid tropical forest	2013	2013	3050	FAO TIER 1	kt	0.000200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6796	Humid tropical forest	2013	2013	3050	FAO TIER 1	kt	1.869700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6796	Humid tropical forest	2014	2014	3050	FAO TIER 1	t	12751.919200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6796	Humid tropical forest	2014	2014	3050	FAO TIER 1	ha	235.710200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6796	Humid tropical forest	2014	2014	3050	FAO TIER 1	kt	0.029300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6796	Humid tropical forest	2014	2014	3050	FAO TIER 1	kt	0.002700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6796	Humid tropical forest	2014	2014	3050	FAO TIER 1	kt	20.568800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6796	Humid tropical forest	2015	2015	3050	FAO TIER 1	t	19705.961800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6796	Humid tropical forest	2015	2015	3050	FAO TIER 1	ha	364.250700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6796	Humid tropical forest	2015	2015	3050	FAO TIER 1	kt	0.045300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6796	Humid tropical forest	2015	2015	3050	FAO TIER 1	kt	0.004100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6796	Humid tropical forest	2015	2015	3050	FAO TIER 1	kt	31.785700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6796	Humid tropical forest	2016	2016	3050	FAO TIER 1	t	23179.784500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6796	Humid tropical forest	2016	2016	3050	FAO TIER 1	ha	428.461800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6796	Humid tropical forest	2016	2016	3050	FAO TIER 1	kt	0.053300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6796	Humid tropical forest	2016	2016	3050	FAO TIER 1	kt	0.004900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6796	Humid tropical forest	2016	2016	3050	FAO TIER 1	kt	37.389000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6796	Humid tropical forest	2017	2017	3050	FAO TIER 1	t	38251.516700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6796	Humid tropical forest	2017	2017	3050	FAO TIER 1	ha	707.052100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6796	Humid tropical forest	2017	2017	3050	FAO TIER 1	kt	0.088000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6796	Humid tropical forest	2017	2017	3050	FAO TIER 1	kt	0.008000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6796	Humid tropical forest	2017	2017	3050	FAO TIER 1	kt	61.699700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6796	Humid tropical forest	2018	2018	3050	FAO TIER 1	t	37088.167800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6796	Humid tropical forest	2018	2018	3050	FAO TIER 1	ha	685.548400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6796	Humid tropical forest	2018	2018	3050	FAO TIER 1	kt	0.085300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6796	Humid tropical forest	2018	2018	3050	FAO TIER 1	kt	0.007800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6796	Humid tropical forest	2018	2018	3050	FAO TIER 1	kt	59.823200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6796	Humid tropical forest	2019	2019	3050	FAO TIER 1	t	5795.658200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6796	Humid tropical forest	2019	2019	3050	FAO TIER 1	ha	107.128600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6796	Humid tropical forest	2019	2019	3050	FAO TIER 1	kt	0.013300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6796	Humid tropical forest	2019	2019	3050	FAO TIER 1	kt	0.001200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6796	Humid tropical forest	2019	2019	3050	FAO TIER 1	kt	9.348400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6796	Humid tropical forest	2020	2020	3050	FAO TIER 1	t	2318.385500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6796	Humid tropical forest	2020	2020	3050	FAO TIER 1	ha	42.853700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6796	Humid tropical forest	2020	2020	3050	FAO TIER 1	kt	0.005300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6796	Humid tropical forest	2020	2020	3050	FAO TIER 1	kt	0.000500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6796	Humid tropical forest	2020	2020	3050	FAO TIER 1	kt	3.739600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6796	Humid tropical forest	2021	2021	3050	FAO TIER 1	t	17386.454200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6796	Humid tropical forest	2021	2021	3050	FAO TIER 1	ha	321.376200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6796	Humid tropical forest	2021	2021	3050	FAO TIER 1	kt	0.040000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6796	Humid tropical forest	2021	2021	3050	FAO TIER 1	kt	0.003700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6796	Humid tropical forest	2021	2021	3050	FAO TIER 1	kt	28.044400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6796	Humid tropical forest	2022	2022	3050	FAO TIER 1	t	6954.929200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6796	Humid tropical forest	2022	2022	3050	FAO TIER 1	ha	128.556900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6796	Humid tropical forest	2022	2022	3050	FAO TIER 1	kt	0.016000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6796	Humid tropical forest	2022	2022	3050	FAO TIER 1	kt	0.001500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6796	Humid tropical forest	2022	2022	3050	FAO TIER 1	kt	11.218300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6796	Humid tropical forest	2023	2023	3050	FAO TIER 1	t	6954.046700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6796	Humid tropical forest	2023	2023	3050	FAO TIER 1	ha	128.540600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6796	Humid tropical forest	2023	2023	3050	FAO TIER 1	kt	0.016000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6796	Humid tropical forest	2023	2023	3050	FAO TIER 1	kt	0.001500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6796	Humid tropical forest	2023	2023	3050	FAO TIER 1	kt	11.216900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6796	Humid tropical forest	2024	2024	3050	FAO TIER 1	t	6954.189700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6796	Humid tropical forest	2024	2024	3050	FAO TIER 1	ha	128.543200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6796	Humid tropical forest	2024	2024	3050	FAO TIER 1	kt	0.016000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6796	Humid tropical forest	2024	2024	3050	FAO TIER 1	kt	0.001500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6796	Humid tropical forest	2024	2024	3050	FAO TIER 1	kt	11.217100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6797	Other forest	1990	1990	3050	FAO TIER 1	t	15956280.777200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6797	Other forest	1990	1990	3050	FAO TIER 1	ha	321300.968200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6797	Other forest	1990	1990	3050	FAO TIER 1	kt	42.880800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6797	Other forest	1990	1990	3050	FAO TIER 1	kt	3.479600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6797	Other forest	1991	1991	3050	FAO TIER 1	t	15956280.777200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6797	Other forest	1991	1991	3050	FAO TIER 1	ha	321300.968200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6797	Other forest	1991	1991	3050	FAO TIER 1	kt	42.880800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6797	Other forest	1991	1991	3050	FAO TIER 1	kt	3.479600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6797	Other forest	1992	1992	3050	FAO TIER 1	t	15956280.777200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6797	Other forest	1992	1992	3050	FAO TIER 1	ha	321300.968200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6797	Other forest	1992	1992	3050	FAO TIER 1	kt	42.880800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6797	Other forest	1992	1992	3050	FAO TIER 1	kt	3.479600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6797	Other forest	1993	1993	3050	FAO TIER 1	t	15956280.777200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6797	Other forest	1993	1993	3050	FAO TIER 1	ha	321300.968200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6797	Other forest	1993	1993	3050	FAO TIER 1	kt	42.880800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6797	Other forest	1993	1993	3050	FAO TIER 1	kt	3.479600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6797	Other forest	1994	1994	3050	FAO TIER 1	t	15956280.777200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6797	Other forest	1994	1994	3050	FAO TIER 1	ha	321300.968200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6797	Other forest	1994	1994	3050	FAO TIER 1	kt	42.880800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6797	Other forest	1994	1994	3050	FAO TIER 1	kt	3.479600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6797	Other forest	1995	1995	3050	FAO TIER 1	t	15956280.777200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6797	Other forest	1995	1995	3050	FAO TIER 1	ha	321300.968200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6797	Other forest	1995	1995	3050	FAO TIER 1	kt	42.880800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6797	Other forest	1995	1995	3050	FAO TIER 1	kt	3.479600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6797	Other forest	1996	1996	3050	FAO TIER 1	t	16231629.290000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6797	Other forest	1996	1996	3050	FAO TIER 1	ha	329778.081200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6797	Other forest	1996	1996	3050	FAO TIER 1	kt	76.288700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6797	Other forest	1996	1996	3050	FAO TIER 1	kt	4.220200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6797	Other forest	1997	1997	3050	FAO TIER 1	t	7645659.039000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6797	Other forest	1997	1997	3050	FAO TIER 1	ha	159012.733000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6797	Other forest	1997	1997	3050	FAO TIER 1	kt	35.934600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6797	Other forest	1997	1997	3050	FAO TIER 1	kt	1.987900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6797	Other forest	1998	1998	3050	FAO TIER 1	t	15288077.300000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6797	Other forest	1998	1998	3050	FAO TIER 1	ha	309820.631500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6797	Other forest	1998	1998	3050	FAO TIER 1	kt	71.854000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6797	Other forest	1998	1998	3050	FAO TIER 1	kt	3.974900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6797	Other forest	1999	1999	3050	FAO TIER 1	t	17326244.400000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6797	Other forest	1999	1999	3050	FAO TIER 1	ha	351217.361900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6797	Other forest	1999	1999	3050	FAO TIER 1	kt	81.433300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6797	Other forest	1999	1999	3050	FAO TIER 1	kt	4.504800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6797	Other forest	2000	2000	3050	FAO TIER 1	t	18199816.500000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6797	Other forest	2000	2000	3050	FAO TIER 1	ha	363514.142600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6797	Other forest	2000	2000	3050	FAO TIER 1	kt	85.539100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6797	Other forest	2000	2000	3050	FAO TIER 1	kt	4.732000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6797	Other forest	2001	2001	3050	FAO TIER 1	t	5363939.157200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6797	Other forest	2001	2001	3050	FAO TIER 1	ha	106475.697400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6797	Other forest	2001	2001	3050	FAO TIER 1	kt	12.337100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6797	Other forest	2001	2001	3050	FAO TIER 1	kt	1.126400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6797	Other forest	2001	2001	3050	FAO TIER 1	kt	8652.033900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6797	Other forest	2002	2002	3050	FAO TIER 1	t	13607039.021400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6797	Other forest	2002	2002	3050	FAO TIER 1	ha	270472.520900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6797	Other forest	2002	2002	3050	FAO TIER 1	kt	31.296200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6797	Other forest	2002	2002	3050	FAO TIER 1	kt	2.857500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6797	Other forest	2002	2002	3050	FAO TIER 1	kt	21948.153900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6797	Other forest	2003	2003	3050	FAO TIER 1	t	13859306.999500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6797	Other forest	2003	2003	3050	FAO TIER 1	ha	276392.860200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6797	Other forest	2003	2003	3050	FAO TIER 1	kt	31.876400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6797	Other forest	2003	2003	3050	FAO TIER 1	kt	2.910500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6797	Other forest	2003	2003	3050	FAO TIER 1	kt	22355.062200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6797	Other forest	2004	2004	3050	FAO TIER 1	t	12414771.300900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6797	Other forest	2004	2004	3050	FAO TIER 1	ha	264875.947100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6797	Other forest	2004	2004	3050	FAO TIER 1	kt	28.554000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6797	Other forest	2004	2004	3050	FAO TIER 1	kt	2.607100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6797	Other forest	2004	2004	3050	FAO TIER 1	kt	20025.026100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6797	Other forest	2005	2005	3050	FAO TIER 1	t	10130288.267000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6797	Other forest	2005	2005	3050	FAO TIER 1	ha	211633.619700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6797	Other forest	2005	2005	3050	FAO TIER 1	kt	23.299700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6797	Other forest	2005	2005	3050	FAO TIER 1	kt	2.127400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6797	Other forest	2005	2005	3050	FAO TIER 1	kt	16340.155000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6797	Other forest	2006	2006	3050	FAO TIER 1	t	11395010.142000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6797	Other forest	2006	2006	3050	FAO TIER 1	ha	226091.471100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6797	Other forest	2006	2006	3050	FAO TIER 1	kt	26.208500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6797	Other forest	2006	2006	3050	FAO TIER 1	kt	2.393000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6797	Other forest	2006	2006	3050	FAO TIER 1	kt	18380.151400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6797	Other forest	2007	2007	3050	FAO TIER 1	t	18368920.862900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6797	Other forest	2007	2007	3050	FAO TIER 1	ha	365103.521400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6797	Other forest	2007	2007	3050	FAO TIER 1	kt	42.248500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6797	Other forest	2007	2007	3050	FAO TIER 1	kt	3.857500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6797	Other forest	2007	2007	3050	FAO TIER 1	kt	29629.069400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6797	Other forest	2008	2008	3050	FAO TIER 1	t	19853517.461500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6797	Other forest	2008	2008	3050	FAO TIER 1	ha	393983.461200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6797	Other forest	2008	2008	3050	FAO TIER 1	kt	45.663100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6797	Other forest	2008	2008	3050	FAO TIER 1	kt	4.169200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6797	Other forest	2008	2008	3050	FAO TIER 1	kt	32023.723700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6797	Other forest	2009	2009	3050	FAO TIER 1	t	10943641.059100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6797	Other forest	2009	2009	3050	FAO TIER 1	ha	220847.131300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6797	Other forest	2009	2009	3050	FAO TIER 1	kt	25.170400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6797	Other forest	2009	2009	3050	FAO TIER 1	kt	2.298200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6797	Other forest	2009	2009	3050	FAO TIER 1	kt	17652.093000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6797	Other forest	2010	2010	3050	FAO TIER 1	t	8602807.909000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6797	Other forest	2010	2010	3050	FAO TIER 1	ha	172197.761400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6797	Other forest	2010	2010	3050	FAO TIER 1	kt	19.786500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6797	Other forest	2010	2010	3050	FAO TIER 1	kt	1.806600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6797	Other forest	2010	2010	3050	FAO TIER 1	kt	13876.329200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6797	Other forest	2011	2011	3050	FAO TIER 1	t	13487903.424500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6797	Other forest	2011	2011	3050	FAO TIER 1	ha	267778.317600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6797	Other forest	2011	2011	3050	FAO TIER 1	kt	31.022200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6797	Other forest	2011	2011	3050	FAO TIER 1	kt	2.832500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6797	Other forest	2011	2011	3050	FAO TIER 1	kt	21755.988200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6797	Other forest	2012	2012	3050	FAO TIER 1	t	11596715.435100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6797	Other forest	2012	2012	3050	FAO TIER 1	ha	231141.143900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6797	Other forest	2012	2012	3050	FAO TIER 1	kt	26.672400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6797	Other forest	2012	2012	3050	FAO TIER 1	kt	2.435300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6797	Other forest	2012	2012	3050	FAO TIER 1	kt	18705.502000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6797	Other forest	2013	2013	3050	FAO TIER 1	t	13162201.839500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6797	Other forest	2013	2013	3050	FAO TIER 1	ha	267017.677400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6797	Other forest	2013	2013	3050	FAO TIER 1	kt	30.273100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6797	Other forest	2013	2013	3050	FAO TIER 1	kt	2.764100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6797	Other forest	2013	2013	3050	FAO TIER 1	kt	21230.631600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6797	Other forest	2014	2014	3050	FAO TIER 1	t	12841412.247700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6797	Other forest	2014	2014	3050	FAO TIER 1	ha	257604.363800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6797	Other forest	2014	2014	3050	FAO TIER 1	kt	29.535200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6797	Other forest	2014	2014	3050	FAO TIER 1	kt	2.696700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6797	Other forest	2014	2014	3050	FAO TIER 1	kt	20713.198000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6797	Other forest	2015	2015	3050	FAO TIER 1	t	23869845.766600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6797	Other forest	2015	2015	3050	FAO TIER 1	ha	493530.556700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6797	Other forest	2015	2015	3050	FAO TIER 1	kt	54.900600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6797	Other forest	2015	2015	3050	FAO TIER 1	kt	5.012700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6797	Other forest	2015	2015	3050	FAO TIER 1	kt	38502.061200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6797	Other forest	2016	2016	3050	FAO TIER 1	t	12363596.931200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6797	Other forest	2016	2016	3050	FAO TIER 1	ha	246216.324000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6797	Other forest	2016	2016	3050	FAO TIER 1	kt	28.436300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6797	Other forest	2016	2016	3050	FAO TIER 1	kt	2.596400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6797	Other forest	2016	2016	3050	FAO TIER 1	kt	19942.481800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6797	Other forest	2017	2017	3050	FAO TIER 1	t	22693233.462800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6797	Other forest	2017	2017	3050	FAO TIER 1	ha	451527.989100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6797	Other forest	2017	2017	3050	FAO TIER 1	kt	52.194400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6797	Other forest	2017	2017	3050	FAO TIER 1	kt	4.765600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6797	Other forest	2017	2017	3050	FAO TIER 1	kt	36604.185600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6797	Other forest	2018	2018	3050	FAO TIER 1	t	21049620.224300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6797	Other forest	2018	2018	3050	FAO TIER 1	ha	418223.356100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6797	Other forest	2018	2018	3050	FAO TIER 1	kt	48.414100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6797	Other forest	2018	2018	3050	FAO TIER 1	kt	4.420400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6797	Other forest	2018	2018	3050	FAO TIER 1	kt	33953.037400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6797	Other forest	2019	2019	3050	FAO TIER 1	t	10492311.952400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6797	Other forest	2019	2019	3050	FAO TIER 1	ha	226831.015300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6797	Other forest	2019	2019	3050	FAO TIER 1	kt	24.132300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6797	Other forest	2019	2019	3050	FAO TIER 1	kt	2.203400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6797	Other forest	2019	2019	3050	FAO TIER 1	kt	16924.099200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6797	Other forest	2020	2020	3050	FAO TIER 1	t	45047928.862900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6797	Other forest	2020	2020	3050	FAO TIER 1	ha	893941.095400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6797	Other forest	2020	2020	3050	FAO TIER 1	kt	103.610200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6797	Other forest	2020	2020	3050	FAO TIER 1	kt	9.460100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6797	Other forest	2020	2020	3050	FAO TIER 1	kt	72662.309300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6797	Other forest	2021	2021	3050	FAO TIER 1	t	31197140.694500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6797	Other forest	2021	2021	3050	FAO TIER 1	ha	619410.044300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6797	Other forest	2021	2021	3050	FAO TIER 1	kt	71.753400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6797	Other forest	2021	2021	3050	FAO TIER 1	kt	6.551400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6797	Other forest	2021	2021	3050	FAO TIER 1	kt	50320.987900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6797	Other forest	2022	2022	3050	FAO TIER 1	t	16803621.478600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6797	Other forest	2022	2022	3050	FAO TIER 1	ha	340944.298500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6797	Other forest	2022	2022	3050	FAO TIER 1	kt	38.648300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6797	Other forest	2022	2022	3050	FAO TIER 1	kt	3.528800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6797	Other forest	2022	2022	3050	FAO TIER 1	kt	27104.241400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6797	Other forest	2023	2023	3050	FAO TIER 1	t	13405210.044800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6797	Other forest	2023	2023	3050	FAO TIER 1	ha	267882.260500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6797	Other forest	2023	2023	3050	FAO TIER 1	kt	30.832000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6797	Other forest	2023	2023	3050	FAO TIER 1	kt	2.815100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6797	Other forest	2023	2023	3050	FAO TIER 1	kt	21622.603800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6797	Other forest	2024	2024	3050	FAO TIER 1	t	15490731.464700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6797	Other forest	2024	2024	3050	FAO TIER 1	ha	314262.692400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6797	Other forest	2024	2024	3050	FAO TIER 1	kt	35.628700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6797	Other forest	2024	2024	3050	FAO TIER 1	kt	3.253100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6797	Other forest	2024	2024	3050	FAO TIER 1	kt	24986.549900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6791	Closed shrubland	1990	1990	3050	FAO TIER 1	t	1204373.855600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6791	Closed shrubland	1990	1990	3050	FAO TIER 1	ha	45107.634600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6791	Closed shrubland	1990	1990	3050	FAO TIER 1	kt	2.770100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6791	Closed shrubland	1990	1990	3050	FAO TIER 1	kt	0.252900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6791	Closed shrubland	1991	1991	3050	FAO TIER 1	t	1204373.855600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6791	Closed shrubland	1991	1991	3050	FAO TIER 1	ha	45107.634600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6791	Closed shrubland	1991	1991	3050	FAO TIER 1	kt	2.770100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6791	Closed shrubland	1991	1991	3050	FAO TIER 1	kt	0.252900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6791	Closed shrubland	1992	1992	3050	FAO TIER 1	t	1204373.855600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6791	Closed shrubland	1992	1992	3050	FAO TIER 1	ha	45107.634600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6791	Closed shrubland	1992	1992	3050	FAO TIER 1	kt	2.770100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6791	Closed shrubland	1992	1992	3050	FAO TIER 1	kt	0.252900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6791	Closed shrubland	1993	1993	3050	FAO TIER 1	t	1204373.855600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6791	Closed shrubland	1993	1993	3050	FAO TIER 1	ha	45107.634600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6791	Closed shrubland	1993	1993	3050	FAO TIER 1	kt	2.770100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6791	Closed shrubland	1993	1993	3050	FAO TIER 1	kt	0.252900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6791	Closed shrubland	1994	1994	3050	FAO TIER 1	t	1204373.855600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6791	Closed shrubland	1994	1994	3050	FAO TIER 1	ha	45107.634600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6791	Closed shrubland	1994	1994	3050	FAO TIER 1	kt	2.770100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6791	Closed shrubland	1994	1994	3050	FAO TIER 1	kt	0.252900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6791	Closed shrubland	1995	1995	3050	FAO TIER 1	t	1204373.855600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6791	Closed shrubland	1995	1995	3050	FAO TIER 1	ha	45107.634600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6791	Closed shrubland	1995	1995	3050	FAO TIER 1	kt	2.770100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6791	Closed shrubland	1995	1995	3050	FAO TIER 1	kt	0.252900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6791	Closed shrubland	1996	1996	3050	FAO TIER 1	t	3872692.032000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6791	Closed shrubland	1996	1996	3050	FAO TIER 1	ha	145044.641500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6791	Closed shrubland	1996	1996	3050	FAO TIER 1	kt	8.907200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6791	Closed shrubland	1996	1996	3050	FAO TIER 1	kt	0.813300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6791	Closed shrubland	1997	1997	3050	FAO TIER 1	t	1617711.780000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6791	Closed shrubland	1997	1997	3050	FAO TIER 1	ha	60588.454300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6791	Closed shrubland	1997	1997	3050	FAO TIER 1	kt	3.720700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6791	Closed shrubland	1997	1997	3050	FAO TIER 1	kt	0.339700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6791	Closed shrubland	1998	1998	3050	FAO TIER 1	t	2579944.321000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6791	Closed shrubland	1998	1998	3050	FAO TIER 1	ha	96627.125800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6791	Closed shrubland	1998	1998	3050	FAO TIER 1	kt	5.933900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6791	Closed shrubland	1998	1998	3050	FAO TIER 1	kt	0.541800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6791	Closed shrubland	1999	1999	3050	FAO TIER 1	t	2149885.062000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6791	Closed shrubland	1999	1999	3050	FAO TIER 1	ha	80520.037600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6791	Closed shrubland	1999	1999	3050	FAO TIER 1	kt	4.944700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6791	Closed shrubland	1999	1999	3050	FAO TIER 1	kt	0.451500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6791	Closed shrubland	2000	2000	3050	FAO TIER 1	t	3577959.949000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6791	Closed shrubland	2000	2000	3050	FAO TIER 1	ha	134005.987000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6791	Closed shrubland	2000	2000	3050	FAO TIER 1	kt	8.229300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6791	Closed shrubland	2000	2000	3050	FAO TIER 1	kt	0.751400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6791	Closed shrubland	2001	2001	3050	FAO TIER 1	t	281604.976000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6791	Closed shrubland	2001	2001	3050	FAO TIER 1	ha	10547.002800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6791	Closed shrubland	2001	2001	3050	FAO TIER 1	kt	0.647700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6791	Closed shrubland	2001	2001	3050	FAO TIER 1	kt	0.059100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6791	Closed shrubland	2002	2002	3050	FAO TIER 1	t	1277902.149200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6791	Closed shrubland	2002	2002	3050	FAO TIER 1	ha	47861.503700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6791	Closed shrubland	2002	2002	3050	FAO TIER 1	kt	2.939200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6791	Closed shrubland	2002	2002	3050	FAO TIER 1	kt	0.268400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6791	Closed shrubland	2003	2003	3050	FAO TIER 1	t	3159503.980700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6791	Closed shrubland	2003	2003	3050	FAO TIER 1	ha	118333.482400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6791	Closed shrubland	2003	2003	3050	FAO TIER 1	kt	7.266900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6791	Closed shrubland	2003	2003	3050	FAO TIER 1	kt	0.663500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6791	Closed shrubland	2004	2004	3050	FAO TIER 1	t	680235.306100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6791	Closed shrubland	2004	2004	3050	FAO TIER 1	ha	25476.977800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6791	Closed shrubland	2004	2004	3050	FAO TIER 1	kt	1.564500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6791	Closed shrubland	2004	2004	3050	FAO TIER 1	kt	0.142800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6791	Closed shrubland	2005	2005	3050	FAO TIER 1	t	431247.607000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6791	Closed shrubland	2005	2005	3050	FAO TIER 1	ha	16151.595800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6791	Closed shrubland	2005	2005	3050	FAO TIER 1	kt	0.991900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6791	Closed shrubland	2005	2005	3050	FAO TIER 1	kt	0.090600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6791	Closed shrubland	2006	2006	3050	FAO TIER 1	t	1002738.064900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6791	Closed shrubland	2006	2006	3050	FAO TIER 1	ha	37555.732800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6791	Closed shrubland	2006	2006	3050	FAO TIER 1	kt	2.306300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6791	Closed shrubland	2006	2006	3050	FAO TIER 1	kt	0.210600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6791	Closed shrubland	2007	2007	3050	FAO TIER 1	t	3803014.283100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6791	Closed shrubland	2007	2007	3050	FAO TIER 1	ha	142434.991900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6791	Closed shrubland	2007	2007	3050	FAO TIER 1	kt	8.746900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6791	Closed shrubland	2007	2007	3050	FAO TIER 1	kt	0.798600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6791	Closed shrubland	2008	2008	3050	FAO TIER 1	t	1137401.668700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6791	Closed shrubland	2008	2008	3050	FAO TIER 1	ha	42599.313400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6791	Closed shrubland	2008	2008	3050	FAO TIER 1	kt	2.616000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6791	Closed shrubland	2008	2008	3050	FAO TIER 1	kt	0.238900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6791	Closed shrubland	2009	2009	3050	FAO TIER 1	t	1224748.231600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6791	Closed shrubland	2009	2009	3050	FAO TIER 1	ha	45870.720300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6791	Closed shrubland	2009	2009	3050	FAO TIER 1	kt	2.816900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6791	Closed shrubland	2009	2009	3050	FAO TIER 1	kt	0.257200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6791	Closed shrubland	2010	2010	3050	FAO TIER 1	t	97963.747100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6791	Closed shrubland	2010	2010	3050	FAO TIER 1	ha	3669.054200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6791	Closed shrubland	2010	2010	3050	FAO TIER 1	kt	0.225300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6791	Closed shrubland	2010	2010	3050	FAO TIER 1	kt	0.020600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6791	Closed shrubland	2011	2011	3050	FAO TIER 1	t	341548.899700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6791	Closed shrubland	2011	2011	3050	FAO TIER 1	ha	12792.093600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6791	Closed shrubland	2011	2011	3050	FAO TIER 1	kt	0.785600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6791	Closed shrubland	2011	2011	3050	FAO TIER 1	kt	0.071700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6791	Closed shrubland	2012	2012	3050	FAO TIER 1	t	372108.941900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6791	Closed shrubland	2012	2012	3050	FAO TIER 1	ha	13936.664500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6791	Closed shrubland	2012	2012	3050	FAO TIER 1	kt	0.855900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6791	Closed shrubland	2012	2012	3050	FAO TIER 1	kt	0.078100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6791	Closed shrubland	2013	2013	3050	FAO TIER 1	t	380463.167800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6791	Closed shrubland	2013	2013	3050	FAO TIER 1	ha	14249.556800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6791	Closed shrubland	2013	2013	3050	FAO TIER 1	kt	0.875100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6791	Closed shrubland	2013	2013	3050	FAO TIER 1	kt	0.079900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6760	Savanna	2018	2018	3050	FAO TIER 1	ha	307600.673500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6791	Closed shrubland	2014	2014	3050	FAO TIER 1	t	246484.863500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6791	Closed shrubland	2014	2014	3050	FAO TIER 1	ha	9231.642800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6791	Closed shrubland	2014	2014	3050	FAO TIER 1	kt	0.566900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6791	Closed shrubland	2014	2014	3050	FAO TIER 1	kt	0.051800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6791	Closed shrubland	2015	2015	3050	FAO TIER 1	t	392871.574800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6791	Closed shrubland	2015	2015	3050	FAO TIER 1	ha	14714.291200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6791	Closed shrubland	2015	2015	3050	FAO TIER 1	kt	0.903600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6791	Closed shrubland	2015	2015	3050	FAO TIER 1	kt	0.082500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6791	Closed shrubland	2016	2016	3050	FAO TIER 1	t	668799.603100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6791	Closed shrubland	2016	2016	3050	FAO TIER 1	ha	25048.674300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6791	Closed shrubland	2016	2016	3050	FAO TIER 1	kt	1.538200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6791	Closed shrubland	2016	2016	3050	FAO TIER 1	kt	0.140400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6791	Closed shrubland	2017	2017	3050	FAO TIER 1	t	1418867.756700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6791	Closed shrubland	2017	2017	3050	FAO TIER 1	ha	53141.114500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6791	Closed shrubland	2017	2017	3050	FAO TIER 1	kt	3.263400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6791	Closed shrubland	2017	2017	3050	FAO TIER 1	kt	0.298000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6791	Closed shrubland	2018	2018	3050	FAO TIER 1	t	1170957.466000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6791	Closed shrubland	2018	2018	3050	FAO TIER 1	ha	43856.084900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6791	Closed shrubland	2018	2018	3050	FAO TIER 1	kt	2.693200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6791	Closed shrubland	2018	2018	3050	FAO TIER 1	kt	0.245900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6791	Closed shrubland	2019	2019	3050	FAO TIER 1	t	173672.185200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6791	Closed shrubland	2019	2019	3050	FAO TIER 1	ha	6504.576200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6791	Closed shrubland	2019	2019	3050	FAO TIER 1	kt	0.399400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6791	Closed shrubland	2019	2019	3050	FAO TIER 1	kt	0.036500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6791	Closed shrubland	2020	2020	3050	FAO TIER 1	t	1072602.041200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6791	Closed shrubland	2020	2020	3050	FAO TIER 1	ha	40172.361100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6791	Closed shrubland	2020	2020	3050	FAO TIER 1	kt	2.467000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6791	Closed shrubland	2020	2020	3050	FAO TIER 1	kt	0.225200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6791	Closed shrubland	2021	2021	3050	FAO TIER 1	t	377794.657200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6791	Closed shrubland	2021	2021	3050	FAO TIER 1	ha	14149.612600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6791	Closed shrubland	2021	2021	3050	FAO TIER 1	kt	0.868900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6791	Closed shrubland	2021	2021	3050	FAO TIER 1	kt	0.079300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6791	Closed shrubland	2022	2022	3050	FAO TIER 1	t	816648.962800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6791	Closed shrubland	2022	2022	3050	FAO TIER 1	ha	30586.103500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6791	Closed shrubland	2022	2022	3050	FAO TIER 1	kt	1.878300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6791	Closed shrubland	2022	2022	3050	FAO TIER 1	kt	0.171500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6791	Closed shrubland	2023	2023	3050	FAO TIER 1	t	113458.691800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6791	Closed shrubland	2023	2023	3050	FAO TIER 1	ha	4249.389200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6791	Closed shrubland	2023	2023	3050	FAO TIER 1	kt	0.261000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6791	Closed shrubland	2023	2023	3050	FAO TIER 1	kt	0.023800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6791	Closed shrubland	2024	2024	3050	FAO TIER 1	t	486009.843200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6791	Closed shrubland	2024	2024	3050	FAO TIER 1	ha	18202.615800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6791	Closed shrubland	2024	2024	3050	FAO TIER 1	kt	1.117800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6791	Closed shrubland	2024	2024	3050	FAO TIER 1	kt	0.102100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6794	Grassland	1990	1990	3050	FAO TIER 1	t	4916452.027600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6794	Grassland	1990	1990	3050	FAO TIER 1	ha	1183180.215700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6794	Grassland	1990	1990	3050	FAO TIER 1	kt	11.307800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6794	Grassland	1990	1990	3050	FAO TIER 1	kt	1.032500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6794	Grassland	1991	1991	3050	FAO TIER 1	t	4916452.027600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6794	Grassland	1991	1991	3050	FAO TIER 1	ha	1183180.215700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6794	Grassland	1991	1991	3050	FAO TIER 1	kt	11.307800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6794	Grassland	1991	1991	3050	FAO TIER 1	kt	1.032500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6794	Grassland	1992	1992	3050	FAO TIER 1	t	4916452.027600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6794	Grassland	1992	1992	3050	FAO TIER 1	ha	1183180.215700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6794	Grassland	1992	1992	3050	FAO TIER 1	kt	11.307800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6794	Grassland	1992	1992	3050	FAO TIER 1	kt	1.032500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6794	Grassland	1993	1993	3050	FAO TIER 1	t	4916452.027600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6794	Grassland	1993	1993	3050	FAO TIER 1	ha	1183180.215700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6794	Grassland	1993	1993	3050	FAO TIER 1	kt	11.307800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6794	Grassland	1993	1993	3050	FAO TIER 1	kt	1.032500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6794	Grassland	1994	1994	3050	FAO TIER 1	t	4916452.027600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6794	Grassland	1994	1994	3050	FAO TIER 1	ha	1183180.215700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6794	Grassland	1994	1994	3050	FAO TIER 1	kt	11.307800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6794	Grassland	1994	1994	3050	FAO TIER 1	kt	1.032500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6794	Grassland	1995	1995	3050	FAO TIER 1	t	4916452.027600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6794	Grassland	1995	1995	3050	FAO TIER 1	ha	1183180.215700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6794	Grassland	1995	1995	3050	FAO TIER 1	kt	11.307800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6794	Grassland	1995	1995	3050	FAO TIER 1	kt	1.032500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6794	Grassland	1996	1996	3050	FAO TIER 1	t	3632153.875000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6794	Grassland	1996	1996	3050	FAO TIER 1	ha	877363.297900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6794	Grassland	1996	1996	3050	FAO TIER 1	kt	8.354000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6794	Grassland	1996	1996	3050	FAO TIER 1	kt	0.762800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6794	Grassland	1997	1997	3050	FAO TIER 1	t	1326865.285000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6794	Grassland	1997	1997	3050	FAO TIER 1	ha	317790.257300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6794	Grassland	1997	1997	3050	FAO TIER 1	kt	3.051800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6794	Grassland	1997	1997	3050	FAO TIER 1	kt	0.278600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6794	Grassland	1998	1998	3050	FAO TIER 1	t	2677016.218000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6794	Grassland	1998	1998	3050	FAO TIER 1	ha	640468.987800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6794	Grassland	1998	1998	3050	FAO TIER 1	kt	6.157100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6794	Grassland	1998	1998	3050	FAO TIER 1	kt	0.562200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6794	Grassland	1999	1999	3050	FAO TIER 1	t	2571081.069000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6794	Grassland	1999	1999	3050	FAO TIER 1	ha	614150.459300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6794	Grassland	1999	1999	3050	FAO TIER 1	kt	5.913500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6794	Grassland	1999	1999	3050	FAO TIER 1	kt	0.539900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6794	Grassland	2000	2000	3050	FAO TIER 1	t	3494886.810000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6794	Grassland	2000	2000	3050	FAO TIER 1	ha	842948.485400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6794	Grassland	2000	2000	3050	FAO TIER 1	kt	8.038200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6794	Grassland	2000	2000	3050	FAO TIER 1	kt	0.733900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6794	Grassland	2001	2001	3050	FAO TIER 1	t	2412355.078200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6794	Grassland	2001	2001	3050	FAO TIER 1	ha	584577.014400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6794	Grassland	2001	2001	3050	FAO TIER 1	kt	5.548400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6794	Grassland	2001	2001	3050	FAO TIER 1	kt	0.506600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6794	Grassland	2002	2002	3050	FAO TIER 1	t	3487783.383600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6794	Grassland	2002	2002	3050	FAO TIER 1	ha	845249.307700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6794	Grassland	2002	2002	3050	FAO TIER 1	kt	8.021900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6794	Grassland	2002	2002	3050	FAO TIER 1	kt	0.732400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6794	Grassland	2003	2003	3050	FAO TIER 1	t	3892441.026500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6794	Grassland	2003	2003	3050	FAO TIER 1	ha	941565.290600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6794	Grassland	2003	2003	3050	FAO TIER 1	kt	8.952600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6794	Grassland	2003	2003	3050	FAO TIER 1	kt	0.817400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6794	Grassland	2004	2004	3050	FAO TIER 1	t	1927761.930700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6794	Grassland	2004	2004	3050	FAO TIER 1	ha	457360.392700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6794	Grassland	2004	2004	3050	FAO TIER 1	kt	4.433900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6794	Grassland	2004	2004	3050	FAO TIER 1	kt	0.404800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6794	Grassland	2005	2005	3050	FAO TIER 1	t	5196879.719600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6794	Grassland	2005	2005	3050	FAO TIER 1	ha	1237899.890300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6794	Grassland	2005	2005	3050	FAO TIER 1	kt	11.952800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6794	Grassland	2005	2005	3050	FAO TIER 1	kt	1.091300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6794	Grassland	2006	2006	3050	FAO TIER 1	t	8523304.751000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6794	Grassland	2006	2006	3050	FAO TIER 1	ha	2065694.372700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6794	Grassland	2006	2006	3050	FAO TIER 1	kt	19.603600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6794	Grassland	2006	2006	3050	FAO TIER 1	kt	1.789900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6794	Grassland	2007	2007	3050	FAO TIER 1	t	6224696.015200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6794	Grassland	2007	2007	3050	FAO TIER 1	ha	1504784.764100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6794	Grassland	2007	2007	3050	FAO TIER 1	kt	14.316800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6794	Grassland	2007	2007	3050	FAO TIER 1	kt	1.307200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6794	Grassland	2008	2008	3050	FAO TIER 1	t	5135987.195400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6794	Grassland	2008	2008	3050	FAO TIER 1	ha	1211618.404900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6794	Grassland	2008	2008	3050	FAO TIER 1	kt	11.812800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6794	Grassland	2008	2008	3050	FAO TIER 1	kt	1.078600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6794	Grassland	2009	2009	3050	FAO TIER 1	t	4687543.178200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6794	Grassland	2009	2009	3050	FAO TIER 1	ha	1126908.874600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6794	Grassland	2009	2009	3050	FAO TIER 1	kt	10.781300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6794	Grassland	2009	2009	3050	FAO TIER 1	kt	0.984400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6794	Grassland	2010	2010	3050	FAO TIER 1	t	3024579.232800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6794	Grassland	2010	2010	3050	FAO TIER 1	ha	727256.547200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6794	Grassland	2010	2010	3050	FAO TIER 1	kt	6.956500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6794	Grassland	2010	2010	3050	FAO TIER 1	kt	0.635200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6794	Grassland	2011	2011	3050	FAO TIER 1	t	8807583.337500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6794	Grassland	2011	2011	3050	FAO TIER 1	ha	2104804.452900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6794	Grassland	2011	2011	3050	FAO TIER 1	kt	20.257400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6794	Grassland	2011	2011	3050	FAO TIER 1	kt	1.849600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6794	Grassland	2012	2012	3050	FAO TIER 1	t	8975225.555200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6794	Grassland	2012	2012	3050	FAO TIER 1	ha	2181165.061300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6794	Grassland	2012	2012	3050	FAO TIER 1	kt	20.643000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6794	Grassland	2012	2012	3050	FAO TIER 1	kt	1.884800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6794	Grassland	2013	2013	3050	FAO TIER 1	t	2596900.331200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6794	Grassland	2013	2013	3050	FAO TIER 1	ha	622150.075500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6794	Grassland	2013	2013	3050	FAO TIER 1	kt	5.972900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6794	Grassland	2013	2013	3050	FAO TIER 1	kt	0.545300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6794	Grassland	2014	2014	3050	FAO TIER 1	t	4967584.740600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6794	Grassland	2014	2014	3050	FAO TIER 1	ha	1199037.491000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6794	Grassland	2014	2014	3050	FAO TIER 1	kt	11.425400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6794	Grassland	2014	2014	3050	FAO TIER 1	kt	1.043200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6794	Grassland	2015	2015	3050	FAO TIER 1	t	3538582.185200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6794	Grassland	2015	2015	3050	FAO TIER 1	ha	850671.214300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6794	Grassland	2015	2015	3050	FAO TIER 1	kt	8.138700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6794	Grassland	2015	2015	3050	FAO TIER 1	kt	0.743100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6794	Grassland	2016	2016	3050	FAO TIER 1	t	6021659.033100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6794	Grassland	2016	2016	3050	FAO TIER 1	ha	1454267.174600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6794	Grassland	2016	2016	3050	FAO TIER 1	kt	13.849800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6794	Grassland	2016	2016	3050	FAO TIER 1	kt	1.264500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6794	Grassland	2017	2017	3050	FAO TIER 1	t	7921784.373300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6794	Grassland	2017	2017	3050	FAO TIER 1	ha	1910690.939600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6794	Grassland	2017	2017	3050	FAO TIER 1	kt	18.220100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6794	Grassland	2017	2017	3050	FAO TIER 1	kt	1.663600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6794	Grassland	2018	2018	3050	FAO TIER 1	t	7732789.849900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6794	Grassland	2018	2018	3050	FAO TIER 1	ha	1872100.451400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6794	Grassland	2018	2018	3050	FAO TIER 1	kt	17.785400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6794	Grassland	2018	2018	3050	FAO TIER 1	kt	1.623900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6794	Grassland	2019	2019	3050	FAO TIER 1	t	3642132.403100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6794	Grassland	2019	2019	3050	FAO TIER 1	ha	872743.133000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6794	Grassland	2019	2019	3050	FAO TIER 1	kt	8.376900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6794	Grassland	2019	2019	3050	FAO TIER 1	kt	0.764800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6794	Grassland	2020	2020	3050	FAO TIER 1	t	8697688.184500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6794	Grassland	2020	2020	3050	FAO TIER 1	ha	2097837.768100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6794	Grassland	2020	2020	3050	FAO TIER 1	kt	20.004700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6794	Grassland	2020	2020	3050	FAO TIER 1	kt	1.826500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6794	Grassland	2021	2021	3050	FAO TIER 1	t	5268952.344400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6794	Grassland	2021	2021	3050	FAO TIER 1	ha	1264792.811800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6794	Grassland	2021	2021	3050	FAO TIER 1	kt	12.118600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6794	Grassland	2021	2021	3050	FAO TIER 1	kt	1.106500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6794	Grassland	2022	2022	3050	FAO TIER 1	t	5277270.733300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6794	Grassland	2022	2022	3050	FAO TIER 1	ha	1249878.191100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6794	Grassland	2022	2022	3050	FAO TIER 1	kt	12.137700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6794	Grassland	2022	2022	3050	FAO TIER 1	kt	1.108200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6794	Grassland	2023	2023	3050	FAO TIER 1	t	2428005.688900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6794	Grassland	2023	2023	3050	FAO TIER 1	ha	578658.077900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6794	Grassland	2023	2023	3050	FAO TIER 1	kt	5.584400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6794	Grassland	2023	2023	3050	FAO TIER 1	kt	0.509900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6794	Grassland	2024	2024	3050	FAO TIER 1	t	8485615.270600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6794	Grassland	2024	2024	3050	FAO TIER 1	ha	2057793.067100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6794	Grassland	2024	2024	3050	FAO TIER 1	kt	19.516900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6794	Grassland	2024	2024	3050	FAO TIER 1	kt	1.782000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6792	Open shrubland	1990	1990	3050	FAO TIER 1	t	2139022.548500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6792	Open shrubland	1990	1990	3050	FAO TIER 1	ha	149581.995800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6792	Open shrubland	1990	1990	3050	FAO TIER 1	kt	4.919800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6792	Open shrubland	1990	1990	3050	FAO TIER 1	kt	0.449200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6792	Open shrubland	1991	1991	3050	FAO TIER 1	t	2139022.548500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6792	Open shrubland	1991	1991	3050	FAO TIER 1	ha	149581.995800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6792	Open shrubland	1991	1991	3050	FAO TIER 1	kt	4.919800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6792	Open shrubland	1991	1991	3050	FAO TIER 1	kt	0.449200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6792	Open shrubland	1992	1992	3050	FAO TIER 1	t	2139022.548500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6792	Open shrubland	1992	1992	3050	FAO TIER 1	ha	149581.995800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6792	Open shrubland	1992	1992	3050	FAO TIER 1	kt	4.919800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6792	Open shrubland	1992	1992	3050	FAO TIER 1	kt	0.449200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6792	Open shrubland	1993	1993	3050	FAO TIER 1	t	2139022.548500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6792	Open shrubland	1993	1993	3050	FAO TIER 1	ha	149581.995800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6792	Open shrubland	1993	1993	3050	FAO TIER 1	kt	4.919800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6792	Open shrubland	1993	1993	3050	FAO TIER 1	kt	0.449200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6792	Open shrubland	1994	1994	3050	FAO TIER 1	t	2139022.548500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6792	Open shrubland	1994	1994	3050	FAO TIER 1	ha	149581.995800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6792	Open shrubland	1994	1994	3050	FAO TIER 1	kt	4.919800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6792	Open shrubland	1994	1994	3050	FAO TIER 1	kt	0.449200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6792	Open shrubland	1995	1995	3050	FAO TIER 1	t	2139022.548500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6792	Open shrubland	1995	1995	3050	FAO TIER 1	ha	149581.995800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6792	Open shrubland	1995	1995	3050	FAO TIER 1	kt	4.919800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6792	Open shrubland	1995	1995	3050	FAO TIER 1	kt	0.449200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6792	Open shrubland	1996	1996	3050	FAO TIER 1	t	5051015.678000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6792	Open shrubland	1996	1996	3050	FAO TIER 1	ha	353217.874300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6792	Open shrubland	1996	1996	3050	FAO TIER 1	kt	11.617300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6792	Open shrubland	1996	1996	3050	FAO TIER 1	kt	1.060700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6792	Open shrubland	1997	1997	3050	FAO TIER 1	t	2523731.917000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6792	Open shrubland	1997	1997	3050	FAO TIER 1	ha	176484.746500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6792	Open shrubland	1997	1997	3050	FAO TIER 1	kt	5.804600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6792	Open shrubland	1997	1997	3050	FAO TIER 1	kt	0.530000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6792	Open shrubland	1998	1998	3050	FAO TIER 1	t	3478308.481000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6792	Open shrubland	1998	1998	3050	FAO TIER 1	ha	243238.352000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6792	Open shrubland	1998	1998	3050	FAO TIER 1	kt	8.000100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6792	Open shrubland	1998	1998	3050	FAO TIER 1	kt	0.730400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6792	Open shrubland	1999	1999	3050	FAO TIER 1	t	4468111.727000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6792	Open shrubland	1999	1999	3050	FAO TIER 1	ha	312455.361700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6792	Open shrubland	1999	1999	3050	FAO TIER 1	kt	10.276700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6792	Open shrubland	1999	1999	3050	FAO TIER 1	kt	0.938300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6792	Open shrubland	2000	2000	3050	FAO TIER 1	t	3109522.877000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6792	Open shrubland	2000	2000	3050	FAO TIER 1	ha	217449.149600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6792	Open shrubland	2000	2000	3050	FAO TIER 1	kt	7.151900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6792	Open shrubland	2000	2000	3050	FAO TIER 1	kt	0.653000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6792	Open shrubland	2001	2001	3050	FAO TIER 1	t	174708.956000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6792	Open shrubland	2001	2001	3050	FAO TIER 1	ha	12217.409500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6792	Open shrubland	2001	2001	3050	FAO TIER 1	kt	0.401800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6792	Open shrubland	2001	2001	3050	FAO TIER 1	kt	0.036700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6792	Open shrubland	2002	2002	3050	FAO TIER 1	t	2507268.585000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6792	Open shrubland	2002	2002	3050	FAO TIER 1	ha	175333.467500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6792	Open shrubland	2002	2002	3050	FAO TIER 1	kt	5.766700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6792	Open shrubland	2002	2002	3050	FAO TIER 1	kt	0.526500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6792	Open shrubland	2003	2003	3050	FAO TIER 1	t	842318.578000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6792	Open shrubland	2003	2003	3050	FAO TIER 1	ha	58903.397100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6792	Open shrubland	2003	2003	3050	FAO TIER 1	kt	1.937300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6792	Open shrubland	2003	2003	3050	FAO TIER 1	kt	0.176900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6792	Open shrubland	2004	2004	3050	FAO TIER 1	t	3501589.305500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6792	Open shrubland	2004	2004	3050	FAO TIER 1	ha	244866.385000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6792	Open shrubland	2004	2004	3050	FAO TIER 1	kt	8.053700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6792	Open shrubland	2004	2004	3050	FAO TIER 1	kt	0.735300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6792	Open shrubland	2005	2005	3050	FAO TIER 1	t	8106460.893700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6792	Open shrubland	2005	2005	3050	FAO TIER 1	ha	566885.377200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6792	Open shrubland	2005	2005	3050	FAO TIER 1	kt	18.644900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6792	Open shrubland	2005	2005	3050	FAO TIER 1	kt	1.702400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6792	Open shrubland	2006	2006	3050	FAO TIER 1	t	1524119.005600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6792	Open shrubland	2006	2006	3050	FAO TIER 1	ha	106581.748600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6792	Open shrubland	2006	2006	3050	FAO TIER 1	kt	3.505500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6792	Open shrubland	2006	2006	3050	FAO TIER 1	kt	0.320100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6792	Open shrubland	2007	2007	3050	FAO TIER 1	t	1927955.057300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6792	Open shrubland	2007	2007	3050	FAO TIER 1	ha	134822.032000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6792	Open shrubland	2007	2007	3050	FAO TIER 1	kt	4.434300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6792	Open shrubland	2007	2007	3050	FAO TIER 1	kt	0.404900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6792	Open shrubland	2008	2008	3050	FAO TIER 1	t	1012230.223700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6792	Open shrubland	2008	2008	3050	FAO TIER 1	ha	70785.330300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6792	Open shrubland	2008	2008	3050	FAO TIER 1	kt	2.328100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6792	Open shrubland	2008	2008	3050	FAO TIER 1	kt	0.212600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6792	Open shrubland	2009	2009	3050	FAO TIER 1	t	1007519.778800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6792	Open shrubland	2009	2009	3050	FAO TIER 1	ha	70455.928600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6792	Open shrubland	2009	2009	3050	FAO TIER 1	kt	2.317300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6792	Open shrubland	2009	2009	3050	FAO TIER 1	kt	0.211600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6792	Open shrubland	2010	2010	3050	FAO TIER 1	t	1005538.962000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6792	Open shrubland	2010	2010	3050	FAO TIER 1	ha	70317.409900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6792	Open shrubland	2010	2010	3050	FAO TIER 1	kt	2.312700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6792	Open shrubland	2010	2010	3050	FAO TIER 1	kt	0.211200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6792	Open shrubland	2011	2011	3050	FAO TIER 1	t	4816433.743900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6792	Open shrubland	2011	2011	3050	FAO TIER 1	ha	336813.548500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6792	Open shrubland	2011	2011	3050	FAO TIER 1	kt	11.077800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6792	Open shrubland	2011	2011	3050	FAO TIER 1	kt	1.011500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6792	Open shrubland	2012	2012	3050	FAO TIER 1	t	1055220.790700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6792	Open shrubland	2012	2012	3050	FAO TIER 1	ha	73791.663700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6792	Open shrubland	2012	2012	3050	FAO TIER 1	kt	2.427000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6792	Open shrubland	2012	2012	3050	FAO TIER 1	kt	0.221600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6792	Open shrubland	2013	2013	3050	FAO TIER 1	t	644072.700600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6792	Open shrubland	2013	2013	3050	FAO TIER 1	ha	45040.049000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6792	Open shrubland	2013	2013	3050	FAO TIER 1	kt	1.481400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6792	Open shrubland	2013	2013	3050	FAO TIER 1	kt	0.135300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6792	Open shrubland	2014	2014	3050	FAO TIER 1	t	199148.657900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6792	Open shrubland	2014	2014	3050	FAO TIER 1	ha	13926.479600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6792	Open shrubland	2014	2014	3050	FAO TIER 1	kt	0.458000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6792	Open shrubland	2014	2014	3050	FAO TIER 1	kt	0.041800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6792	Open shrubland	2015	2015	3050	FAO TIER 1	t	3049219.627300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6792	Open shrubland	2015	2015	3050	FAO TIER 1	ha	213232.141800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6792	Open shrubland	2015	2015	3050	FAO TIER 1	kt	7.013200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6792	Open shrubland	2015	2015	3050	FAO TIER 1	kt	0.640300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6792	Open shrubland	2016	2016	3050	FAO TIER 1	t	720420.509200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6792	Open shrubland	2016	2016	3050	FAO TIER 1	ha	50379.056600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6792	Open shrubland	2016	2016	3050	FAO TIER 1	kt	1.657000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6792	Open shrubland	2016	2016	3050	FAO TIER 1	kt	0.151300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6792	Open shrubland	2017	2017	3050	FAO TIER 1	t	1293843.018600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6792	Open shrubland	2017	2017	3050	FAO TIER 1	ha	90478.532800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6792	Open shrubland	2017	2017	3050	FAO TIER 1	kt	2.975800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6792	Open shrubland	2017	2017	3050	FAO TIER 1	kt	0.271700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6792	Open shrubland	2018	2018	3050	FAO TIER 1	t	702979.532300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6792	Open shrubland	2018	2018	3050	FAO TIER 1	ha	49159.407900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6792	Open shrubland	2018	2018	3050	FAO TIER 1	kt	1.616900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6792	Open shrubland	2018	2018	3050	FAO TIER 1	kt	0.147600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6792	Open shrubland	2019	2019	3050	FAO TIER 1	t	1280112.861500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6792	Open shrubland	2019	2019	3050	FAO TIER 1	ha	89518.381900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6792	Open shrubland	2019	2019	3050	FAO TIER 1	kt	2.944300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6792	Open shrubland	2019	2019	3050	FAO TIER 1	kt	0.268800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6792	Open shrubland	2020	2020	3050	FAO TIER 1	t	2907020.555800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6792	Open shrubland	2020	2020	3050	FAO TIER 1	ha	203288.150800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6792	Open shrubland	2020	2020	3050	FAO TIER 1	kt	6.686100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6792	Open shrubland	2020	2020	3050	FAO TIER 1	kt	0.610500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6792	Open shrubland	2021	2021	3050	FAO TIER 1	t	1245528.709500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6792	Open shrubland	2021	2021	3050	FAO TIER 1	ha	87099.909800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6792	Open shrubland	2021	2021	3050	FAO TIER 1	kt	2.864700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6792	Open shrubland	2021	2021	3050	FAO TIER 1	kt	0.261600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6792	Open shrubland	2022	2022	3050	FAO TIER 1	t	2226197.280900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6792	Open shrubland	2022	2022	3050	FAO TIER 1	ha	155678.131500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6792	Open shrubland	2022	2022	3050	FAO TIER 1	kt	5.120300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6792	Open shrubland	2022	2022	3050	FAO TIER 1	kt	0.467500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6792	Open shrubland	2023	2023	3050	FAO TIER 1	t	785413.380000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6792	Open shrubland	2023	2023	3050	FAO TIER 1	ha	54924.012600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6792	Open shrubland	2023	2023	3050	FAO TIER 1	kt	1.806500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6792	Open shrubland	2023	2023	3050	FAO TIER 1	kt	0.164900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6792	Open shrubland	2024	2024	3050	FAO TIER 1	t	865642.513400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6792	Open shrubland	2024	2024	3050	FAO TIER 1	ha	60534.441500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6792	Open shrubland	2024	2024	3050	FAO TIER 1	kt	1.991000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6792	Open shrubland	2024	2024	3050	FAO TIER 1	kt	0.181800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6760	Savanna	1990	1990	3050	FAO TIER 1	t	1457486.881600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6760	Savanna	1990	1990	3050	FAO TIER 1	ha	292555.612800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6760	Savanna	1990	1990	3050	FAO TIER 1	kt	3.352200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6760	Savanna	1990	1990	3050	FAO TIER 1	kt	0.306100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6760	Savanna	1991	1991	3050	FAO TIER 1	t	1457486.881600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6760	Savanna	1991	1991	3050	FAO TIER 1	ha	292555.612800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6760	Savanna	1991	1991	3050	FAO TIER 1	kt	3.352200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6760	Savanna	1991	1991	3050	FAO TIER 1	kt	0.306100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6760	Savanna	1992	1992	3050	FAO TIER 1	t	1457486.881600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6760	Savanna	1992	1992	3050	FAO TIER 1	ha	292555.612800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6760	Savanna	1992	1992	3050	FAO TIER 1	kt	3.352200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6760	Savanna	1992	1992	3050	FAO TIER 1	kt	0.306100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6760	Savanna	1993	1993	3050	FAO TIER 1	t	1457486.881600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6760	Savanna	1993	1993	3050	FAO TIER 1	ha	292555.612800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6760	Savanna	1993	1993	3050	FAO TIER 1	kt	3.352200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6760	Savanna	1993	1993	3050	FAO TIER 1	kt	0.306100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6760	Savanna	1994	1994	3050	FAO TIER 1	t	1457486.881600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6760	Savanna	1994	1994	3050	FAO TIER 1	ha	292555.612800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6760	Savanna	1994	1994	3050	FAO TIER 1	kt	3.352200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6760	Savanna	1994	1994	3050	FAO TIER 1	kt	0.306100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6760	Savanna	1995	1995	3050	FAO TIER 1	t	1457486.881600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6760	Savanna	1995	1995	3050	FAO TIER 1	ha	292555.612800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6760	Savanna	1995	1995	3050	FAO TIER 1	kt	3.352200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6760	Savanna	1995	1995	3050	FAO TIER 1	kt	0.306100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6760	Savanna	1996	1996	3050	FAO TIER 1	t	51909.614500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6760	Savanna	1996	1996	3050	FAO TIER 1	ha	11328.983000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6760	Savanna	1996	1996	3050	FAO TIER 1	kt	0.119400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6760	Savanna	1996	1996	3050	FAO TIER 1	kt	0.010900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6760	Savanna	1997	1997	3050	FAO TIER 1	t	41159.698000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6760	Savanna	1997	1997	3050	FAO TIER 1	ha	8751.312700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6760	Savanna	1997	1997	3050	FAO TIER 1	kt	0.094700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6760	Savanna	1997	1997	3050	FAO TIER 1	kt	0.008600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6760	Savanna	1998	1998	3050	FAO TIER 1	t	177142.206700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6760	Savanna	1998	1998	3050	FAO TIER 1	ha	30599.347300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6760	Savanna	1998	1998	3050	FAO TIER 1	kt	0.407400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6760	Savanna	1998	1998	3050	FAO TIER 1	kt	0.037200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6760	Savanna	1999	1999	3050	FAO TIER 1	t	116068.456000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6760	Savanna	1999	1999	3050	FAO TIER 1	ha	21236.877700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6760	Savanna	1999	1999	3050	FAO TIER 1	kt	0.267000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6760	Savanna	1999	1999	3050	FAO TIER 1	kt	0.024400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6760	Savanna	2000	2000	3050	FAO TIER 1	t	139409.584400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6760	Savanna	2000	2000	3050	FAO TIER 1	ha	26999.660300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6760	Savanna	2000	2000	3050	FAO TIER 1	kt	0.320600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6760	Savanna	2000	2000	3050	FAO TIER 1	kt	0.029300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6760	Savanna	2001	2001	3050	FAO TIER 1	t	515707.106900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6760	Savanna	2001	2001	3050	FAO TIER 1	ha	81247.123300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6760	Savanna	2001	2001	3050	FAO TIER 1	kt	1.186100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6760	Savanna	2001	2001	3050	FAO TIER 1	kt	0.108300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6760	Savanna	2002	2002	3050	FAO TIER 1	t	1820889.237400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6760	Savanna	2002	2002	3050	FAO TIER 1	ha	408281.240800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6760	Savanna	2002	2002	3050	FAO TIER 1	kt	4.188000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6760	Savanna	2002	2002	3050	FAO TIER 1	kt	0.382400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6760	Savanna	2003	2003	3050	FAO TIER 1	t	1276800.579600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6760	Savanna	2003	2003	3050	FAO TIER 1	ha	244785.716700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6760	Savanna	2003	2003	3050	FAO TIER 1	kt	2.936600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6760	Savanna	2003	2003	3050	FAO TIER 1	kt	0.268100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6760	Savanna	2004	2004	3050	FAO TIER 1	t	4359649.593900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6760	Savanna	2004	2004	3050	FAO TIER 1	ha	981572.303900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6760	Savanna	2004	2004	3050	FAO TIER 1	kt	10.027200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6760	Savanna	2004	2004	3050	FAO TIER 1	kt	0.915500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6760	Savanna	2005	2005	3050	FAO TIER 1	t	3729072.644200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6760	Savanna	2005	2005	3050	FAO TIER 1	ha	810754.086000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6760	Savanna	2005	2005	3050	FAO TIER 1	kt	8.576900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6760	Savanna	2005	2005	3050	FAO TIER 1	kt	0.783100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6760	Savanna	2006	2006	3050	FAO TIER 1	t	1603055.096200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6760	Savanna	2006	2006	3050	FAO TIER 1	ha	276932.497300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6760	Savanna	2006	2006	3050	FAO TIER 1	kt	3.687000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6760	Savanna	2006	2006	3050	FAO TIER 1	kt	0.336600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6760	Savanna	2007	2007	3050	FAO TIER 1	t	1883201.170200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6760	Savanna	2007	2007	3050	FAO TIER 1	ha	335895.646200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6760	Savanna	2007	2007	3050	FAO TIER 1	kt	4.331400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6760	Savanna	2007	2007	3050	FAO TIER 1	kt	0.395500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6760	Savanna	2008	2008	3050	FAO TIER 1	t	1036237.074200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6760	Savanna	2008	2008	3050	FAO TIER 1	ha	175699.493300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6760	Savanna	2008	2008	3050	FAO TIER 1	kt	2.383300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6760	Savanna	2008	2008	3050	FAO TIER 1	kt	0.217600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6760	Savanna	2009	2009	3050	FAO TIER 1	t	1460118.634100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6760	Savanna	2009	2009	3050	FAO TIER 1	ha	296990.645100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6760	Savanna	2009	2009	3050	FAO TIER 1	kt	3.358300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6760	Savanna	2009	2009	3050	FAO TIER 1	kt	0.306600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6760	Savanna	2010	2010	3050	FAO TIER 1	t	1276224.206500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6760	Savanna	2010	2010	3050	FAO TIER 1	ha	212867.785100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6760	Savanna	2010	2010	3050	FAO TIER 1	kt	2.935300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6760	Savanna	2010	2010	3050	FAO TIER 1	kt	0.268000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6760	Savanna	2011	2011	3050	FAO TIER 1	t	1682102.270200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6760	Savanna	2011	2011	3050	FAO TIER 1	ha	306366.105100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6760	Savanna	2011	2011	3050	FAO TIER 1	kt	3.868800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6760	Savanna	2011	2011	3050	FAO TIER 1	kt	0.353200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6760	Savanna	2012	2012	3050	FAO TIER 1	t	1669229.912500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6760	Savanna	2012	2012	3050	FAO TIER 1	ha	324660.662200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6760	Savanna	2012	2012	3050	FAO TIER 1	kt	3.839200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6760	Savanna	2012	2012	3050	FAO TIER 1	kt	0.350500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6760	Savanna	2013	2013	3050	FAO TIER 1	t	1467701.860200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6760	Savanna	2013	2013	3050	FAO TIER 1	ha	281252.540600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6760	Savanna	2013	2013	3050	FAO TIER 1	kt	3.375700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6760	Savanna	2013	2013	3050	FAO TIER 1	kt	0.308200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6760	Savanna	2014	2014	3050	FAO TIER 1	t	1190201.216300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6760	Savanna	2014	2014	3050	FAO TIER 1	ha	199274.374500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6760	Savanna	2014	2014	3050	FAO TIER 1	kt	2.737500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6760	Savanna	2014	2014	3050	FAO TIER 1	kt	0.249900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6760	Savanna	2015	2015	3050	FAO TIER 1	t	2554742.211100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6760	Savanna	2015	2015	3050	FAO TIER 1	ha	551162.271500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6760	Savanna	2015	2015	3050	FAO TIER 1	kt	5.875900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6760	Savanna	2015	2015	3050	FAO TIER 1	kt	0.536500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6760	Savanna	2016	2016	3050	FAO TIER 1	t	1290338.379700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6760	Savanna	2016	2016	3050	FAO TIER 1	ha	255834.645500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6760	Savanna	2016	2016	3050	FAO TIER 1	kt	2.967800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6760	Savanna	2016	2016	3050	FAO TIER 1	kt	0.271000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6760	Savanna	2017	2017	3050	FAO TIER 1	t	1777228.254200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6760	Savanna	2017	2017	3050	FAO TIER 1	ha	342771.637400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6760	Savanna	2017	2017	3050	FAO TIER 1	kt	4.087600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6760	Savanna	2017	2017	3050	FAO TIER 1	kt	0.373200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6760	Savanna	2018	2018	3050	FAO TIER 1	t	1506344.527300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6760	Savanna	2018	2018	3050	FAO TIER 1	kt	3.464600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6760	Savanna	2018	2018	3050	FAO TIER 1	kt	0.316300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6760	Savanna	2019	2019	3050	FAO TIER 1	t	1543870.194700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6760	Savanna	2019	2019	3050	FAO TIER 1	ha	319278.940100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6760	Savanna	2019	2019	3050	FAO TIER 1	kt	3.550900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6760	Savanna	2019	2019	3050	FAO TIER 1	kt	0.324200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6760	Savanna	2020	2020	3050	FAO TIER 1	t	1883989.553700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6760	Savanna	2020	2020	3050	FAO TIER 1	ha	403599.748600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6760	Savanna	2020	2020	3050	FAO TIER 1	kt	4.333200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6760	Savanna	2020	2020	3050	FAO TIER 1	kt	0.395600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6760	Savanna	2021	2021	3050	FAO TIER 1	t	2075991.356000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6760	Savanna	2021	2021	3050	FAO TIER 1	ha	440529.871200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6760	Savanna	2021	2021	3050	FAO TIER 1	kt	4.774800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6760	Savanna	2021	2021	3050	FAO TIER 1	kt	0.436000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6760	Savanna	2022	2022	3050	FAO TIER 1	t	1780924.358000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6760	Savanna	2022	2022	3050	FAO TIER 1	ha	367149.111700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6760	Savanna	2022	2022	3050	FAO TIER 1	kt	4.096100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6760	Savanna	2022	2022	3050	FAO TIER 1	kt	0.374000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6760	Savanna	2023	2023	3050	FAO TIER 1	t	945612.359200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6760	Savanna	2023	2023	3050	FAO TIER 1	ha	158121.927600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6760	Savanna	2023	2023	3050	FAO TIER 1	kt	2.174900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6760	Savanna	2023	2023	3050	FAO TIER 1	kt	0.198600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6760	Savanna	2024	2024	3050	FAO TIER 1	t	1412198.211600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6760	Savanna	2024	2024	3050	FAO TIER 1	ha	302567.543900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6760	Savanna	2024	2024	3050	FAO TIER 1	kt	3.248100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6760	Savanna	2024	2024	3050	FAO TIER 1	kt	0.296600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6789	Woody savanna	1990	1990	3050	FAO TIER 1	t	1805169.764600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6789	Woody savanna	1990	1990	3050	FAO TIER 1	ha	466032.074700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6789	Woody savanna	1990	1990	3050	FAO TIER 1	kt	4.151900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6789	Woody savanna	1990	1990	3050	FAO TIER 1	kt	0.379100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6789	Woody savanna	1991	1991	3050	FAO TIER 1	t	1805169.764600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6789	Woody savanna	1991	1991	3050	FAO TIER 1	ha	466032.074700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6789	Woody savanna	1991	1991	3050	FAO TIER 1	kt	4.151900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6789	Woody savanna	1991	1991	3050	FAO TIER 1	kt	0.379100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6789	Woody savanna	1992	1992	3050	FAO TIER 1	t	1805169.764600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6789	Woody savanna	1992	1992	3050	FAO TIER 1	ha	466032.074700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6789	Woody savanna	1992	1992	3050	FAO TIER 1	kt	4.151900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6789	Woody savanna	1992	1992	3050	FAO TIER 1	kt	0.379100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6789	Woody savanna	1993	1993	3050	FAO TIER 1	t	1805169.764600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6789	Woody savanna	1993	1993	3050	FAO TIER 1	ha	466032.074700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6789	Woody savanna	1993	1993	3050	FAO TIER 1	kt	4.151900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6789	Woody savanna	1993	1993	3050	FAO TIER 1	kt	0.379100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6789	Woody savanna	1994	1994	3050	FAO TIER 1	t	1805169.764600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6789	Woody savanna	1994	1994	3050	FAO TIER 1	ha	466032.074700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6789	Woody savanna	1994	1994	3050	FAO TIER 1	kt	4.151900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6789	Woody savanna	1994	1994	3050	FAO TIER 1	kt	0.379100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6789	Woody savanna	1995	1995	3050	FAO TIER 1	t	1805169.764600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6789	Woody savanna	1995	1995	3050	FAO TIER 1	ha	466032.074700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6789	Woody savanna	1995	1995	3050	FAO TIER 1	kt	4.151900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6789	Woody savanna	1995	1995	3050	FAO TIER 1	kt	0.379100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6789	Woody savanna	1996	1996	3050	FAO TIER 1	t	1510382.830000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6789	Woody savanna	1996	1996	3050	FAO TIER 1	ha	390569.844900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6789	Woody savanna	1996	1996	3050	FAO TIER 1	kt	3.473900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6789	Woody savanna	1996	1996	3050	FAO TIER 1	kt	0.317200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6789	Woody savanna	1997	1997	3050	FAO TIER 1	t	797859.106200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6789	Woody savanna	1997	1997	3050	FAO TIER 1	ha	196540.419800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6789	Woody savanna	1997	1997	3050	FAO TIER 1	kt	1.835100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6789	Woody savanna	1997	1997	3050	FAO TIER 1	kt	0.167600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6789	Woody savanna	1998	1998	3050	FAO TIER 1	t	1295010.297000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6789	Woody savanna	1998	1998	3050	FAO TIER 1	ha	321070.339600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6789	Woody savanna	1998	1998	3050	FAO TIER 1	kt	2.978500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6789	Woody savanna	1998	1998	3050	FAO TIER 1	kt	0.272000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6789	Woody savanna	1999	1999	3050	FAO TIER 1	t	1428611.621000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6789	Woody savanna	1999	1999	3050	FAO TIER 1	ha	373829.756100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6789	Woody savanna	1999	1999	3050	FAO TIER 1	kt	3.285800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6789	Woody savanna	1999	1999	3050	FAO TIER 1	kt	0.300000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6789	Woody savanna	2000	2000	3050	FAO TIER 1	t	1223196.411000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6789	Woody savanna	2000	2000	3050	FAO TIER 1	ha	304005.856300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6789	Woody savanna	2000	2000	3050	FAO TIER 1	kt	2.813400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6789	Woody savanna	2000	2000	3050	FAO TIER 1	kt	0.256900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6789	Woody savanna	2001	2001	3050	FAO TIER 1	t	629289.190300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6789	Woody savanna	2001	2001	3050	FAO TIER 1	ha	151731.291000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6789	Woody savanna	2001	2001	3050	FAO TIER 1	kt	1.447400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6789	Woody savanna	2001	2001	3050	FAO TIER 1	kt	0.132200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6789	Woody savanna	2002	2002	3050	FAO TIER 1	t	1162671.453900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6789	Woody savanna	2002	2002	3050	FAO TIER 1	ha	314726.698600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6789	Woody savanna	2002	2002	3050	FAO TIER 1	kt	2.674100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6789	Woody savanna	2002	2002	3050	FAO TIER 1	kt	0.244200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6789	Woody savanna	2003	2003	3050	FAO TIER 1	t	1216897.772100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6789	Woody savanna	2003	2003	3050	FAO TIER 1	ha	327263.228900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6789	Woody savanna	2003	2003	3050	FAO TIER 1	kt	2.798900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6789	Woody savanna	2003	2003	3050	FAO TIER 1	kt	0.255500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6789	Woody savanna	2004	2004	3050	FAO TIER 1	t	3943083.234300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6789	Woody savanna	2004	2004	3050	FAO TIER 1	ha	1089810.025200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6789	Woody savanna	2004	2004	3050	FAO TIER 1	kt	9.069100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6789	Woody savanna	2004	2004	3050	FAO TIER 1	kt	0.828000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6789	Woody savanna	2005	2005	3050	FAO TIER 1	t	2722205.606900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6789	Woody savanna	2005	2005	3050	FAO TIER 1	ha	771573.469900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6789	Woody savanna	2005	2005	3050	FAO TIER 1	kt	6.261100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6789	Woody savanna	2005	2005	3050	FAO TIER 1	kt	0.571700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6789	Woody savanna	2006	2006	3050	FAO TIER 1	t	1564234.393400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6789	Woody savanna	2006	2006	3050	FAO TIER 1	ha	373687.130900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6789	Woody savanna	2006	2006	3050	FAO TIER 1	kt	3.597700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6789	Woody savanna	2006	2006	3050	FAO TIER 1	kt	0.328500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6789	Woody savanna	2007	2007	3050	FAO TIER 1	t	2772495.470200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6789	Woody savanna	2007	2007	3050	FAO TIER 1	ha	685090.545500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6789	Woody savanna	2007	2007	3050	FAO TIER 1	kt	6.376700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6789	Woody savanna	2007	2007	3050	FAO TIER 1	kt	0.582200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6789	Woody savanna	2008	2008	3050	FAO TIER 1	t	1144926.102600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6789	Woody savanna	2008	2008	3050	FAO TIER 1	ha	263029.515500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6789	Woody savanna	2008	2008	3050	FAO TIER 1	kt	2.633300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6789	Woody savanna	2008	2008	3050	FAO TIER 1	kt	0.240400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6789	Woody savanna	2009	2009	3050	FAO TIER 1	t	2552519.173500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6789	Woody savanna	2009	2009	3050	FAO TIER 1	ha	683013.064100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6789	Woody savanna	2009	2009	3050	FAO TIER 1	kt	5.870800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6789	Woody savanna	2009	2009	3050	FAO TIER 1	kt	0.536000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6789	Woody savanna	2010	2010	3050	FAO TIER 1	t	1096075.314900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6789	Woody savanna	2010	2010	3050	FAO TIER 1	ha	250523.522000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6789	Woody savanna	2010	2010	3050	FAO TIER 1	kt	2.521000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6789	Woody savanna	2010	2010	3050	FAO TIER 1	kt	0.230200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6789	Woody savanna	2011	2011	3050	FAO TIER 1	t	2457207.015200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6789	Woody savanna	2011	2011	3050	FAO TIER 1	ha	544469.788200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6789	Woody savanna	2011	2011	3050	FAO TIER 1	kt	5.651600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6789	Woody savanna	2011	2011	3050	FAO TIER 1	kt	0.516000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6789	Woody savanna	2012	2012	3050	FAO TIER 1	t	1548303.262500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6789	Woody savanna	2012	2012	3050	FAO TIER 1	ha	401986.425400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6789	Woody savanna	2012	2012	3050	FAO TIER 1	kt	3.561100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6789	Woody savanna	2012	2012	3050	FAO TIER 1	kt	0.325100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6789	Woody savanna	2013	2013	3050	FAO TIER 1	t	1674474.697900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6789	Woody savanna	2013	2013	3050	FAO TIER 1	ha	399210.272800	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6789	Woody savanna	2013	2013	3050	FAO TIER 1	kt	3.851300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6789	Woody savanna	2013	2013	3050	FAO TIER 1	kt	0.351600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6789	Woody savanna	2014	2014	3050	FAO TIER 1	t	986599.086300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6789	Woody savanna	2014	2014	3050	FAO TIER 1	ha	226715.868000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6789	Woody savanna	2014	2014	3050	FAO TIER 1	kt	2.269200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6789	Woody savanna	2014	2014	3050	FAO TIER 1	kt	0.207200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6789	Woody savanna	2015	2015	3050	FAO TIER 1	t	3528316.663100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6789	Woody savanna	2015	2015	3050	FAO TIER 1	ha	997306.064400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6789	Woody savanna	2015	2015	3050	FAO TIER 1	kt	8.115100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6789	Woody savanna	2015	2015	3050	FAO TIER 1	kt	0.740900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6789	Woody savanna	2016	2016	3050	FAO TIER 1	t	1242222.463200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6789	Woody savanna	2016	2016	3050	FAO TIER 1	ha	297387.615700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6789	Woody savanna	2016	2016	3050	FAO TIER 1	kt	2.857100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6789	Woody savanna	2016	2016	3050	FAO TIER 1	kt	0.260900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6789	Woody savanna	2017	2017	3050	FAO TIER 1	t	2064642.524700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6789	Woody savanna	2017	2017	3050	FAO TIER 1	ha	509238.775000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6789	Woody savanna	2017	2017	3050	FAO TIER 1	kt	4.748700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6789	Woody savanna	2017	2017	3050	FAO TIER 1	kt	0.433600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6789	Woody savanna	2018	2018	3050	FAO TIER 1	t	1776379.480400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6789	Woody savanna	2018	2018	3050	FAO TIER 1	ha	460389.577700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6789	Woody savanna	2018	2018	3050	FAO TIER 1	kt	4.085700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6789	Woody savanna	2018	2018	3050	FAO TIER 1	kt	0.373000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6789	Woody savanna	2019	2019	3050	FAO TIER 1	t	1974744.429600	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6789	Woody savanna	2019	2019	3050	FAO TIER 1	ha	516596.229300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6789	Woody savanna	2019	2019	3050	FAO TIER 1	kt	4.541900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6789	Woody savanna	2019	2019	3050	FAO TIER 1	kt	0.414700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6789	Woody savanna	2020	2020	3050	FAO TIER 1	t	2121425.116400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6789	Woody savanna	2020	2020	3050	FAO TIER 1	ha	572185.480400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6789	Woody savanna	2020	2020	3050	FAO TIER 1	kt	4.879300	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6789	Woody savanna	2020	2020	3050	FAO TIER 1	kt	0.445500	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6789	Woody savanna	2021	2021	3050	FAO TIER 1	t	2734229.884200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6789	Woody savanna	2021	2021	3050	FAO TIER 1	ha	757568.051200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6789	Woody savanna	2021	2021	3050	FAO TIER 1	kt	6.288700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6789	Woody savanna	2021	2021	3050	FAO TIER 1	kt	0.574200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6789	Woody savanna	2022	2022	3050	FAO TIER 1	t	2269884.470900	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6789	Woody savanna	2022	2022	3050	FAO TIER 1	ha	596749.316400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6789	Woody savanna	2022	2022	3050	FAO TIER 1	kt	5.220700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6789	Woody savanna	2022	2022	3050	FAO TIER 1	kt	0.476700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6789	Woody savanna	2023	2023	3050	FAO TIER 1	t	1195633.504200	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6789	Woody savanna	2023	2023	3050	FAO TIER 1	ha	276524.507700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6789	Woody savanna	2023	2023	3050	FAO TIER 1	kt	2.750000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6789	Woody savanna	2023	2023	3050	FAO TIER 1	kt	0.251100	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6789	Woody savanna	2024	2024	3050	FAO TIER 1	t	1716402.598000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6789	Woody savanna	2024	2024	3050	FAO TIER 1	ha	462137.486700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6789	Woody savanna	2024	2024	3050	FAO TIER 1	kt	3.947700	E	Estimated value
GI	Emissions from Fires	840	United States of America	7230	Emissions (N2O)	6789	Woody savanna	2024	2024	3050	FAO TIER 1	kt	0.360400	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6993	Fires in organic soils	1990	1990	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6993	Fires in organic soils	1990	1990	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6993	Fires in organic soils	1990	1990	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6993	Fires in organic soils	1990	1990	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6993	Fires in organic soils	1991	1991	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6993	Fires in organic soils	1991	1991	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6993	Fires in organic soils	1991	1991	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6993	Fires in organic soils	1991	1991	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6993	Fires in organic soils	1992	1992	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6993	Fires in organic soils	1992	1992	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6993	Fires in organic soils	1992	1992	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6993	Fires in organic soils	1992	1992	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6993	Fires in organic soils	1993	1993	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6993	Fires in organic soils	1993	1993	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6993	Fires in organic soils	1993	1993	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6993	Fires in organic soils	1993	1993	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6993	Fires in organic soils	1994	1994	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6993	Fires in organic soils	1994	1994	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6993	Fires in organic soils	1994	1994	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6993	Fires in organic soils	1994	1994	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6993	Fires in organic soils	1995	1995	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6993	Fires in organic soils	1995	1995	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6993	Fires in organic soils	1995	1995	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6993	Fires in organic soils	1995	1995	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6993	Fires in organic soils	1996	1996	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6993	Fires in organic soils	1996	1996	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6993	Fires in organic soils	1996	1996	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6993	Fires in organic soils	1996	1996	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6993	Fires in organic soils	1997	1997	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6993	Fires in organic soils	1997	1997	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6993	Fires in organic soils	1997	1997	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6993	Fires in organic soils	1997	1997	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6993	Fires in organic soils	1998	1998	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6993	Fires in organic soils	1998	1998	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6993	Fires in organic soils	1998	1998	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6993	Fires in organic soils	1998	1998	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6993	Fires in organic soils	1999	1999	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6993	Fires in organic soils	1999	1999	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6993	Fires in organic soils	1999	1999	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6993	Fires in organic soils	1999	1999	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6993	Fires in organic soils	2000	2000	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6993	Fires in organic soils	2000	2000	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6993	Fires in organic soils	2000	2000	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6993	Fires in organic soils	2000	2000	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6993	Fires in organic soils	2001	2001	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6993	Fires in organic soils	2001	2001	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6993	Fires in organic soils	2001	2001	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6993	Fires in organic soils	2001	2001	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6993	Fires in organic soils	2002	2002	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6993	Fires in organic soils	2002	2002	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6993	Fires in organic soils	2002	2002	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6993	Fires in organic soils	2002	2002	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6993	Fires in organic soils	2003	2003	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6993	Fires in organic soils	2003	2003	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6993	Fires in organic soils	2003	2003	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6993	Fires in organic soils	2003	2003	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6993	Fires in organic soils	2004	2004	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6993	Fires in organic soils	2004	2004	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6993	Fires in organic soils	2004	2004	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6993	Fires in organic soils	2004	2004	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6993	Fires in organic soils	2005	2005	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6993	Fires in organic soils	2005	2005	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6993	Fires in organic soils	2005	2005	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6993	Fires in organic soils	2005	2005	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6993	Fires in organic soils	2006	2006	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6993	Fires in organic soils	2006	2006	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6993	Fires in organic soils	2006	2006	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6993	Fires in organic soils	2006	2006	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6993	Fires in organic soils	2007	2007	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6993	Fires in organic soils	2007	2007	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6993	Fires in organic soils	2007	2007	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6993	Fires in organic soils	2007	2007	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6993	Fires in organic soils	2008	2008	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6993	Fires in organic soils	2008	2008	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6993	Fires in organic soils	2008	2008	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6993	Fires in organic soils	2008	2008	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6993	Fires in organic soils	2009	2009	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6993	Fires in organic soils	2009	2009	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6993	Fires in organic soils	2009	2009	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6993	Fires in organic soils	2009	2009	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6993	Fires in organic soils	2010	2010	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6993	Fires in organic soils	2010	2010	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6993	Fires in organic soils	2010	2010	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6993	Fires in organic soils	2010	2010	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6993	Fires in organic soils	2011	2011	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6993	Fires in organic soils	2011	2011	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6993	Fires in organic soils	2011	2011	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6993	Fires in organic soils	2011	2011	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6993	Fires in organic soils	2012	2012	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6993	Fires in organic soils	2012	2012	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6993	Fires in organic soils	2012	2012	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6993	Fires in organic soils	2012	2012	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6993	Fires in organic soils	2013	2013	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6993	Fires in organic soils	2013	2013	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6993	Fires in organic soils	2013	2013	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6993	Fires in organic soils	2013	2013	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6993	Fires in organic soils	2014	2014	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6993	Fires in organic soils	2014	2014	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6993	Fires in organic soils	2014	2014	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6993	Fires in organic soils	2014	2014	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6993	Fires in organic soils	2015	2015	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6993	Fires in organic soils	2015	2015	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6993	Fires in organic soils	2015	2015	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6993	Fires in organic soils	2015	2015	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6993	Fires in organic soils	2016	2016	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6993	Fires in organic soils	2016	2016	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6993	Fires in organic soils	2016	2016	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6993	Fires in organic soils	2016	2016	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6993	Fires in organic soils	2017	2017	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6993	Fires in organic soils	2017	2017	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6993	Fires in organic soils	2017	2017	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6993	Fires in organic soils	2017	2017	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6993	Fires in organic soils	2018	2018	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6993	Fires in organic soils	2018	2018	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6993	Fires in organic soils	2018	2018	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6993	Fires in organic soils	2018	2018	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6993	Fires in organic soils	2019	2019	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6993	Fires in organic soils	2019	2019	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6993	Fires in organic soils	2019	2019	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6993	Fires in organic soils	2019	2019	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6993	Fires in organic soils	2020	2020	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6993	Fires in organic soils	2020	2020	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6993	Fires in organic soils	2020	2020	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6993	Fires in organic soils	2020	2020	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6993	Fires in organic soils	2021	2021	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6993	Fires in organic soils	2021	2021	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6993	Fires in organic soils	2021	2021	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6993	Fires in organic soils	2021	2021	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6993	Fires in organic soils	2022	2022	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6993	Fires in organic soils	2022	2022	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6993	Fires in organic soils	2022	2022	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6993	Fires in organic soils	2022	2022	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6993	Fires in organic soils	2023	2023	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6993	Fires in organic soils	2023	2023	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6993	Fires in organic soils	2023	2023	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6993	Fires in organic soils	2023	2023	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7245	Burning crop residues (Biomass burned, dry matter)	6993	Fires in organic soils	2024	2024	3050	FAO TIER 1	t	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7246	Burned Area	6993	Fires in organic soils	2024	2024	3050	FAO TIER 1	ha	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7225	Emissions (CH4)	6993	Fires in organic soils	2024	2024	3050	FAO TIER 1	kt	0.000000	E	Estimated value
GI	Emissions from Fires	840	United States of America	7273	Emissions (CO2)	6993	Fires in organic soils	2024	2024	3050	FAO TIER 1	kt	0.000000	E	Estimated value
\.


--
-- Data for Name: temp_change_land; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.temp_change_land (domain_code, domain, area_code, area, element_code, element, month_code, month, year_code, year, unit, value, flag, flag_description) FROM stdin;
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1961	1961	┬░C	0.957000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1962	1962	┬░C	-0.771000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1963	1963	┬░C	-1.180000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1964	1964	┬░C	0.916000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1965	1965	┬░C	0.753000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1966	1966	┬░C	-1.665000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1967	1967	┬░C	1.659000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1968	1968	┬░C	-0.072000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1969	1969	┬░C	-0.490000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1970	1970	┬░C	-1.667000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1971	1971	┬░C	-1.205000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1972	1972	┬░C	-0.202000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1973	1973	┬░C	-0.509000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1974	1974	┬░C	0.525000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1975	1975	┬░C	0.885000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1976	1976	┬░C	0.163000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1977	1977	┬░C	-1.371000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1978	1978	┬░C	-0.495000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1979	1979	┬░C	-2.361000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1980	1980	┬░C	0.529000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1981	1981	┬░C	2.972000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1982	1982	┬░C	-1.716000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1983	1983	┬░C	1.431000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1984	1984	┬░C	-0.071000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1985	1985	┬░C	0.268000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1986	1986	┬░C	2.668000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1987	1987	┬░C	1.563000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1988	1988	┬░C	-0.123000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1989	1989	┬░C	0.825000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1990	1990	┬░C	2.859000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1991	1991	┬░C	0.242000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1992	1992	┬░C	2.233000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1993	1993	┬░C	0.640000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1994	1994	┬░C	0.356000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1995	1995	┬░C	1.847000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1996	1996	┬░C	-0.256000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1997	1997	┬░C	0.085000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1998	1998	┬░C	2.336000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	1999	1999	┬░C	1.398000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	2000	2000	┬░C	1.565000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	2001	2001	┬░C	2.082000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	2002	2002	┬░C	2.802000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	2003	2003	┬░C	2.175000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	2004	2004	┬░C	0.119000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	2005	2005	┬░C	2.186000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	2006	2006	┬░C	3.573000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	2007	2007	┬░C	1.190000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	2008	2008	┬░C	0.224000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	2009	2009	┬░C	0.469000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	2010	2010	┬░C	0.564000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	2011	2011	┬░C	0.654000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	2012	2012	┬░C	1.593000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	2013	2013	┬░C	2.111000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	2014	2014	┬░C	1.993000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	2015	2015	┬░C	2.092000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	2016	2016	┬░C	2.671000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	2017	2017	┬░C	2.119000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	2018	2018	┬░C	1.628000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	2019	2019	┬░C	1.847000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	2020	2020	┬░C	1.923000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	2021	2021	┬░C	3.017000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	2022	2022	┬░C	0.762000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	2024	2024	┬░C	1.294000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	2025	2025	┬░C	1.113000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1961	1961	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1962	1962	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1963	1963	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1964	1964	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1965	1965	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1966	1966	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1967	1967	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1968	1968	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1969	1969	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1970	1970	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1971	1971	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1972	1972	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1973	1973	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1974	1974	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1975	1975	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1976	1976	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1977	1977	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1978	1978	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1979	1979	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1980	1980	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1981	1981	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1982	1982	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1983	1983	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1984	1984	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1985	1985	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1986	1986	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1987	1987	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1988	1988	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1989	1989	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1990	1990	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1991	1991	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1992	1992	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1993	1993	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1994	1994	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1995	1995	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1996	1996	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1997	1997	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1998	1998	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	1999	1999	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	2000	2000	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	2001	2001	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	2002	2002	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	2003	2003	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	2004	2004	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	2005	2005	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	2006	2006	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	2007	2007	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	2008	2008	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	2009	2009	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	2010	2010	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	2011	2011	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	2012	2012	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	2013	2013	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	2014	2014	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	2015	2015	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	2016	2016	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	2017	2017	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	2018	2018	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	2019	2019	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	2020	2020	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	2021	2021	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	2022	2022	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	2023	2023	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	2024	2024	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7001	January	2025	2025	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1961	1961	┬░C	1.223000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1962	1962	┬░C	1.427000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1963	1963	┬░C	0.575000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1964	1964	┬░C	-1.034000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1965	1965	┬░C	-1.307000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1966	1966	┬░C	-0.978000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1967	1967	┬░C	-0.359000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1968	1968	┬░C	-0.568000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1969	1969	┬░C	-0.442000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1970	1970	┬░C	1.479000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1971	1971	┬░C	-0.486000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1972	1972	┬░C	-0.640000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1973	1973	┬░C	0.054000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1974	1974	┬░C	-0.598000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1975	1975	┬░C	-0.656000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1976	1976	┬░C	1.760000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1977	1977	┬░C	2.052000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1978	1978	┬░C	-1.943000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1979	1979	┬░C	-3.521000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1980	1980	┬░C	0.444000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1981	1981	┬░C	1.807000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1982	1982	┬░C	-0.292000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1983	1983	┬░C	1.762000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1984	1984	┬░C	0.640000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1985	1985	┬░C	-1.583000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1986	1986	┬░C	1.551000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1987	1987	┬░C	1.984000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1988	1988	┬░C	0.435000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1989	1989	┬░C	-0.803000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1990	1990	┬░C	-0.085000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1991	1991	┬░C	2.728000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1992	1992	┬░C	2.243000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1993	1993	┬░C	-0.436000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1994	1994	┬░C	-0.783000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1995	1995	┬░C	1.967000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1996	1996	┬░C	0.879000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1997	1997	┬░C	2.079000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1998	1998	┬░C	2.802000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	1999	1999	┬░C	1.809000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	2000	2000	┬░C	3.764000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	2001	2001	┬░C	1.210000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	2002	2002	┬░C	1.612000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	2003	2003	┬░C	0.659000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	2004	2004	┬░C	0.515000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	2005	2005	┬░C	2.192000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	2006	2006	┬░C	1.278000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	2007	2007	┬░C	-0.391000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	2008	2008	┬░C	0.199000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	2009	2009	┬░C	1.373000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	2010	2010	┬░C	-0.167000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	2011	2011	┬░C	-0.034000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	2012	2012	┬░C	2.460000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	2013	2013	┬░C	0.694000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	2014	2014	┬░C	-0.296000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	2015	2015	┬░C	0.422000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	2016	2016	┬░C	3.787000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	2017	2017	┬░C	3.518000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	2018	2018	┬░C	1.762000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	2019	2019	┬░C	0.348000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	2020	2020	┬░C	0.821000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	2021	2021	┬░C	-1.621000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	2022	2022	┬░C	0.385000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	2023	2023	┬░C	1.417000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	2024	2024	┬░C	3.787000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7002	February	2025	2025	┬░C	1.298000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1961	1961	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1962	1962	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1963	1963	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1964	1964	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1965	1965	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1966	1966	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1967	1967	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1968	1968	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1969	1969	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1970	1970	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1971	1971	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1972	1972	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1973	1973	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1974	1974	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1975	1975	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1976	1976	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1977	1977	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1978	1978	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1979	1979	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1980	1980	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1981	1981	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1982	1982	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1983	1983	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1984	1984	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1985	1985	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1986	1986	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1987	1987	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1988	1988	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1989	1989	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1990	1990	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1991	1991	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1992	1992	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1993	1993	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1994	1994	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1995	1995	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1996	1996	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1997	1997	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1998	1998	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	1999	1999	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	2000	2000	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	2001	2001	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	2002	2002	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	2003	2003	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	2004	2004	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	2005	2005	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	2006	2006	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	2007	2007	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	2008	2008	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	2009	2009	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	2010	2010	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	2011	2011	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	2012	2012	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	2013	2013	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	2014	2014	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	2015	2015	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	2016	2016	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	2017	2017	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	2018	2018	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	2019	2019	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	2020	2020	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	2021	2021	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	2022	2022	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	2023	2023	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	2024	2024	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7002	February	2025	2025	┬░C	1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1961	1961	┬░C	0.666000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1962	1962	┬░C	-1.089000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1963	1963	┬░C	1.427000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1964	1964	┬░C	-1.389000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1965	1965	┬░C	-1.038000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1966	1966	┬░C	0.216000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1967	1967	┬░C	1.750000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1968	1968	┬░C	1.692000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1969	1969	┬░C	-1.726000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1970	1970	┬░C	-0.264000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1971	1971	┬░C	-1.257000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1972	1972	┬░C	0.417000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1973	1973	┬░C	1.552000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1974	1974	┬░C	1.490000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1975	1975	┬░C	-0.816000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1976	1976	┬░C	0.711000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1977	1977	┬░C	0.745000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1978	1978	┬░C	0.600000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1979	1979	┬░C	1.064000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1980	1980	┬░C	0.045000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1981	1981	┬░C	2.091000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1982	1982	┬░C	0.867000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1983	1983	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1984	1984	┬░C	0.483000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1985	1985	┬░C	1.483000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1986	1986	┬░C	2.165000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1987	1987	┬░C	1.147000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1988	1988	┬░C	1.079000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1989	1989	┬░C	0.948000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1990	1990	┬░C	2.294000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1991	1991	┬░C	1.310000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1992	1992	┬░C	1.926000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1993	1993	┬░C	1.062000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1994	1994	┬░C	1.514000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1995	1995	┬░C	0.845000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1996	1996	┬░C	-0.019000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1997	1997	┬░C	1.540000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1998	1998	┬░C	1.297000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	1999	1999	┬░C	0.769000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	2000	2000	┬░C	3.059000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	2001	2001	┬░C	0.504000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	2002	2002	┬░C	0.087000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	2003	2003	┬░C	1.219000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	2004	2004	┬░C	2.918000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	2005	2005	┬░C	1.462000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	2006	2006	┬░C	0.607000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	2007	2007	┬░C	2.076000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	2008	2008	┬░C	0.707000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	2009	2009	┬░C	0.689000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	2010	2010	┬░C	1.257000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	2011	2011	┬░C	1.281000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	2012	2012	┬░C	3.716000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	2013	2013	┬░C	0.208000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	2014	2014	┬░C	0.298000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	2015	2015	┬░C	2.578000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	2016	2016	┬░C	3.786000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	2017	2017	┬░C	1.855000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	2018	2018	┬░C	1.628000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	2019	2019	┬░C	1.399000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	2020	2020	┬░C	2.543000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	2021	2021	┬░C	2.011000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	2022	2022	┬░C	2.111000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	2023	2023	┬░C	0.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	2024	2024	┬░C	2.319000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7003	March	2025	2025	┬░C	3.288000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1961	1961	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1962	1962	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1963	1963	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1964	1964	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1965	1965	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1966	1966	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1967	1967	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1968	1968	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1969	1969	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1970	1970	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1971	1971	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1972	1972	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1973	1973	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1974	1974	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1975	1975	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1976	1976	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1977	1977	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1978	1978	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1979	1979	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1980	1980	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1981	1981	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1982	1982	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1983	1983	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1984	1984	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1985	1985	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1986	1986	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1987	1987	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1988	1988	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1989	1989	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1990	1990	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1991	1991	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1992	1992	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1993	1993	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1994	1994	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1995	1995	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1996	1996	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1997	1997	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1998	1998	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	1999	1999	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	2000	2000	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	2001	2001	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	2002	2002	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	2003	2003	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	2004	2004	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	2005	2005	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	2006	2006	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	2007	2007	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	2008	2008	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	2009	2009	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	2010	2010	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	2011	2011	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	2012	2012	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	2013	2013	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	2014	2014	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	2015	2015	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	2016	2016	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	2017	2017	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	2018	2018	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	2019	2019	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	2020	2020	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	2021	2021	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	2022	2022	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	2023	2023	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	2024	2024	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7003	March	2025	2025	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1961	1961	┬░C	-1.222000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1962	1962	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1963	1963	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1964	1964	┬░C	-0.194000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1965	1965	┬░C	0.604000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1966	1966	┬░C	-0.605000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1967	1967	┬░C	0.397000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1968	1968	┬░C	-0.213000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1969	1969	┬░C	1.163000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1970	1970	┬░C	-0.657000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1971	1971	┬░C	-0.699000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1972	1972	┬░C	-0.783000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1973	1973	┬░C	-0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1974	1974	┬░C	0.379000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1975	1975	┬░C	-2.033000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1976	1976	┬░C	0.417000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1977	1977	┬░C	0.981000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1978	1978	┬░C	0.645000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1979	1979	┬░C	0.010000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1980	1980	┬░C	0.594000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1981	1981	┬░C	2.036000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1982	1982	┬░C	-1.307000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1983	1983	┬░C	-1.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1984	1984	┬░C	-0.808000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1985	1985	┬░C	0.469000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1986	1986	┬░C	0.321000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1987	1987	┬░C	1.067000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1988	1988	┬░C	0.622000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1989	1989	┬░C	1.380000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1990	1990	┬░C	1.395000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1991	1991	┬░C	1.140000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1992	1992	┬░C	0.663000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1993	1993	┬░C	0.253000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1994	1994	┬░C	0.994000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1995	1995	┬░C	0.032000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1996	1996	┬░C	-0.041000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1997	1997	┬░C	-0.837000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1998	1998	┬░C	0.847000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	1999	1999	┬░C	0.369000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	2000	2000	┬░C	0.860000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	2001	2001	┬░C	1.205000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	2002	2002	┬░C	1.059000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	2003	2003	┬░C	0.867000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	2004	2004	┬░C	1.299000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	2005	2005	┬░C	0.740000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	2006	2006	┬░C	1.698000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	2007	2007	┬░C	0.469000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	2008	2008	┬░C	-0.135000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	2009	2009	┬░C	0.139000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	2010	2010	┬░C	1.425000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	2011	2011	┬░C	0.561000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	2012	2012	┬░C	2.061000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	2013	2013	┬░C	-0.995000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	2014	2014	┬░C	0.810000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	2015	2015	┬░C	1.543000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	2016	2016	┬░C	1.989000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	2017	2017	┬░C	1.963000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	2018	2018	┬░C	-0.429000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	2019	2019	┬░C	1.401000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	2020	2020	┬░C	0.429000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	2021	2021	┬░C	0.549000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	2022	2022	┬░C	0.152000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	2023	2023	┬░C	-0.319000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	2024	2024	┬░C	1.633000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7004	April	2025	2025	┬░C	1.634000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1961	1961	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1962	1962	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1963	1963	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1964	1964	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1965	1965	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1966	1966	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1967	1967	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1968	1968	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1969	1969	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1970	1970	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1971	1971	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1972	1972	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1973	1973	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1974	1974	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1975	1975	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1976	1976	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1977	1977	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1978	1978	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1979	1979	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1980	1980	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1981	1981	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1982	1982	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1983	1983	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1984	1984	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1985	1985	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1986	1986	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1987	1987	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1988	1988	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1989	1989	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1990	1990	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1991	1991	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1992	1992	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1993	1993	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1994	1994	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1995	1995	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1996	1996	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1997	1997	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1998	1998	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	1999	1999	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	2000	2000	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	2001	2001	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	2002	2002	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	2003	2003	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	2004	2004	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	2005	2005	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	2006	2006	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	2007	2007	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	2008	2008	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	2009	2009	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	2010	2010	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	2011	2011	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	2012	2012	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	2013	2013	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	2014	2014	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	2015	2015	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	2016	2016	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	2017	2017	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	2018	2018	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	2019	2019	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	2020	2020	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	2021	2021	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	2022	2022	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	2023	2023	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	2024	2024	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7004	April	2025	2025	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1961	1961	┬░C	-0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1962	1962	┬░C	0.668000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1963	1963	┬░C	0.499000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1964	1964	┬░C	0.021000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1965	1965	┬░C	-0.130000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1966	1966	┬░C	-0.397000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1967	1967	┬░C	-1.071000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1968	1968	┬░C	-0.823000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1969	1969	┬░C	0.787000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1970	1970	┬░C	0.461000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1971	1971	┬░C	-1.174000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1972	1972	┬░C	0.055000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1973	1973	┬░C	-0.432000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1974	1974	┬░C	0.212000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1975	1975	┬░C	0.093000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1976	1976	┬░C	-0.621000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1977	1977	┬░C	0.595000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1978	1978	┬░C	0.044000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1979	1979	┬░C	-0.069000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1980	1980	┬░C	0.315000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1981	1981	┬░C	0.079000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1982	1982	┬░C	0.108000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1983	1983	┬░C	-0.803000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1984	1984	┬░C	-0.122000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1985	1985	┬░C	0.684000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1986	1986	┬░C	0.366000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1987	1987	┬░C	1.303000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1988	1988	┬░C	0.738000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1989	1989	┬░C	0.171000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1990	1990	┬░C	-0.049000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1991	1991	┬░C	1.183000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1992	1992	┬░C	0.092000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1993	1993	┬░C	0.752000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1994	1994	┬░C	0.462000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1995	1995	┬░C	-0.088000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1996	1996	┬░C	0.687000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1997	1997	┬░C	0.045000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1998	1998	┬░C	1.233000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	1999	1999	┬░C	-0.058000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	2000	2000	┬░C	1.111000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	2001	2001	┬░C	0.727000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	2002	2002	┬░C	-0.013000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	2003	2003	┬░C	0.509000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	2004	2004	┬░C	1.328000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	2005	2005	┬░C	0.318000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	2006	2006	┬░C	1.180000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	2007	2007	┬░C	1.106000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	2008	2008	┬░C	-0.167000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	2009	2009	┬░C	0.951000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	2010	2010	┬░C	0.355000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	2011	2011	┬░C	-0.104000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	2012	2012	┬░C	1.436000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	2013	2013	┬░C	0.146000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	2014	2014	┬░C	0.971000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	2015	2015	┬░C	1.079000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	2016	2016	┬░C	0.788000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	2017	2017	┬░C	0.535000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	2018	2018	┬░C	2.559000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	2019	2019	┬░C	0.304000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	2020	2020	┬░C	0.916000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	2021	2021	┬░C	0.392000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	2022	2022	┬░C	1.081000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	2023	2023	┬░C	1.198000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	2024	2024	┬░C	1.071000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7005	May	2025	2025	┬░C	0.875000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1961	1961	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1962	1962	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1963	1963	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1964	1964	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1965	1965	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1966	1966	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1967	1967	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1968	1968	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1969	1969	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1970	1970	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1971	1971	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1972	1972	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1973	1973	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1974	1974	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1975	1975	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1976	1976	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1977	1977	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1978	1978	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1979	1979	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1980	1980	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1981	1981	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1982	1982	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1983	1983	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1984	1984	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1985	1985	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1986	1986	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1987	1987	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1988	1988	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1989	1989	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1990	1990	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1991	1991	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1992	1992	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1993	1993	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1994	1994	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1995	1995	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1996	1996	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1997	1997	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1998	1998	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	1999	1999	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	2000	2000	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	2001	2001	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	2002	2002	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	2003	2003	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	2004	2004	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	2005	2005	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	2006	2006	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	2007	2007	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	2008	2008	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	2009	2009	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	2010	2010	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	2011	2011	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	2012	2012	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	2013	2013	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	2014	2014	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	2015	2015	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	2016	2016	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	2017	2017	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	2018	2018	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	2019	2019	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	2020	2020	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	2021	2021	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	2022	2022	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	2023	2023	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	2024	2024	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7005	May	2025	2025	┬░C	0.536000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1961	1961	┬░C	0.341000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1962	1962	┬░C	-0.313000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1963	1963	┬░C	-0.162000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1964	1964	┬░C	-0.162000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1965	1965	┬░C	-0.984000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1966	1966	┬░C	-0.131000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1967	1967	┬░C	-0.198000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1968	1968	┬░C	-0.013000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1969	1969	┬░C	-0.446000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1970	1970	┬░C	0.042000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1971	1971	┬░C	0.454000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1972	1972	┬░C	-0.281000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1973	1973	┬░C	0.160000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1974	1974	┬░C	-0.106000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1975	1975	┬░C	-0.571000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1976	1976	┬░C	-0.323000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1977	1977	┬░C	0.873000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1978	1978	┬░C	0.081000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1979	1979	┬░C	-0.232000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1980	1980	┬░C	0.155000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1981	1981	┬░C	0.714000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1982	1982	┬░C	-0.872000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1983	1983	┬░C	-0.399000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1984	1984	┬░C	0.305000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1985	1985	┬░C	-0.348000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1986	1986	┬░C	0.936000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1987	1987	┬░C	0.838000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1988	1988	┬░C	1.167000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1989	1989	┬░C	0.004000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1990	1990	┬░C	1.020000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1991	1991	┬░C	0.557000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1992	1992	┬░C	-0.259000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1993	1993	┬░C	-0.236000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1994	1994	┬░C	1.173000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1995	1995	┬░C	-0.225000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1996	1996	┬░C	0.721000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1997	1997	┬░C	0.297000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1998	1998	┬░C	0.065000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	1999	1999	┬░C	0.142000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	2000	2000	┬░C	0.505000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	2001	2001	┬░C	0.569000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	2002	2002	┬░C	1.176000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	2003	2003	┬░C	0.084000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	2004	2004	┬░C	0.466000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	2005	2005	┬░C	0.722000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	2006	2006	┬░C	1.076000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	2007	2007	┬░C	0.863000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	2008	2008	┬░C	0.567000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	2009	2009	┬░C	0.161000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	2010	2010	┬░C	1.014000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	2011	2011	┬░C	0.714000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	2012	2012	┬░C	1.089000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	2013	2013	┬░C	1.394000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	2014	2014	┬░C	0.498000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	2015	2015	┬░C	1.677000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	2016	2016	┬░C	1.811000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	2017	2017	┬░C	1.138000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	2018	2018	┬░C	1.508000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	2019	2019	┬░C	0.696000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	2020	2020	┬░C	1.013000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	2021	2021	┬░C	2.077000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	2022	2022	┬░C	1.478000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	2023	2023	┬░C	0.405000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	2024	2024	┬░C	1.897000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7006	June	2025	2025	┬░C	1.472000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1961	1961	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1962	1962	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1963	1963	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1964	1964	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1965	1965	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1966	1966	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1967	1967	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1968	1968	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1969	1969	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1970	1970	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1971	1971	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1972	1972	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1973	1973	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1974	1974	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1975	1975	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1976	1976	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1977	1977	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1978	1978	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1979	1979	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1980	1980	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1981	1981	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1982	1982	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1983	1983	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1984	1984	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1985	1985	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1986	1986	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1987	1987	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1988	1988	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1989	1989	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1990	1990	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1991	1991	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1992	1992	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1993	1993	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1994	1994	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1995	1995	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1996	1996	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1997	1997	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1998	1998	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	1999	1999	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	2000	2000	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	2001	2001	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	2002	2002	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	2003	2003	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	2004	2004	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	2005	2005	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	2006	2006	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	2007	2007	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	2008	2008	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	2009	2009	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	2010	2010	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	2011	2011	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	2012	2012	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	2013	2013	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	2014	2014	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	2015	2015	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	2016	2016	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	2017	2017	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	2018	2018	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	2019	2019	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	2020	2020	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	2021	2021	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	2022	2022	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	2023	2023	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	2024	2024	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7006	June	2025	2025	┬░C	0.526000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1961	1961	┬░C	-0.310000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1962	1962	┬░C	-0.527000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1963	1963	┬░C	-0.092000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1964	1964	┬░C	0.366000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1965	1965	┬░C	-0.631000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1966	1966	┬░C	0.584000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1967	1967	┬░C	-0.520000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1968	1968	┬░C	-0.078000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1969	1969	┬░C	0.111000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1970	1970	┬░C	0.030000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1971	1971	┬░C	-0.579000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1972	1972	┬░C	-0.410000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1973	1973	┬░C	-0.277000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1974	1974	┬░C	0.153000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1975	1975	┬░C	0.023000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1976	1976	┬░C	-0.327000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1977	1977	┬░C	0.522000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1978	1978	┬░C	0.203000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1979	1979	┬░C	-0.030000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1980	1980	┬░C	0.986000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1981	1981	┬░C	0.105000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1982	1982	┬░C	-0.106000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1983	1983	┬░C	0.331000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1984	1984	┬░C	-0.193000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1985	1985	┬░C	0.263000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1986	1986	┬░C	0.089000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1987	1987	┬░C	0.044000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1988	1988	┬░C	0.743000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1989	1989	┬░C	0.497000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1990	1990	┬░C	0.163000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1991	1991	┬░C	0.135000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1992	1992	┬░C	-0.816000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1993	1993	┬░C	-0.145000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1994	1994	┬░C	0.219000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1995	1995	┬░C	0.169000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1996	1996	┬░C	0.152000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1997	1997	┬░C	0.136000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1998	1998	┬░C	1.082000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	1999	1999	┬░C	0.403000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	2000	2000	┬░C	0.035000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	2001	2001	┬░C	0.319000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	2002	2002	┬░C	1.083000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	2003	2003	┬░C	0.923000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	2004	2004	┬░C	0.186000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	2005	2005	┬░C	0.941000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	2006	2006	┬░C	1.311000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	2007	2007	┬░C	0.765000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	2008	2008	┬░C	0.094000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	2009	2009	┬░C	-0.048000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	2010	2010	┬░C	0.518000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	2011	2011	┬░C	1.095000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	2012	2012	┬░C	1.340000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	2013	2013	┬░C	0.555000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	2014	2014	┬░C	-0.086000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	2015	2015	┬░C	0.394000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	2016	2016	┬░C	1.117000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	2017	2017	┬░C	1.296000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	2018	2018	┬░C	1.202000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	2019	2019	┬░C	1.077000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	2020	2020	┬░C	1.058000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	2021	2021	┬░C	0.968000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	2022	2022	┬░C	1.366000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	2023	2023	┬░C	1.363000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	2024	2024	┬░C	1.025000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7007	July	2025	2025	┬░C	1.109000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1961	1961	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1962	1962	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1963	1963	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1964	1964	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1965	1965	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1966	1966	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1967	1967	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1968	1968	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1969	1969	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1970	1970	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1971	1971	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1972	1972	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1973	1973	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1974	1974	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1975	1975	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1976	1976	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1977	1977	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1978	1978	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1979	1979	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1980	1980	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1981	1981	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1982	1982	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1983	1983	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1984	1984	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1985	1985	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1986	1986	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1987	1987	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1988	1988	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1989	1989	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1990	1990	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1991	1991	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1992	1992	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1993	1993	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1994	1994	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1995	1995	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1996	1996	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1997	1997	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1998	1998	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	1999	1999	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	2000	2000	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	2001	2001	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	2002	2002	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	2003	2003	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	2004	2004	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	2005	2005	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	2006	2006	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	2007	2007	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	2008	2008	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	2009	2009	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	2010	2010	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	2011	2011	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	2012	2012	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	2013	2013	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	2014	2014	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	2015	2015	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	2016	2016	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	2017	2017	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	2018	2018	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	2019	2019	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	2020	2020	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	2021	2021	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	2022	2022	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	2023	2023	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	2024	2024	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7007	July	2025	2025	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1961	1961	┬░C	0.205000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1962	1962	┬░C	0.195000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1963	1963	┬░C	-0.070000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1964	1964	┬░C	-0.646000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1965	1965	┬░C	-0.587000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1966	1966	┬░C	-0.614000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1967	1967	┬░C	-0.235000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1968	1968	┬░C	-0.387000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1969	1969	┬░C	0.125000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1970	1970	┬░C	0.471000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1971	1971	┬░C	-0.086000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1972	1972	┬░C	0.053000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1973	1973	┬░C	0.084000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1974	1974	┬░C	-0.515000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1975	1975	┬░C	-0.223000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1976	1976	┬░C	-0.423000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1977	1977	┬░C	0.382000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1978	1978	┬░C	0.190000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1979	1979	┬░C	-0.139000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1980	1980	┬░C	0.284000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1981	1981	┬░C	0.020000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1982	1982	┬░C	0.036000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1983	1983	┬░C	1.233000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1984	1984	┬░C	0.411000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1985	1985	┬░C	-0.432000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1986	1986	┬░C	-0.272000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1987	1987	┬░C	0.160000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1988	1988	┬░C	0.794000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1989	1989	┬░C	-0.003000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1990	1990	┬░C	0.423000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1991	1991	┬░C	0.400000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1992	1992	┬░C	-0.930000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1993	1993	┬░C	0.096000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1994	1994	┬░C	0.309000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1995	1995	┬░C	1.069000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1996	1996	┬░C	0.038000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1997	1997	┬░C	0.175000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1998	1998	┬░C	0.764000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	1999	1999	┬░C	0.532000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	2000	2000	┬░C	0.693000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	2001	2001	┬░C	1.106000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	2002	2002	┬░C	0.400000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	2003	2003	┬░C	1.269000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	2004	2004	┬░C	-0.209000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	2005	2005	┬░C	0.885000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	2006	2006	┬░C	0.516000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	2007	2007	┬░C	1.556000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	2008	2008	┬░C	0.017000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	2009	2009	┬░C	-0.005000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	2010	2010	┬░C	1.148000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	2011	2011	┬░C	1.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	2012	2012	┬░C	0.898000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	2013	2013	┬░C	0.652000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	2014	2014	┬░C	0.408000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	2015	2015	┬░C	0.487000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	2016	2016	┬░C	1.131000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	2017	2017	┬░C	0.137000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	2018	2018	┬░C	0.776000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	2019	2019	┬░C	1.054000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	2020	2020	┬░C	1.493000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	2021	2021	┬░C	0.929000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	2022	2022	┬░C	1.261000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	2023	2023	┬░C	1.474000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	2024	2024	┬░C	0.942000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7008	August	2025	2025	┬░C	0.859000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1961	1961	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1962	1962	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1963	1963	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1964	1964	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1965	1965	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1966	1966	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1967	1967	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1968	1968	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1969	1969	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1970	1970	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1971	1971	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1972	1972	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1973	1973	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1974	1974	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1975	1975	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1976	1976	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1977	1977	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1978	1978	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1979	1979	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1980	1980	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1981	1981	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1982	1982	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1983	1983	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1984	1984	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1985	1985	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1986	1986	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1987	1987	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1988	1988	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1989	1989	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1990	1990	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1991	1991	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1992	1992	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1993	1993	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1994	1994	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1995	1995	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1996	1996	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1997	1997	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1998	1998	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	1999	1999	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	2000	2000	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	2001	2001	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	2002	2002	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	2003	2003	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	2004	2004	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	2005	2005	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	2006	2006	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	2007	2007	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	2008	2008	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	2009	2009	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	2010	2010	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	2011	2011	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	2012	2012	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	2013	2013	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	2014	2014	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	2015	2015	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	2016	2016	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	2017	2017	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	2018	2018	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	2019	2019	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	2020	2020	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	2021	2021	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	2022	2022	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	2023	2023	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	2024	2024	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7008	August	2025	2025	┬░C	0.349000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1961	1961	┬░C	-0.465000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1962	1962	┬░C	-0.516000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1963	1963	┬░C	0.817000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1964	1964	┬░C	-0.408000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1965	1965	┬░C	-1.043000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1966	1966	┬░C	-0.006000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1967	1967	┬░C	-0.285000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1968	1968	┬░C	-0.535000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1969	1969	┬░C	0.501000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1970	1970	┬░C	-0.408000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1971	1971	┬░C	-0.224000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1972	1972	┬░C	-0.323000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1973	1973	┬░C	-0.111000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1974	1974	┬░C	-0.761000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1975	1975	┬░C	-0.937000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1976	1976	┬░C	-0.154000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1977	1977	┬░C	0.702000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1978	1978	┬░C	0.703000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1979	1979	┬░C	0.802000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1980	1980	┬░C	0.498000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1981	1981	┬░C	-0.076000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1982	1982	┬░C	-0.179000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1983	1983	┬░C	0.068000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1984	1984	┬░C	-0.525000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1985	1985	┬░C	-0.894000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1986	1986	┬░C	-0.293000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1987	1987	┬░C	0.110000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1988	1988	┬░C	-0.095000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1989	1989	┬░C	0.052000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1990	1990	┬░C	1.102000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1991	1991	┬░C	0.335000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1992	1992	┬░C	-0.839000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1993	1993	┬░C	-0.639000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1994	1994	┬░C	0.296000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1995	1995	┬░C	0.543000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1996	1996	┬░C	-0.802000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1997	1997	┬░C	1.165000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1998	1998	┬░C	1.966000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	1999	1999	┬░C	-0.001000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	2000	2000	┬░C	0.196000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	2001	2001	┬░C	0.587000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	2002	2002	┬░C	1.189000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	2003	2003	┬░C	0.031000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	2004	2004	┬░C	0.195000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	2005	2005	┬░C	1.432000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	2006	2006	┬░C	-0.232000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	2007	2007	┬░C	1.071000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	2008	2008	┬░C	0.326000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	2009	2009	┬░C	0.859000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	2010	2010	┬░C	1.075000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	2011	2011	┬░C	0.851000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	2012	2012	┬░C	0.708000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	2013	2013	┬░C	0.901000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	2014	2014	┬░C	0.873000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	2015	2015	┬░C	1.590000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	2016	2016	┬░C	1.314000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	2017	2017	┬░C	0.937000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	2018	2018	┬░C	1.660000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	2019	2019	┬░C	2.045000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	2020	2020	┬░C	0.720000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	2021	2021	┬░C	1.276000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	2022	2022	┬░C	1.711000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	2023	2023	┬░C	1.434000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	2024	2024	┬░C	1.908000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7009	September	2025	2025	┬░C	1.587000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1961	1961	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1962	1962	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1963	1963	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1964	1964	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1965	1965	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1966	1966	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1967	1967	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1968	1968	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1969	1969	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1970	1970	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1971	1971	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1972	1972	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1973	1973	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1974	1974	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1975	1975	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1976	1976	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1977	1977	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1978	1978	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1979	1979	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1980	1980	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1981	1981	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1982	1982	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1983	1983	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1984	1984	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1985	1985	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1986	1986	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1987	1987	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1988	1988	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1989	1989	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1990	1990	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1991	1991	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1992	1992	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1993	1993	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1994	1994	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1995	1995	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1996	1996	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1997	1997	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1998	1998	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	1999	1999	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	2000	2000	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	2001	2001	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	2002	2002	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	2003	2003	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	2004	2004	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	2005	2005	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	2006	2006	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	2007	2007	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	2008	2008	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	2009	2009	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	2010	2010	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	2011	2011	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	2012	2012	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	2013	2013	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	2014	2014	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	2015	2015	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	2016	2016	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	2017	2017	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	2018	2018	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	2019	2019	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	2020	2020	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	2021	2021	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	2022	2022	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	2023	2023	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	2024	2024	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7009	September	2025	2025	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1961	1961	┬░C	-0.403000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1962	1962	┬░C	1.077000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1963	1963	┬░C	2.270000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1964	1964	┬░C	0.017000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1965	1965	┬░C	-0.230000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1966	1966	┬░C	-0.770000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1967	1967	┬░C	-0.184000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1968	1968	┬░C	0.090000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1969	1969	┬░C	-0.732000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1970	1970	┬░C	-1.268000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1971	1971	┬░C	0.370000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1972	1972	┬░C	-0.643000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1973	1973	┬░C	0.768000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1974	1974	┬░C	-0.411000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1975	1975	┬░C	0.131000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1976	1976	┬░C	-1.879000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1977	1977	┬░C	0.039000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1978	1978	┬░C	0.062000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1979	1979	┬░C	1.027000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1980	1980	┬░C	-0.374000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1981	1981	┬░C	-0.649000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1982	1982	┬░C	-0.848000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1983	1983	┬░C	0.123000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1984	1984	┬░C	-0.116000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1985	1985	┬░C	-0.291000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1986	1986	┬░C	0.054000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1987	1987	┬░C	-0.063000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1988	1988	┬░C	-0.534000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1989	1989	┬░C	0.152000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1990	1990	┬░C	-0.131000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1991	1991	┬░C	0.398000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1992	1992	┬░C	-0.282000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1993	1993	┬░C	-0.082000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1994	1994	┬░C	-0.168000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1995	1995	┬░C	0.360000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1996	1996	┬░C	-0.960000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1997	1997	┬░C	-0.542000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1998	1998	┬░C	0.683000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	1999	1999	┬░C	0.053000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	2000	2000	┬░C	0.370000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	2001	2001	┬░C	-0.244000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	2002	2002	┬░C	-0.344000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	2003	2003	┬░C	1.643000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	2004	2004	┬░C	0.928000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	2005	2005	┬░C	0.751000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	2006	2006	┬░C	-0.055000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	2007	2007	┬░C	1.198000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	2008	2008	┬░C	-0.596000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	2009	2009	┬░C	-1.034000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	2010	2010	┬░C	1.099000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	2011	2011	┬░C	0.704000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	2012	2012	┬░C	-0.013000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	2013	2013	┬░C	0.582000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	2014	2014	┬░C	1.315000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	2015	2015	┬░C	1.948000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	2016	2016	┬░C	2.036000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	2017	2017	┬░C	1.220000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	2018	2018	┬░C	0.655000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	2019	2019	┬░C	-0.281000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	2020	2020	┬░C	0.483000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	2021	2021	┬░C	1.517000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	2022	2022	┬░C	0.818000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	2023	2023	┬░C	1.169000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	2024	2024	┬░C	2.380000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7010	October	2025	2025	┬░C	1.831000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1961	1961	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1962	1962	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1963	1963	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1964	1964	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1965	1965	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1966	1966	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1967	1967	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1968	1968	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1969	1969	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1970	1970	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1971	1971	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1972	1972	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1973	1973	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1974	1974	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1975	1975	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1976	1976	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1977	1977	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1978	1978	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1979	1979	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1980	1980	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1981	1981	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1982	1982	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1983	1983	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1984	1984	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1985	1985	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1986	1986	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1987	1987	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1988	1988	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1989	1989	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1990	1990	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1991	1991	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1992	1992	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1993	1993	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1994	1994	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1995	1995	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1996	1996	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1997	1997	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1998	1998	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	1999	1999	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	2000	2000	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	2001	2001	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	2002	2002	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	2003	2003	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	2004	2004	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	2005	2005	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	2006	2006	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	2007	2007	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	2008	2008	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	2009	2009	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	2010	2010	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	2011	2011	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	2012	2012	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	2013	2013	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	2014	2014	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	2015	2015	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	2016	2016	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	2017	2017	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	2018	2018	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	2019	2019	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	2020	2020	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	2021	2021	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	2022	2022	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	2023	2023	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	2024	2024	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7010	October	2025	2025	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1961	1961	┬░C	-0.696000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1962	1962	┬░C	0.771000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1963	1963	┬░C	0.135000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1964	1964	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1965	1965	┬░C	1.575000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1966	1966	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1967	1967	┬░C	0.233000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1968	1968	┬░C	-0.164000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1969	1969	┬░C	-0.330000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1970	1970	┬░C	0.206000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1971	1971	┬░C	-0.253000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1972	1972	┬░C	-1.044000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1973	1973	┬░C	0.148000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1974	1974	┬░C	0.010000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1975	1975	┬░C	-0.373000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1976	1976	┬░C	-0.881000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1977	1977	┬░C	-0.088000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1978	1978	┬░C	0.420000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1979	1979	┬░C	0.241000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1980	1980	┬░C	0.648000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1981	1981	┬░C	1.437000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1982	1982	┬░C	-0.244000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1983	1983	┬░C	0.966000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1984	1984	┬░C	-0.375000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1985	1985	┬░C	-1.154000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1986	1986	┬░C	-0.148000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1987	1987	┬░C	0.985000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1988	1988	┬░C	0.079000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1989	1989	┬░C	-0.270000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1990	1990	┬░C	0.702000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1991	1991	┬░C	-1.182000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1992	1992	┬░C	-0.547000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1993	1993	┬░C	-0.722000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1994	1994	┬░C	-0.109000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1995	1995	┬░C	-0.247000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1996	1996	┬░C	-0.907000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1997	1997	┬░C	0.196000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1998	1998	┬░C	1.692000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	1999	1999	┬░C	2.386000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	2000	2000	┬░C	-0.964000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	2001	2001	┬░C	2.270000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	2002	2002	┬░C	1.200000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	2003	2003	┬░C	0.569000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	2004	2004	┬░C	1.429000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	2005	2005	┬░C	0.787000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	2006	2006	┬░C	0.512000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	2007	2007	┬░C	1.710000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	2008	2008	┬░C	0.697000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	2009	2009	┬░C	1.404000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	2010	2010	┬░C	0.793000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	2011	2011	┬░C	0.087000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	2012	2012	┬░C	0.438000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	2013	2013	┬░C	0.133000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	2014	2014	┬░C	-0.340000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	2015	2015	┬░C	1.761000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	2016	2016	┬░C	2.886000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	2017	2017	┬░C	1.800000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	2018	2018	┬░C	-0.043000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	2019	2019	┬░C	0.475000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	2020	2020	┬░C	2.299000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	2021	2021	┬░C	0.707000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	2022	2022	┬░C	0.107000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	2023	2023	┬░C	1.898000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	2024	2024	┬░C	1.703000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7011	November	2025	2025	┬░C	2.627000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1961	1961	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1962	1962	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1963	1963	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1964	1964	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1965	1965	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1966	1966	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1967	1967	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1968	1968	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1969	1969	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1970	1970	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1971	1971	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1972	1972	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1973	1973	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1974	1974	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1975	1975	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1976	1976	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1977	1977	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1978	1978	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1979	1979	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1980	1980	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1981	1981	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1982	1982	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1983	1983	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1984	1984	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1985	1985	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1986	1986	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1987	1987	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1988	1988	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1989	1989	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1990	1990	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1991	1991	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1992	1992	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1993	1993	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1994	1994	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1995	1995	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1996	1996	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1997	1997	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1998	1998	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	1999	1999	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	2000	2000	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	2001	2001	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	2002	2002	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	2003	2003	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	2004	2004	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	2005	2005	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	2006	2006	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	2007	2007	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	2008	2008	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	2009	2009	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	2010	2010	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	2011	2011	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	2012	2012	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	2013	2013	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	2014	2014	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	2015	2015	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	2016	2016	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	2017	2017	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	2018	2018	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	2019	2019	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	2020	2020	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	2021	2021	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	2022	2022	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	2023	2023	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	2024	2024	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7011	November	2025	2025	┬░C	0.843000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1961	1961	┬░C	-1.672000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1962	1962	┬░C	0.463000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1963	1963	┬░C	-1.212000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1964	1964	┬░C	-1.346000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1965	1965	┬░C	1.058000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1966	1966	┬░C	-0.294000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1967	1967	┬░C	0.091000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1968	1968	┬░C	-1.733000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1969	1969	┬░C	1.321000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1970	1970	┬░C	0.174000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1971	1971	┬░C	0.675000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1972	1972	┬░C	-1.014000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1973	1973	┬░C	0.694000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1974	1974	┬░C	0.016000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1975	1975	┬░C	0.120000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1976	1976	┬░C	-0.679000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1977	1977	┬░C	-0.052000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1978	1978	┬░C	-0.546000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1979	1979	┬░C	0.941000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1980	1980	┬░C	-0.012000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1981	1981	┬░C	0.513000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1982	1982	┬░C	1.955000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1983	1983	┬░C	-2.452000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1984	1984	┬░C	1.238000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1985	1985	┬░C	-0.411000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1986	1986	┬░C	1.875000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1987	1987	┬░C	0.885000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1988	1988	┬░C	0.826000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1989	1989	┬░C	-1.590000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1990	1990	┬░C	-0.870000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1991	1991	┬░C	1.288000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1992	1992	┬░C	-0.419000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1993	1993	┬░C	1.379000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1994	1994	┬░C	1.421000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1995	1995	┬░C	0.453000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1996	1996	┬░C	0.329000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1997	1997	┬░C	0.537000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1998	1998	┬░C	1.290000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	1999	1999	┬░C	0.847000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	2000	2000	┬░C	-0.867000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	2001	2001	┬░C	1.201000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	2002	2002	┬░C	1.935000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	2003	2003	┬░C	1.184000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	2004	2004	┬░C	1.440000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	2005	2005	┬░C	0.895000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	2006	2006	┬░C	2.187000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	2007	2007	┬░C	0.654000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	2008	2008	┬░C	-0.097000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	2009	2009	┬░C	-0.594000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	2010	2010	┬░C	-0.621000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	2011	2011	┬░C	1.797000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	2012	2012	┬░C	1.039000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	2013	2013	┬░C	-0.275000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	2014	2014	┬░C	2.849000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	2015	2015	┬░C	3.150000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	2016	2016	┬░C	0.463000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	2017	2017	┬░C	2.146000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	2018	2018	┬░C	1.740000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	2019	2019	┬░C	1.983000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	2020	2020	┬░C	1.966000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	2021	2021	┬░C	3.155000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	2022	2022	┬░C	0.583000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	2023	2023	┬░C	3.409000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	2024	2024	┬░C	3.402000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7012	December	2025	2025	┬░C	1.705000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1961	1961	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1962	1962	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1963	1963	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1964	1964	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1965	1965	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1966	1966	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1967	1967	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1968	1968	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1969	1969	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1970	1970	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1971	1971	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1972	1972	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1973	1973	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1974	1974	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1975	1975	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1976	1976	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1977	1977	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1978	1978	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1979	1979	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1980	1980	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1981	1981	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1982	1982	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1983	1983	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1984	1984	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1985	1985	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1986	1986	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1987	1987	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1988	1988	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1989	1989	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1990	1990	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1991	1991	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1992	1992	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1993	1993	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1994	1994	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1995	1995	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1996	1996	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1997	1997	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1998	1998	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	1999	1999	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	2000	2000	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	2001	2001	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	2002	2002	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	2003	2003	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	2004	2004	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	2005	2005	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	2006	2006	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	2007	2007	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	2008	2008	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	2009	2009	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	2010	2010	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	2011	2011	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	2012	2012	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	2013	2013	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	2014	2014	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	2015	2015	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	2016	2016	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	2017	2017	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	2018	2018	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	2019	2019	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	2020	2020	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	2021	2021	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	2022	2022	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	2023	2023	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	2024	2024	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7012	December	2025	2025	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1961	1961	┬░C	0.759000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1962	1962	┬░C	-0.339000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1963	1963	┬░C	-0.047000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1964	1964	┬░C	-0.443000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1965	1965	┬░C	-0.633000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1966	1966	┬░C	-0.528000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1967	1967	┬░C	0.335000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1968	1968	┬░C	-0.183000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1969	1969	┬░C	-0.888000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1970	1970	┬░C	0.378000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1971	1971	┬░C	-0.506000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1972	1972	┬░C	-0.056000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1973	1973	┬░C	-0.490000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1974	1974	┬░C	0.207000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1975	1975	┬░C	0.082000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1976	1976	┬░C	0.681000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1977	1977	┬░C	0.001000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1978	1978	┬░C	-0.830000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1979	1979	┬░C	-2.143000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1980	1980	┬░C	0.638000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1981	1981	┬░C	1.589000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1982	1982	┬░C	-0.498000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1983	1983	┬░C	1.716000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1984	1984	┬░C	-0.628000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1985	1985	┬░C	-0.026000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1986	1986	┬░C	1.269000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1987	1987	┬░C	1.807000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1988	1988	┬░C	0.399000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1989	1989	┬░C	0.283000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1990	1990	┬░C	0.395000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1991	1991	┬░C	0.700000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1992	1992	┬░C	1.921000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1993	1993	┬░C	-0.072000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1994	1994	┬░C	0.317000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1995	1995	┬░C	1.745000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1996	1996	┬░C	0.359000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1997	1997	┬░C	0.831000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1998	1998	┬░C	1.892000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	1999	1999	┬░C	1.499000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	2000	2000	┬░C	2.059000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	2001	2001	┬░C	0.808000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	2002	2002	┬░C	1.872000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	2003	2003	┬░C	1.590000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	2004	2004	┬░C	0.606000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	2005	2005	┬░C	1.939000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	2006	2006	┬░C	1.915000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	2007	2007	┬░C	0.995000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	2008	2008	┬░C	0.359000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	2009	2009	┬░C	0.582000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	2010	2010	┬░C	-0.066000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	2011	2011	┬░C	0.000000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	2012	2012	┬░C	1.950000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	2013	2013	┬░C	1.281000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	2014	2014	┬░C	0.474000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	2015	2015	┬░C	1.788000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	2016	2016	┬░C	3.203000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	2017	2017	┬░C	2.033000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	2018	2018	┬░C	1.845000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	2019	2019	┬░C	1.312000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	2020	2020	┬░C	1.576000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	2021	2021	┬░C	1.121000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	2022	2022	┬░C	1.434000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	2023	2023	┬░C	1.788000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	2024	2024	┬░C	2.830000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7016	DecΓÇôJanΓÇôFeb	2025	2025	┬░C	1.938000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1961	1961	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1962	1962	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1963	1963	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1964	1964	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1965	1965	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1966	1966	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1967	1967	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1968	1968	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1969	1969	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1970	1970	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1971	1971	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1972	1972	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1973	1973	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1974	1974	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1975	1975	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1976	1976	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1977	1977	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1978	1978	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1979	1979	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1980	1980	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1981	1981	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1982	1982	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1983	1983	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1984	1984	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1985	1985	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1986	1986	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1987	1987	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1988	1988	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1989	1989	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1990	1990	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1991	1991	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1992	1992	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1993	1993	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1994	1994	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1995	1995	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1996	1996	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1997	1997	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1998	1998	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	1999	1999	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	2000	2000	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	2001	2001	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	2002	2002	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	2003	2003	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	2004	2004	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	2005	2005	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	2006	2006	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	2007	2007	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	2008	2008	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	2009	2009	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	2010	2010	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	2011	2011	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	2012	2012	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	2013	2013	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	2014	2014	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	2015	2015	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	2016	2016	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	2017	2017	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	2018	2018	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	2019	2019	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	2020	2020	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	2021	2021	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	2022	2022	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	2023	2023	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	2024	2024	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7016	DecΓÇôJanΓÇôFeb	2025	2025	┬░C	0.719000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1961	1961	┬░C	-0.302000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1962	1962	┬░C	-0.008000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1963	1963	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1964	1964	┬░C	-0.521000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1965	1965	┬░C	-0.188000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1966	1966	┬░C	-0.262000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1967	1967	┬░C	0.359000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1968	1968	┬░C	0.219000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1969	1969	┬░C	0.075000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1970	1970	┬░C	-0.153000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1971	1971	┬░C	-1.043000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1972	1972	┬░C	-0.104000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1973	1973	┬░C	0.115000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1974	1974	┬░C	0.694000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1975	1975	┬░C	-0.919000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1976	1976	┬░C	0.169000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1977	1977	┬░C	0.774000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1978	1978	┬░C	0.430000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1979	1979	┬░C	0.335000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1980	1980	┬░C	0.318000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1981	1981	┬░C	1.402000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1982	1982	┬░C	-0.111000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1983	1983	┬░C	-0.323000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1984	1984	┬░C	-0.149000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1985	1985	┬░C	0.879000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1986	1986	┬░C	0.951000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1987	1987	┬░C	1.172000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1988	1988	┬░C	0.813000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1989	1989	┬░C	0.833000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1990	1990	┬░C	1.213000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1991	1991	┬░C	1.211000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1992	1992	┬░C	0.894000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1993	1993	┬░C	0.689000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1994	1994	┬░C	0.990000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1995	1995	┬░C	0.263000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1996	1996	┬░C	0.209000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1997	1997	┬░C	0.249000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1998	1998	┬░C	1.126000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	1999	1999	┬░C	0.360000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	2000	2000	┬░C	1.677000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	2001	2001	┬░C	0.812000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	2002	2002	┬░C	0.378000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	2003	2003	┬░C	0.865000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	2004	2004	┬░C	1.848000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	2005	2005	┬░C	0.840000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	2006	2006	┬░C	1.162000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	2007	2007	┬░C	1.217000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	2008	2008	┬░C	0.135000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	2009	2009	┬░C	0.593000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	2010	2010	┬░C	1.012000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	2011	2011	┬░C	0.579000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	2012	2012	┬░C	2.404000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	2013	2013	┬░C	-0.214000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	2014	2014	┬░C	0.693000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	2015	2015	┬░C	1.733000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	2016	2016	┬░C	2.188000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	2017	2017	┬░C	1.451000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	2018	2018	┬░C	1.253000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	2019	2019	┬░C	1.035000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	2020	2020	┬░C	1.296000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	2021	2021	┬░C	0.984000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	2022	2022	┬░C	1.115000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	2023	2023	┬░C	0.408000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	2024	2024	┬░C	1.674000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7017	MarΓÇôAprΓÇôMay	2025	2025	┬░C	1.932000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1961	1961	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1962	1962	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1963	1963	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1964	1964	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1965	1965	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1966	1966	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1967	1967	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1968	1968	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1969	1969	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1970	1970	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1971	1971	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1972	1972	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1973	1973	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1974	1974	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1975	1975	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1976	1976	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1977	1977	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1978	1978	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1979	1979	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1980	1980	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1981	1981	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1982	1982	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1983	1983	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1984	1984	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1985	1985	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1986	1986	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1987	1987	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1988	1988	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1989	1989	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1990	1990	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1991	1991	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1992	1992	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1993	1993	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1994	1994	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1995	1995	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1996	1996	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1997	1997	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1998	1998	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	1999	1999	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	2000	2000	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	2001	2001	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	2002	2002	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	2003	2003	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	2004	2004	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	2005	2005	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	2006	2006	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	2007	2007	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	2008	2008	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	2009	2009	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	2010	2010	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	2011	2011	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	2012	2012	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	2013	2013	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	2014	2014	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	2015	2015	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	2016	2016	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	2017	2017	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	2018	2018	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	2019	2019	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	2020	2020	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	2021	2021	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	2022	2022	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	2023	2023	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	2024	2024	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7017	MarΓÇôAprΓÇôMay	2025	2025	┬░C	0.450000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1961	1961	┬░C	0.079000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1962	1962	┬░C	-0.215000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1963	1963	┬░C	-0.108000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1964	1964	┬░C	-0.147000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1965	1965	┬░C	-0.734000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1966	1966	┬░C	-0.054000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1967	1967	┬░C	-0.318000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1968	1968	┬░C	-0.159000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1969	1969	┬░C	-0.070000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1970	1970	┬░C	0.181000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1971	1971	┬░C	-0.070000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1972	1972	┬░C	-0.213000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1973	1973	┬░C	-0.011000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1974	1974	┬░C	-0.156000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1975	1975	┬░C	-0.257000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1976	1976	┬░C	-0.358000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1977	1977	┬░C	0.592000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1978	1978	┬░C	0.158000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1979	1979	┬░C	-0.134000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1980	1980	┬░C	0.475000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1981	1981	┬░C	0.280000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1982	1982	┬░C	-0.314000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1983	1983	┬░C	0.388000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1984	1984	┬░C	0.174000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1985	1985	┬░C	-0.172000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1986	1986	┬░C	0.251000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1987	1987	┬░C	0.347000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1988	1988	┬░C	0.901000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1989	1989	┬░C	0.166000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1990	1990	┬░C	0.535000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1991	1991	┬░C	0.364000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1992	1992	┬░C	-0.668000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1993	1993	┬░C	-0.095000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1994	1994	┬░C	0.567000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1995	1995	┬░C	0.338000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1996	1996	┬░C	0.304000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1997	1997	┬░C	0.203000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1998	1998	┬░C	0.637000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	1999	1999	┬░C	0.359000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	2000	2000	┬░C	0.411000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	2001	2001	┬░C	0.665000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	2002	2002	┬░C	0.886000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	2003	2003	┬░C	0.759000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	2004	2004	┬░C	0.148000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	2005	2005	┬░C	0.849000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	2006	2006	┬░C	0.968000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	2007	2007	┬░C	1.061000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	2008	2008	┬░C	0.226000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	2009	2009	┬░C	0.036000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	2010	2010	┬░C	0.893000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	2011	2011	┬░C	1.038000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	2012	2012	┬░C	1.109000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	2013	2013	┬░C	0.867000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	2014	2014	┬░C	0.273000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	2015	2015	┬░C	0.853000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	2016	2016	┬░C	1.353000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	2017	2017	┬░C	0.857000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	2018	2018	┬░C	1.162000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	2019	2019	┬░C	0.942000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	2020	2020	┬░C	1.188000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	2021	2021	┬░C	1.325000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	2022	2022	┬░C	1.368000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	2023	2023	┬░C	1.081000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	2024	2024	┬░C	1.288000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7018	JunΓÇôJulΓÇôAug	2025	2025	┬░C	1.147000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1961	1961	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1962	1962	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1963	1963	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1964	1964	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1965	1965	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1966	1966	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1967	1967	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1968	1968	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1969	1969	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1970	1970	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1971	1971	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1972	1972	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1973	1973	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1974	1974	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1975	1975	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1976	1976	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1977	1977	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1978	1978	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1979	1979	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1980	1980	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1981	1981	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1982	1982	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1983	1983	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1984	1984	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1985	1985	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1986	1986	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1987	1987	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1988	1988	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1989	1989	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1990	1990	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1991	1991	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1992	1992	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1993	1993	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1994	1994	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1995	1995	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1996	1996	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1997	1997	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1998	1998	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	1999	1999	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	2000	2000	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	2001	2001	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	2002	2002	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	2003	2003	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	2004	2004	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	2005	2005	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	2006	2006	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	2007	2007	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	2008	2008	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	2009	2009	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	2010	2010	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	2011	2011	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	2012	2012	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	2013	2013	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	2014	2014	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	2015	2015	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	2016	2016	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	2017	2017	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	2018	2018	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	2019	2019	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	2020	2020	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	2021	2021	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	2022	2022	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	2023	2023	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	2024	2024	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7018	JunΓÇôJulΓÇôAug	2025	2025	┬░C	0.286000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1961	1961	┬░C	-0.521000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1962	1962	┬░C	0.444000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1963	1963	┬░C	1.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1964	1964	┬░C	-0.028000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1965	1965	┬░C	0.101000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1966	1966	┬░C	-0.019000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1967	1967	┬░C	-0.079000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1968	1968	┬░C	-0.203000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1969	1969	┬░C	-0.187000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1970	1970	┬░C	-0.490000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1971	1971	┬░C	-0.036000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1972	1972	┬░C	-0.670000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1973	1973	┬░C	0.268000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1974	1974	┬░C	-0.387000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1975	1975	┬░C	-0.393000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1976	1976	┬░C	-0.971000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1977	1977	┬░C	0.218000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1978	1978	┬░C	0.395000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1979	1979	┬░C	0.690000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1980	1980	┬░C	0.257000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1981	1981	┬░C	0.237000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1982	1982	┬░C	-0.424000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1983	1983	┬░C	0.386000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1984	1984	┬░C	-0.339000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1985	1985	┬░C	-0.780000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1986	1986	┬░C	-0.129000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1987	1987	┬░C	0.344000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1988	1988	┬░C	-0.183000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1989	1989	┬░C	-0.022000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1990	1990	┬░C	0.558000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1991	1991	┬░C	-0.150000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1992	1992	┬░C	-0.556000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1993	1993	┬░C	-0.481000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1994	1994	┬░C	0.006000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1995	1995	┬░C	0.219000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1996	1996	┬░C	-0.890000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1997	1997	┬░C	0.273000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1998	1998	┬░C	1.447000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	1999	1999	┬░C	0.813000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	2000	2000	┬░C	-0.133000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	2001	2001	┬░C	0.871000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	2002	2002	┬░C	0.682000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	2003	2003	┬░C	0.748000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	2004	2004	┬░C	0.851000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	2005	2005	┬░C	0.990000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	2006	2006	┬░C	0.075000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	2007	2007	┬░C	1.326000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	2008	2008	┬░C	0.142000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	2009	2009	┬░C	0.410000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	2010	2010	┬░C	0.989000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	2011	2011	┬░C	0.547000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	2012	2012	┬░C	0.378000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	2013	2013	┬░C	0.539000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	2014	2014	┬░C	0.616000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	2015	2015	┬░C	1.766000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	2016	2016	┬░C	2.079000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	2017	2017	┬░C	1.319000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	2018	2018	┬░C	0.757000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	2019	2019	┬░C	0.746000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	2020	2020	┬░C	1.167000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	2021	2021	┬░C	1.167000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	2022	2022	┬░C	0.879000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	2023	2023	┬░C	1.500000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	2024	2024	┬░C	1.997000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7019	SepΓÇôOctΓÇôNov	2025	2025	┬░C	2.015000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1961	1961	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1962	1962	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1963	1963	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1964	1964	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1965	1965	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1966	1966	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1967	1967	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1968	1968	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1969	1969	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1970	1970	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1971	1971	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1972	1972	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1973	1973	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1974	1974	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1975	1975	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1976	1976	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1977	1977	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1978	1978	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1979	1979	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1980	1980	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1981	1981	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1982	1982	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1983	1983	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1984	1984	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1985	1985	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1986	1986	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1987	1987	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1988	1988	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1989	1989	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1990	1990	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1991	1991	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1992	1992	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1993	1993	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1994	1994	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1995	1995	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1996	1996	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1997	1997	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1998	1998	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	1999	1999	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	2000	2000	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	2001	2001	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	2002	2002	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	2003	2003	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	2004	2004	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	2005	2005	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	2006	2006	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	2007	2007	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	2008	2008	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	2009	2009	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	2010	2010	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	2011	2011	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	2012	2012	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	2013	2013	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	2014	2014	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	2015	2015	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	2016	2016	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	2017	2017	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	2018	2018	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	2019	2019	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	2020	2020	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	2021	2021	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	2022	2022	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	2023	2023	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	2024	2024	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7019	SepΓÇôOctΓÇôNov	2025	2025	┬░C	0.503000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1961	1961	┬░C	0.004000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1962	1962	┬░C	-0.030000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1963	1963	┬░C	0.423000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1964	1964	┬░C	-0.285000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1965	1965	┬░C	-0.363000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1966	1966	┬░C	-0.216000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1967	1967	┬░C	0.074000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1968	1968	┬░C	-0.082000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1969	1969	┬░C	-0.268000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1970	1970	┬░C	-0.021000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1971	1971	┬░C	-0.414000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1972	1972	┬░C	-0.261000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1973	1973	┬░C	-0.029000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1974	1974	┬░C	0.089000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1975	1975	┬░C	-0.372000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1976	1976	┬░C	-0.120000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1977	1977	┬░C	0.396000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1978	1978	┬░C	0.038000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1979	1979	┬░C	-0.313000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1980	1980	┬░C	0.422000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1981	1981	┬░C	0.877000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1982	1982	┬░C	-0.337000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1983	1983	┬░C	0.542000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1984	1984	┬░C	-0.235000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1985	1985	┬░C	-0.025000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1986	1986	┬░C	0.585000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1987	1987	┬░C	0.917000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1988	1988	┬░C	0.482000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1989	1989	┬░C	0.315000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1990	1990	┬░C	0.675000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1991	1991	┬░C	0.531000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1992	1992	┬░C	0.398000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1993	1993	┬░C	0.010000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1994	1994	┬░C	0.470000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1995	1995	┬░C	0.641000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1996	1996	┬░C	-0.005000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1997	1997	┬░C	0.389000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1998	1998	┬░C	1.276000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	1999	1999	┬░C	0.758000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	2000	2000	┬░C	1.004000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	2001	2001	┬░C	0.789000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	2002	2002	┬░C	0.955000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	2003	2003	┬░C	0.990000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	2004	2004	┬░C	0.863000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	2005	2005	┬░C	1.155000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	2006	2006	┬░C	1.030000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	2007	2007	┬░C	1.150000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	2008	2008	┬░C	0.215000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	2009	2009	┬░C	0.405000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	2010	2010	┬░C	0.707000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	2011	2011	┬░C	0.541000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	2012	2012	┬░C	1.460000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	2013	2013	┬░C	0.618000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	2014	2014	┬░C	0.514000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	2015	2015	┬░C	1.535000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	2016	2016	┬░C	2.206000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	2017	2017	┬░C	1.415000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	2018	2018	┬░C	1.254000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	2019	2019	┬░C	1.009000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	2020	2020	┬░C	1.307000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	2021	2021	┬░C	1.149000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	2022	2022	┬░C	1.199000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	2023	2023	┬░C	1.194000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	2024	2024	┬░C	1.947000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7020	Meteorological year	2025	2025	┬░C	1.758000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1961	1961	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1962	1962	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1963	1963	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1964	1964	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1965	1965	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1966	1966	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1967	1967	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1968	1968	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1969	1969	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1970	1970	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1971	1971	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1972	1972	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1973	1973	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1974	1974	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1975	1975	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1976	1976	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1977	1977	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1978	1978	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1979	1979	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1980	1980	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1981	1981	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1982	1982	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1983	1983	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1984	1984	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1985	1985	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1986	1986	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1987	1987	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1988	1988	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1989	1989	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1990	1990	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1991	1991	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1992	1992	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1993	1993	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1994	1994	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1995	1995	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1996	1996	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1997	1997	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1998	1998	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	1999	1999	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	2000	2000	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	2001	2001	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	2002	2002	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	2003	2003	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	2004	2004	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	2005	2005	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	2006	2006	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	2007	2007	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	2008	2008	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	2009	2009	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	2010	2010	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	2011	2011	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	2012	2012	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	2013	2013	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	2014	2014	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	2015	2015	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	2016	2016	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	2017	2017	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	2018	2018	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	2019	2019	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	2020	2020	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	2021	2021	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	2022	2022	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	2023	2023	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	2024	2024	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	6078	Standard Deviation	7020	Meteorological year	2025	2025	┬░C	0.306000	E	Estimated value
ET	Temperature change on land	840	United States of America	7271	Temperature change	7001	January	2023	2023	┬░C	3.363000	E	Estimated value
\.


--
-- Name: climate_report_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.climate_report_id_seq', 3, true);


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

\unrestrict 9aLuiIshGzZjmdYs7QiXYVfc22FhrR1yaab9VKoqJxkFtcFh2YJIzeTbBi3gtpQ


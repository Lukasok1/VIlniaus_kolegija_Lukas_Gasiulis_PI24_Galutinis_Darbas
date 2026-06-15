--
-- PostgreSQL database cluster dump
--

-- Started on 2026-06-15 16:54:16

\restrict kjkMmh4nZRWiI7EeIcsl2rdcLU7eCSgsSVVcmk5hGLek5YCCVKuncsiuhwJozQ7

SET default_transaction_read_only = off;

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;

--
-- Roles
--

CREATE ROLE postgres;
ALTER ROLE postgres WITH SUPERUSER INHERIT CREATEROLE CREATEDB LOGIN REPLICATION BYPASSRLS PASSWORD 'SCRAM-SHA-256$4096:HXELYzBjAF0Rs6MScNHcRA==$4FLbEOpuD9arT2ocIgxWE++q5CkgZOnjNkR3+k5+WD4=:s9E6RPvhM3A8t4vfKoN6D/G4ePUt47ex01Ley5RdBIc=';

--
-- User Configurations
--








\unrestrict kjkMmh4nZRWiI7EeIcsl2rdcLU7eCSgsSVVcmk5hGLek5YCCVKuncsiuhwJozQ7

--
-- Databases
--

--
-- Database "template1" dump
--

\connect template1

--
-- PostgreSQL database dump
--

\restrict CE6Rhbl8BOfA1isZaTSwRSvkiPaV6k4tQ6GsNpMyrAlXEeDS5er5LbF7DKEVEAF

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

-- Started on 2026-06-15 16:54:16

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

-- Completed on 2026-06-15 16:54:16

--
-- PostgreSQL database dump complete
--

\unrestrict CE6Rhbl8BOfA1isZaTSwRSvkiPaV6k4tQ6GsNpMyrAlXEeDS5er5LbF7DKEVEAF

--
-- Database "humanitarian_db" dump
--

--
-- PostgreSQL database dump
--

\restrict bivs2WxjEp7KuSjRSBoASpibisBbYdcdTGmlnbNQxyJzVRymz8VhhcFiNMqMEjl

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

-- Started on 2026-06-15 16:54:16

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
-- TOC entry 5073 (class 1262 OID 16388)
-- Name: humanitarian_db; Type: DATABASE; Schema: -; Owner: postgres
--

CREATE DATABASE humanitarian_db WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'English_United States.1252';


ALTER DATABASE humanitarian_db OWNER TO postgres;

\unrestrict bivs2WxjEp7KuSjRSBoASpibisBbYdcdTGmlnbNQxyJzVRymz8VhhcFiNMqMEjl
\connect humanitarian_db
\restrict bivs2WxjEp7KuSjRSBoASpibisBbYdcdTGmlnbNQxyJzVRymz8VhhcFiNMqMEjl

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
-- TOC entry 220 (class 1259 OID 16390)
-- Name: aid_requests; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.aid_requests (
    id bigint NOT NULL,
    description character varying(255) NOT NULL,
    status character varying(255) NOT NULL,
    delivery_id bigint,
    disaster_event_id bigint NOT NULL,
    CONSTRAINT aid_requests_status_check CHECK (((status)::text = ANY ((ARRAY['REPORTED'::character varying, 'VERIFIED'::character varying, 'PROCESSING'::character varying, 'COMPLETED'::character varying])::text[])))
);


ALTER TABLE public.aid_requests OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16389)
-- Name: aid_requests_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.aid_requests_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.aid_requests_id_seq OWNER TO postgres;

--
-- TOC entry 5074 (class 0 OID 0)
-- Dependencies: 219
-- Name: aid_requests_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.aid_requests_id_seq OWNED BY public.aid_requests.id;


--
-- TOC entry 222 (class 1259 OID 16404)
-- Name: countries; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.countries (
    id bigint NOT NULL,
    iso_code character varying(2) NOT NULL,
    name character varying(255) NOT NULL
);


ALTER TABLE public.countries OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16403)
-- Name: countries_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.countries_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.countries_id_seq OWNER TO postgres;

--
-- TOC entry 5075 (class 0 OID 0)
-- Dependencies: 221
-- Name: countries_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.countries_id_seq OWNED BY public.countries.id;


--
-- TOC entry 224 (class 1259 OID 16414)
-- Name: deliveries; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.deliveries (
    id bigint NOT NULL,
    status character varying(255) NOT NULL,
    updated_time timestamp(6) without time zone,
    vehicle_info character varying(255),
    CONSTRAINT deliveries_status_check CHECK (((status)::text = ANY ((ARRAY['PENDING'::character varying, 'IN_PROGRESS'::character varying, 'DELIVERED'::character varying, 'CANCELLED'::character varying])::text[])))
);


ALTER TABLE public.deliveries OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16413)
-- Name: deliveries_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.deliveries_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.deliveries_id_seq OWNER TO postgres;

--
-- TOC entry 5076 (class 0 OID 0)
-- Dependencies: 223
-- Name: deliveries_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.deliveries_id_seq OWNED BY public.deliveries.id;


--
-- TOC entry 226 (class 1259 OID 16426)
-- Name: disaster_events; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.disaster_events (
    id bigint NOT NULL,
    date_time timestamp(6) without time zone,
    description character varying(2000),
    title character varying(255) NOT NULL,
    country_id bigint NOT NULL
);


ALTER TABLE public.disaster_events OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 16425)
-- Name: disaster_events_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.disaster_events_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.disaster_events_id_seq OWNER TO postgres;

--
-- TOC entry 5077 (class 0 OID 0)
-- Dependencies: 225
-- Name: disaster_events_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.disaster_events_id_seq OWNED BY public.disaster_events.id;


--
-- TOC entry 228 (class 1259 OID 16438)
-- Name: organizations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.organizations (
    id bigint NOT NULL,
    contact_email character varying(255),
    name character varying(255) NOT NULL
);


ALTER TABLE public.organizations OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 16437)
-- Name: organizations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.organizations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.organizations_id_seq OWNER TO postgres;

--
-- TOC entry 5078 (class 0 OID 0)
-- Dependencies: 227
-- Name: organizations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.organizations_id_seq OWNED BY public.organizations.id;


--
-- TOC entry 230 (class 1259 OID 16449)
-- Name: volunteers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.volunteers (
    id bigint NOT NULL,
    full_name character varying(255) NOT NULL,
    skills character varying(255),
    organization_id bigint
);


ALTER TABLE public.volunteers OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 16448)
-- Name: volunteers_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.volunteers_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.volunteers_id_seq OWNER TO postgres;

--
-- TOC entry 5079 (class 0 OID 0)
-- Dependencies: 229
-- Name: volunteers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.volunteers_id_seq OWNED BY public.volunteers.id;


--
-- TOC entry 4881 (class 2604 OID 16393)
-- Name: aid_requests id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.aid_requests ALTER COLUMN id SET DEFAULT nextval('public.aid_requests_id_seq'::regclass);


--
-- TOC entry 4882 (class 2604 OID 16407)
-- Name: countries id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.countries ALTER COLUMN id SET DEFAULT nextval('public.countries_id_seq'::regclass);


--
-- TOC entry 4883 (class 2604 OID 16417)
-- Name: deliveries id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.deliveries ALTER COLUMN id SET DEFAULT nextval('public.deliveries_id_seq'::regclass);


--
-- TOC entry 4884 (class 2604 OID 16429)
-- Name: disaster_events id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.disaster_events ALTER COLUMN id SET DEFAULT nextval('public.disaster_events_id_seq'::regclass);


--
-- TOC entry 4885 (class 2604 OID 16441)
-- Name: organizations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.organizations ALTER COLUMN id SET DEFAULT nextval('public.organizations_id_seq'::regclass);


--
-- TOC entry 4886 (class 2604 OID 16452)
-- Name: volunteers id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.volunteers ALTER COLUMN id SET DEFAULT nextval('public.volunteers_id_seq'::regclass);


--
-- TOC entry 5057 (class 0 OID 16390)
-- Dependencies: 220
-- Data for Name: aid_requests; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.aid_requests (id, description, status, delivery_id, disaster_event_id) FROM stdin;
1	Geriamasis vanduo ir maisto paketai	REPORTED	1	1
2	Medicininiai tvarsčiai ir pirmos pagalbos rinkiniai	PROCESSING	2	2
\.


--
-- TOC entry 5059 (class 0 OID 16404)
-- Dependencies: 222
-- Data for Name: countries; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.countries (id, iso_code, name) FROM stdin;
1	LT	Lietuva
2	PL	Lenkija
\.


--
-- TOC entry 5061 (class 0 OID 16414)
-- Dependencies: 224
-- Data for Name: deliveries; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.deliveries (id, status, updated_time, vehicle_info) FROM stdin;
2	IN_PROGRESS	2026-06-14 21:51:06.175747	Mikroautobusas VV-555
1	IN_PROGRESS	2026-06-14 21:54:33.713855	Sunkvežimis LT-100
\.


--
-- TOC entry 5063 (class 0 OID 16426)
-- Dependencies: 226
-- Data for Name: disaster_events; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.disaster_events (id, date_time, description, title, country_id) FROM stdin;
1	2026-06-14 21:51:06.175747	Dėl liūčių patvinusios pagrindinės miesto gatvės.	Potvynis Klaipėdoje	1
2	2026-06-14 21:51:06.175747	Didelio masto miško gaisras, reikalinga parama.	Gaisras miškuose	1
3	2026-06-14 22:00:00	Category 3 hurricane causing severe coastal flooding and infrastructure damage. [RapidAPI nepasiekiamas]	Hurricane Alex	1
\.


--
-- TOC entry 5065 (class 0 OID 16438)
-- Dependencies: 228
-- Data for Name: organizations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.organizations (id, contact_email, name) FROM stdin;
1	info@redcross.lt	Lietuvos Raudonasis Kryžius
2	parama@maistobankas.lt	Maisto Bankas
\.


--
-- TOC entry 5067 (class 0 OID 16449)
-- Dependencies: 230
-- Data for Name: volunteers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.volunteers (id, full_name, skills, organization_id) FROM stdin;
1	Jonas Jonaitis	Pirmoji pagalba, vairavimas	1
2	Petras Petraitis	Logistika, sandėliavimas	2
\.


--
-- TOC entry 5080 (class 0 OID 0)
-- Dependencies: 219
-- Name: aid_requests_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.aid_requests_id_seq', 2, true);


--
-- TOC entry 5081 (class 0 OID 0)
-- Dependencies: 221
-- Name: countries_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.countries_id_seq', 2, true);


--
-- TOC entry 5082 (class 0 OID 0)
-- Dependencies: 223
-- Name: deliveries_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.deliveries_id_seq', 2, true);


--
-- TOC entry 5083 (class 0 OID 0)
-- Dependencies: 225
-- Name: disaster_events_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.disaster_events_id_seq', 3, true);


--
-- TOC entry 5084 (class 0 OID 0)
-- Dependencies: 227
-- Name: organizations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.organizations_id_seq', 2, true);


--
-- TOC entry 5085 (class 0 OID 0)
-- Dependencies: 229
-- Name: volunteers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.volunteers_id_seq', 2, true);


--
-- TOC entry 4890 (class 2606 OID 16402)
-- Name: aid_requests aid_requests_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.aid_requests
    ADD CONSTRAINT aid_requests_pkey PRIMARY KEY (id);


--
-- TOC entry 4892 (class 2606 OID 16412)
-- Name: countries countries_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.countries
    ADD CONSTRAINT countries_pkey PRIMARY KEY (id);


--
-- TOC entry 4896 (class 2606 OID 16424)
-- Name: deliveries deliveries_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.deliveries
    ADD CONSTRAINT deliveries_pkey PRIMARY KEY (id);


--
-- TOC entry 4898 (class 2606 OID 16436)
-- Name: disaster_events disaster_events_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.disaster_events
    ADD CONSTRAINT disaster_events_pkey PRIMARY KEY (id);


--
-- TOC entry 4900 (class 2606 OID 16447)
-- Name: organizations organizations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.organizations
    ADD CONSTRAINT organizations_pkey PRIMARY KEY (id);


--
-- TOC entry 4894 (class 2606 OID 16460)
-- Name: countries uk_1pyiwrqimi3hnl3vtgsypj5r; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.countries
    ADD CONSTRAINT uk_1pyiwrqimi3hnl3vtgsypj5r UNIQUE (name);


--
-- TOC entry 4902 (class 2606 OID 16462)
-- Name: organizations uk_p9pbw3flq9hkay8hdx3ypsldy; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.organizations
    ADD CONSTRAINT uk_p9pbw3flq9hkay8hdx3ypsldy UNIQUE (name);


--
-- TOC entry 4904 (class 2606 OID 16458)
-- Name: volunteers volunteers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.volunteers
    ADD CONSTRAINT volunteers_pkey PRIMARY KEY (id);


--
-- TOC entry 4905 (class 2606 OID 16468)
-- Name: aid_requests fk3d47jokdv05gvac8pgpde6ned; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.aid_requests
    ADD CONSTRAINT fk3d47jokdv05gvac8pgpde6ned FOREIGN KEY (disaster_event_id) REFERENCES public.disaster_events(id);


--
-- TOC entry 4906 (class 2606 OID 16463)
-- Name: aid_requests fk87sea3uvot0a8fd9dcpr1nv71; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.aid_requests
    ADD CONSTRAINT fk87sea3uvot0a8fd9dcpr1nv71 FOREIGN KEY (delivery_id) REFERENCES public.deliveries(id);


--
-- TOC entry 4907 (class 2606 OID 16473)
-- Name: disaster_events fkpfi18w1ksl1jx2135ok4savy2; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.disaster_events
    ADD CONSTRAINT fkpfi18w1ksl1jx2135ok4savy2 FOREIGN KEY (country_id) REFERENCES public.countries(id);


--
-- TOC entry 4908 (class 2606 OID 16478)
-- Name: volunteers fkpmh5oe86wwpe9lfx9j0mkqlk9; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.volunteers
    ADD CONSTRAINT fkpmh5oe86wwpe9lfx9j0mkqlk9 FOREIGN KEY (organization_id) REFERENCES public.organizations(id);


-- Completed on 2026-06-15 16:54:17

--
-- PostgreSQL database dump complete
--

\unrestrict bivs2WxjEp7KuSjRSBoASpibisBbYdcdTGmlnbNQxyJzVRymz8VhhcFiNMqMEjl

--
-- Database "postgres" dump
--

\connect postgres

--
-- PostgreSQL database dump
--

\restrict 6Dd4fBWlA9YfOBfoc5yzfWHeuJfrUnBBXgRVfgXavvEMxDDulHGAIXHBHVVIrsb

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

-- Started on 2026-06-15 16:54:17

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

-- Completed on 2026-06-15 16:54:17

--
-- PostgreSQL database dump complete
--

\unrestrict 6Dd4fBWlA9YfOBfoc5yzfWHeuJfrUnBBXgRVfgXavvEMxDDulHGAIXHBHVVIrsb

-- Completed on 2026-06-15 16:54:17

--
-- PostgreSQL database cluster dump complete
--


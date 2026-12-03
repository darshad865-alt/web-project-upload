--
-- PostgreSQL database dump
--

\restrict SIdWxdblGCTlJJzfKavZoYbHzEKxVGHFW6lMgcqgVjZ1yJLrZY7XvNVmCvlcYgC

-- Dumped from database version 18.2
-- Dumped by pg_dump version 18.2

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
-- Name: payment_methods; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.payment_methods (
    id integer NOT NULL,
    provider character varying NOT NULL,
    "accountName" character varying NOT NULL,
    "accountNumber" character varying NOT NULL,
    "isActive" boolean DEFAULT true NOT NULL,
    "createdAt" timestamp without time zone DEFAULT now() NOT NULL
);


--
-- Name: payment_methods_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.payment_methods_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: payment_methods_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.payment_methods_id_seq OWNED BY public.payment_methods.id;


--
-- Name: transactions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.transactions (
    id integer NOT NULL,
    "senderId" integer,
    "receiverId" integer,
    amount numeric NOT NULL,
    type character varying NOT NULL,
    status character varying DEFAULT 'success'::character varying NOT NULL,
    description character varying,
    "createdAt" timestamp without time zone DEFAULT now() NOT NULL,
    "paymentMethod" character varying,
    "paymentRef" character varying
);


--
-- Name: transactions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.transactions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: transactions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.transactions_id_seq OWNED BY public.transactions.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    id integer NOT NULL,
    name character varying NOT NULL,
    email character varying NOT NULL,
    password character varying NOT NULL,
    role character varying DEFAULT 'user'::character varying NOT NULL,
    balance numeric DEFAULT '0'::numeric NOT NULL,
    "isActive" boolean DEFAULT true NOT NULL
);


--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: users_id_seq1; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.users_id_seq1
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: users_id_seq1; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.users_id_seq1 OWNED BY public.users.id;


--
-- Name: payment_methods id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.payment_methods ALTER COLUMN id SET DEFAULT nextval('public.payment_methods_id_seq'::regclass);


--
-- Name: transactions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transactions ALTER COLUMN id SET DEFAULT nextval('public.transactions_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: payment_methods; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.payment_methods (id, provider, "accountName", "accountNumber", "isActive", "createdAt") FROM stdin;
\.


--
-- Data for Name: transactions; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.transactions (id, "senderId", "receiverId", amount, type, status, description, "createdAt", "paymentMethod", "paymentRef") FROM stdin;
1	\N	2	1000	topup	success	Card Top-up via Braintree	2026-04-28 18:15:40.125378	Braintree	16xazypw
2	2	1	5000	transfer	failed	P2P Transfer	2026-04-28 18:48:02.656762	\N	\N
3	2	1	200	transfer	success	P2P Transfer	2026-04-28 18:48:14.689435	\N	\N
4	2	4	10	transfer	success	P2P Transfer	2026-04-28 18:56:51.22239	\N	\N
5	2	4	1	transfer	success	P2P Transfer	2026-04-28 19:00:00.014704	\N	\N
6	2	5	5000	transfer	success	P2P Transfer	2026-04-28 19:22:59.380902	\N	\N
7	2	3	5000	transfer	success	P2P Transfer	2026-04-28 19:27:21.793283	\N	\N
8	2	3	200	transfer	success	P2P Transfer	2026-04-28 19:28:05.112622	\N	\N
9	2	3	5000	transfer	success	P2P Transfer	2026-04-28 19:30:15.00133	\N	\N
10	2	3	1000	transfer	success	P2P Transfer	2026-04-28 19:33:07.561211	\N	\N
11	2	5	10	transfer	success	P2P Transfer	2026-04-28 19:33:24.153734	\N	\N
12	2	3	5000	transfer	success	P2P Transfer	2026-04-28 19:37:33.227135	\N	\N
13	2	3	5000	transfer	success	Transfer via Card	2026-04-28 19:41:07.650347	Braintree Card	azpab0hs
14	2	11	2000	transfer	success	P2P Transfer	2026-04-28 19:44:37.794964	\N	\N
15	2	11	5000	transfer	success	Transfer via Card	2026-04-28 19:46:33.229803	Braintree Card	c1cw02fs
16	2	11	100	transfer	success	Transfer via Card	2026-04-28 19:48:00.235295	Braintree Card	42cmcfs5
17	2	12	5000	transfer	success	Transfer via Card	2026-04-28 19:52:27.819315	Braintree Card	580kjahj
18	2	12	100	transfer	success	P2P Transfer	2026-04-28 19:52:43.507598	\N	\N
19	2	\N	1000	withdrawal	success	Withdrawal request to Card (Braintree) (tokencc_bh_9wfz69_qyz4ts_hg2s8y_zxtwqg_4g3)	2026-04-28 19:56:00.037071	Card (Braintree)	tokencc_bh_9wfz69_qyz4ts_hg2s8y_zxtwqg_4g3
20	\N	2	700	adjustment	success	Admin Adjustment: Any	2026-05-01 21:56:47.592676	\N	\N
21	12	2	2000	transfer	success	P2P Transfer	2026-05-02 09:44:42.510497	\N	\N
22	2	13	5000	transfer	success	Transfer via Card	2026-05-02 10:30:16.852357	Braintree Card	1gfq0acj
23	2	13	5000	transfer	success	P2P Transfer	2026-05-02 10:35:25.3784	\N	\N
24	2	13	5000	transfer	success	P2P Transfer	2026-05-02 10:38:38.51642	\N	\N
25	2	13	100	transfer	success	Transfer via Card	2026-05-02 10:43:25.94797	Braintree Card	27m9x95e
26	2	13	5000	transfer	success	P2P Transfer	2026-05-02 10:53:36.683862	\N	\N
27	2	14	1000	transfer	success	P2P Transfer	2026-05-02 10:54:57.714426	\N	\N
28	2	14	5000	transfer	success	Transfer via Card	2026-05-02 10:55:12.729171	Braintree Card	mvkc0qty
29	\N	2	500	topup	success	Card Top-up via Braintree	2026-05-02 10:55:55.143728	Braintree	6ntg6k7s
30	2	\N	100	withdrawal	success	Withdrawal request to Card (Braintree) (tokencc_bh_c5ypht_dfqtq7_djsbkq_22wtn3_gc3)	2026-05-02 10:56:13.548105	Card (Braintree)	tokencc_bh_c5ypht_dfqtq7_djsbkq_22wtn3_gc3
41	15	6	100	transfer	failed	For lunch	2026-05-06 08:31:32.334065	\N	\N
42	15	6	100	transfer	failed	For lunch	2026-05-06 08:31:33.576502	\N	\N
43	15	6	100	transfer	failed	For lunch	2026-05-06 08:31:34.452719	\N	\N
44	15	6	100	transfer	failed	For lunch	2026-05-06 08:31:45.819585	\N	\N
45	15	5	100	transfer	failed	For lunch	2026-05-06 08:34:01.981688	\N	\N
46	15	5	100	transfer	failed	For lunch	2026-05-06 08:34:02.978546	\N	\N
47	15	5	100	transfer	failed	For lunch	2026-05-06 08:39:44.053775	\N	\N
48	15	5	100	transfer	failed	For lunch	2026-05-06 08:39:45.190329	\N	\N
49	2	5	100	transfer	success	For lunch	2026-05-06 08:49:20.199496	\N	\N
50	2	5	100	transfer	success	For lunch	2026-05-06 08:57:23.579254	\N	\N
51	\N	2	50	topup	success	Card Top-up via Braintree	2026-05-06 09:17:19.87374	Braintree	deayaay9
52	2	6	25	transfer	success	Gift	2026-05-06 09:19:51.304309	Braintree Card	5t7sedat
53	2	6	25	transfer	success	Gift	2026-05-06 09:25:08.488959	Braintree Card	jqs457pp
54	2	6	10	transfer	success	Test P2P	2026-05-06 09:48:22.640371	Braintree Card	bevf6d54
55	\N	5	1000	adjustment	success	Admin Adjustment: Incentive	2026-05-06 09:55:17.739186	\N	\N
56	\N	5	1000	adjustment	success	Admin Adjustment: Incentive	2026-05-06 09:55:19.478178	\N	\N
57	\N	5	1000	adjustment	success	Admin Adjustment: Incentive	2026-05-06 09:55:20.825464	\N	\N
58	\N	5	1000	adjustment	success	Admin Adjustment: Incentive	2026-05-06 09:57:27.359776	\N	\N
59	\N	5	1000	adjustment	success	Admin Adjustment: Incentive	2026-05-06 09:57:40.398132	\N	\N
60	\N	5	1000	adjustment	success	Admin Adjustment: Incentive	2026-05-06 09:59:23.554722	\N	\N
61	2	16	5000	transfer	success	Transfer via Card	2026-05-06 12:19:40.287515	Braintree Card	964r7bqb
62	16	12	200	transfer	success	P2P Transfer	2026-05-06 12:22:27.375517	\N	\N
63	16	17	2000	transfer	success	P2P Transfer	2026-05-06 12:24:38.059202	\N	\N
64	17	12	100	transfer	failed	P2P Transfer (Refunded by Admin)	2026-05-06 12:26:17.665661	\N	\N
32	\N	15	500	topup	pending	Manual Top-up via EasyPaisa	2026-05-04 22:10:36.418564	Braintree	REF123456
33	\N	15	500	topup	pending	Manual Top-up via EasyPaisa	2026-05-04 22:10:37.42125	Braintree	REF123456
35	\N	15	500	topup	pending	Manual Top-up via EasyPaisa	2026-05-06 08:17:40.495906	Braintree	REF123456
37	\N	15	500	topup	pending	Manual Top-up via EasyPaisa	2026-05-06 08:22:17.034856	Braintree	REF123456
40	\N	15	500	topup	success	Manual Top-up via JazzCash	2026-05-06 08:28:56.861906	Braintree	REF-M123456
36	\N	15	500	topup	success	Manual Top-up via EasyPaisa	2026-05-06 08:21:30.838369	Braintree	REF123456
31	\N	15	500	topup	success	Manual Top-up via EasyPaisa	2026-05-04 22:10:34.588174	Braintree	REF123456
34	\N	15	500	topup	success	Manual Top-up via EasyPaisa	2026-05-04 22:11:00.825103	Braintree	REF123456
39	\N	15	500	topup	success	Manual Top-up via JazzCash	2026-05-06 08:23:07.818897	Braintree	REF-M123456
38	\N	15	500	topup	success	Manual Top-up via EasyPaisa	2026-05-06 08:22:19.061225	Braintree	REF123456
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.users (id, name, email, password, role, balance, "isActive") FROM stdin;
14	Amina	aminamasood90@gmail.com	$2b$10$GjvChpZbaIgHGCGIQOsRJ.iJibdMjIoD8UoM6006oPXNd4JVmIm4G	user	6000	t
1	Admin User	admin@example.com	$2b$10$LLPRrmWTzXogm6h4IyEf3erPlqdWOTiNViKixFQJJaMuPPebRv0Ma	admin	200000	t
6	Beerera Fatima	beererafatima@gmail.com	$2b$10$1itglLNJYWVztfbOzOVc3.5FMmJc4LfWU/t59C6cE.pfaVmWEwKTC	user	200060	t
3	hadia chat	chathadia@gmail.com	$2b$10$1itglLNJYWVztfbOzOVc3.5FMmJc4LfWU/t59C6cE.pfaVmWEwKTC	user	221200	t
7	Warda Fatima	wardaf586@gmail.com	$2b$10$1itglLNJYWVztfbOzOVc3.5FMmJc4LfWU/t59C6cE.pfaVmWEwKTC	user	200000	t
8	Sidra Masood	sidramasood931@gmail.com	$2b$10$1itglLNJYWVztfbOzOVc3.5FMmJc4LfWU/t59C6cE.pfaVmWEwKTC	user	200000	t
9	Hadia Masood	numl-s24-14268@numl.edu.pk	$2b$10$1itglLNJYWVztfbOzOVc3.5FMmJc4LfWU/t59C6cE.pfaVmWEwKTC	user	200000	t
10	Muhammed Musa	mm6175522@gmail.com	$2b$10$1itglLNJYWVztfbOzOVc3.5FMmJc4LfWU/t59C6cE.pfaVmWEwKTC	user	200000	t
4	Sidra BrushesNInk	sidrabrushesnink@gmail.com	$2b$10$1itglLNJYWVztfbOzOVc3.5FMmJc4LfWU/t59C6cE.pfaVmWEwKTC	user	200000	t
5	Musa Taha	musataha375@gmail.com	$2b$10$1itglLNJYWVztfbOzOVc3.5FMmJc4LfWU/t59C6cE.pfaVmWEwKTC	user	211210	t
15	John Doe	john@example.com	$2b$10$ZvSCVsE0DYCPefION.myvOS9WOW2nAkf2v4K1C.Y321Ts4CP3jzJu	user	3000	t
13	Masood	ahmedmasoodahmed64@gmail.com	$2b$10$ljo32VBBQdd9.N3W85SQOem1SCPwAYcEJUF8HfZ1nVAaAMVWm5RX2	user	20100	t
16	Zoya	zaheersabir555@gmail.com	$2b$10$TIUlmZ7yrOfn8/3TKMOBEOVeK1qf6mPRhrtgf.t16HKjWuanrAALy	user	2800	t
17	areesha rizwan	areesharizwan2310@gmail.com	$2b$10$z1jvf4ccfHc1pX39ig6HquXPumupwMwn.iWc9cKRDo1R4BLtX5pMq	user	2000	t
2	Hadia Qureshi	hadiamasood58@gmail.com	$2b$10$l79TeA0HrJ/lYoWDBe94M.yW3cOASkHoqnT3ewJQ6CCsJkfaAL3ze	user	162640	t
12	Mishal Niazi	mishalniazi340@gmail.com	$2b$10$1itglLNJYWVztfbOzOVc3.5FMmJc4LfWU/t59C6cE.pfaVmWEwKTC	user	3300	t
11	Syeda asra	Syedaasra594@gmail.com	$2b$10$1itglLNJYWVztfbOzOVc3.5FMmJc4LfWU/t59C6cE.pfaVmWEwKTC	user	7100	f
\.


--
-- Name: payment_methods_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.payment_methods_id_seq', 1, true);


--
-- Name: transactions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.transactions_id_seq', 64, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.users_id_seq', 17, true);


--
-- Name: users_id_seq1; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.users_id_seq1', 1, false);


--
-- Name: payment_methods PK_34f9b8c6dfb4ac3559f7e2820d1; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.payment_methods
    ADD CONSTRAINT "PK_34f9b8c6dfb4ac3559f7e2820d1" PRIMARY KEY (id);


--
-- Name: transactions PK_a219afd8dd77ed80f5a862f1db9; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transactions
    ADD CONSTRAINT "PK_a219afd8dd77ed80f5a862f1db9" PRIMARY KEY (id);


--
-- Name: users PK_a3ffb1c0c8416b9fc6f907b7433; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT "PK_a3ffb1c0c8416b9fc6f907b7433" PRIMARY KEY (id);


--
-- Name: users UQ_97672ac88f789774dd47f7c8be3; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT "UQ_97672ac88f789774dd47f7c8be3" UNIQUE (email);


--
-- PostgreSQL database dump complete
--

\unrestrict SIdWxdblGCTlJJzfKavZoYbHzEKxVGHFW6lMgcqgVjZ1yJLrZY7XvNVmCvlcYgC


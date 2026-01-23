--
-- PostgreSQL database dump
--

-- Dumped from database version 16.9
-- Dumped by pg_dump version 16.9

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: apps; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.apps (
    id integer NOT NULL,
    user_id character varying(255) NOT NULL,
    fav_artists text,
    least_fav_artists text,
    fav_genres text,
    least_fav_genres text,
    judging_style text,
    safe_pick_criteria text,
    bonus boolean DEFAULT false,
    banned_artists text,
    longer boolean DEFAULT false,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.apps OWNER TO postgres;

--
-- Name: apps_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.apps_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.apps_id_seq OWNER TO postgres;

--
-- Name: apps_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.apps_id_seq OWNED BY public.apps.id;


--
-- Name: awards; Type: TABLE; Schema: public; Owner: md_admin
--

CREATE TABLE public.awards (
    award_id smallint NOT NULL,
    name text NOT NULL,
    description text NOT NULL,
    role_id text NOT NULL,
    role_color text,
    award_icon text NOT NULL
);


ALTER TABLE public.awards OWNER TO md_admin;

--
-- Name: awards_award_id_seq; Type: SEQUENCE; Schema: public; Owner: md_admin
--

CREATE SEQUENCE public.awards_award_id_seq
    AS smallint
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.awards_award_id_seq OWNER TO md_admin;

--
-- Name: awards_award_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: md_admin
--

ALTER SEQUENCE public.awards_award_id_seq OWNED BY public.awards.award_id;


--
-- Name: blacklist; Type: TABLE; Schema: public; Owner: md_admin
--

CREATE TABLE public.blacklist (
    bad character varying(255) NOT NULL
);


ALTER TABLE public.blacklist OWNER TO md_admin;

--
-- Name: cache; Type: TABLE; Schema: public; Owner: md_admin
--

CREATE TABLE public.cache (
    key character varying(255) NOT NULL,
    value text NOT NULL,
    expiration integer NOT NULL
);


ALTER TABLE public.cache OWNER TO md_admin;

--
-- Name: cache_locks; Type: TABLE; Schema: public; Owner: md_admin
--

CREATE TABLE public.cache_locks (
    key character varying(255) NOT NULL,
    owner character varying(255) NOT NULL,
    expiration integer NOT NULL
);


ALTER TABLE public.cache_locks OWNER TO md_admin;

--
-- Name: contestants; Type: TABLE; Schema: public; Owner: md_admin
--

CREATE TABLE public.contestants (
    id character varying(255) NOT NULL,
    season_id smallint NOT NULL,
    eliminated boolean DEFAULT false NOT NULL,
    md_group smallint NOT NULL,
    extension_hours smallint DEFAULT '0'::smallint NOT NULL,
    special boolean DEFAULT false NOT NULL,
    submission_date timestamp(0) without time zone,
    group_legacy integer
);


ALTER TABLE public.contestants OWNER TO md_admin;

--
-- Name: discord_access_tokens; Type: TABLE; Schema: public; Owner: md_admin
--

CREATE TABLE public.discord_access_tokens (
    id bigint NOT NULL,
    access_token text NOT NULL,
    refresh_token text NOT NULL,
    token_type character varying(255) NOT NULL,
    expires_in integer NOT NULL,
    expires_at timestamp(0) without time zone NOT NULL,
    scope character varying(255) NOT NULL,
    user_id character varying(255) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.discord_access_tokens OWNER TO md_admin;

--
-- Name: discord_access_tokens_id_seq; Type: SEQUENCE; Schema: public; Owner: md_admin
--

CREATE SEQUENCE public.discord_access_tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.discord_access_tokens_id_seq OWNER TO md_admin;

--
-- Name: discord_access_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: md_admin
--

ALTER SEQUENCE public.discord_access_tokens_id_seq OWNED BY public.discord_access_tokens.id;


--
-- Name: failed_jobs; Type: TABLE; Schema: public; Owner: md_admin
--

CREATE TABLE public.failed_jobs (
    id bigint NOT NULL,
    uuid character varying(255) NOT NULL,
    connection text NOT NULL,
    queue text NOT NULL,
    payload text NOT NULL,
    exception text NOT NULL,
    failed_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.failed_jobs OWNER TO md_admin;

--
-- Name: failed_jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: md_admin
--

CREATE SEQUENCE public.failed_jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.failed_jobs_id_seq OWNER TO md_admin;

--
-- Name: failed_jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: md_admin
--

ALTER SEQUENCE public.failed_jobs_id_seq OWNED BY public.failed_jobs.id;


--
-- Name: job_batches; Type: TABLE; Schema: public; Owner: md_admin
--

CREATE TABLE public.job_batches (
    id character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    total_jobs integer NOT NULL,
    pending_jobs integer NOT NULL,
    failed_jobs integer NOT NULL,
    failed_job_ids text NOT NULL,
    options text,
    cancelled_at integer,
    created_at integer NOT NULL,
    finished_at integer
);


ALTER TABLE public.job_batches OWNER TO md_admin;

--
-- Name: jobs; Type: TABLE; Schema: public; Owner: md_admin
--

CREATE TABLE public.jobs (
    id bigint NOT NULL,
    queue character varying(255) NOT NULL,
    payload text NOT NULL,
    attempts smallint NOT NULL,
    reserved_at integer,
    available_at integer NOT NULL,
    created_at integer NOT NULL
);


ALTER TABLE public.jobs OWNER TO md_admin;

--
-- Name: jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: md_admin
--

CREATE SEQUENCE public.jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.jobs_id_seq OWNER TO md_admin;

--
-- Name: jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: md_admin
--

ALTER SEQUENCE public.jobs_id_seq OWNED BY public.jobs.id;


--
-- Name: judge_upvotes; Type: TABLE; Schema: public; Owner: md_admin
--

CREATE TABLE public.judge_upvotes (
    app_id bigint NOT NULL,
    staff_id character varying(255) NOT NULL,
    score integer,
    comment text
);


ALTER TABLE public.judge_upvotes OWNER TO md_admin;

--
-- Name: judges; Type: TABLE; Schema: public; Owner: md_admin
--

CREATE TABLE public.judges (
    id character varying(255) NOT NULL,
    season_id smallint NOT NULL,
    round smallint NOT NULL,
    md_group smallint NOT NULL,
    judge_number integer
);


ALTER TABLE public.judges OWNER TO md_admin;

--
-- Name: migrations; Type: TABLE; Schema: public; Owner: md_admin
--

CREATE TABLE public.migrations (
    id integer NOT NULL,
    migration character varying(255) NOT NULL,
    batch integer NOT NULL
);


ALTER TABLE public.migrations OWNER TO md_admin;

--
-- Name: migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: md_admin
--

CREATE SEQUENCE public.migrations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.migrations_id_seq OWNER TO md_admin;

--
-- Name: migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: md_admin
--

ALTER SEQUENCE public.migrations_id_seq OWNED BY public.migrations.id;


--
-- Name: password_reset_tokens; Type: TABLE; Schema: public; Owner: md_admin
--

CREATE TABLE public.password_reset_tokens (
    email character varying(255) NOT NULL,
    token character varying(255) NOT NULL,
    created_at timestamp(0) without time zone
);


ALTER TABLE public.password_reset_tokens OWNER TO md_admin;

--
-- Name: player_artists; Type: TABLE; Schema: public; Owner: md_admin
--

CREATE TABLE public.player_artists (
    id character varying(255) NOT NULL,
    artist text NOT NULL,
    favorite boolean DEFAULT true NOT NULL,
    banned boolean DEFAULT false NOT NULL
);


ALTER TABLE public.player_artists OWNER TO md_admin;

--
-- Name: player_awards; Type: TABLE; Schema: public; Owner: md_admin
--

CREATE TABLE public.player_awards (
    id character varying(255) NOT NULL,
    award_id smallint NOT NULL
);


ALTER TABLE public.player_awards OWNER TO md_admin;

--
-- Name: player_genres; Type: TABLE; Schema: public; Owner: md_admin
--

CREATE TABLE public.player_genres (
    id character varying(255) NOT NULL,
    genre text NOT NULL,
    favorite boolean DEFAULT true NOT NULL
);


ALTER TABLE public.player_genres OWNER TO md_admin;

--
-- Name: round; Type: TABLE; Schema: public; Owner: md_admin
--

CREATE TABLE public.round (
    season_id smallint NOT NULL,
    round_number smallint NOT NULL,
    title text NOT NULL,
    description text NOT NULL,
    mode text DEFAULT 'default'::text NOT NULL,
    eliminate_number smallint NOT NULL,
    is_merge boolean DEFAULT false NOT NULL,
    deadline timestamp without time zone,
    status integer DEFAULT 0,
    slidebg_first character varying(255),
    slidebg_second character varying(255),
    slidebg_third character varying(255),
    slidebg_normal character varying(255),
    slidebg_elim character varying(255)
);


ALTER TABLE public.round OWNER TO md_admin;

--
-- Name: season; Type: TABLE; Schema: public; Owner: md_admin
--

CREATE TABLE public.season (
    season_id smallint NOT NULL,
    name text NOT NULL,
    active boolean NOT NULL,
    is_merged boolean
);


ALTER TABLE public.season OWNER TO md_admin;

--
-- Name: season_season_id_seq; Type: SEQUENCE; Schema: public; Owner: md_admin
--

CREATE SEQUENCE public.season_season_id_seq
    AS smallint
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.season_season_id_seq OWNER TO md_admin;

--
-- Name: season_season_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: md_admin
--

ALTER SEQUENCE public.season_season_id_seq OWNED BY public.season.season_id;


--
-- Name: sessions; Type: TABLE; Schema: public; Owner: md_admin
--

CREATE TABLE public.sessions (
    id character varying(255) NOT NULL,
    user_id bigint,
    ip_address character varying(45),
    user_agent text,
    payload text NOT NULL,
    last_activity integer NOT NULL
);


ALTER TABLE public.sessions OWNER TO md_admin;

--
-- Name: staff; Type: TABLE; Schema: public; Owner: md_admin
--

CREATE TABLE public.staff (
    id character varying(255) NOT NULL,
    season_id smallint NOT NULL,
    host boolean DEFAULT false NOT NULL
);


ALTER TABLE public.staff OWNER TO md_admin;

--
-- Name: submissions; Type: TABLE; Schema: public; Owner: md_admin
--

CREATE TABLE public.submissions (
    submission_id bigint NOT NULL,
    contestant_id character varying(255) NOT NULL,
    season_id smallint NOT NULL,
    judge_id character varying(255) NOT NULL,
    round smallint NOT NULL,
    md_group smallint NOT NULL,
    artist text NOT NULL,
    title text NOT NULL,
    url text NOT NULL,
    status integer DEFAULT 0 NOT NULL,
    score double precision,
    review text,
    override boolean DEFAULT false NOT NULL,
    special text,
    marked_for_resub boolean DEFAULT false NOT NULL,
    is_valid boolean DEFAULT false NOT NULL
);


ALTER TABLE public.submissions OWNER TO md_admin;

--
-- Name: submissions_submission_id_seq; Type: SEQUENCE; Schema: public; Owner: md_admin
--

CREATE SEQUENCE public.submissions_submission_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.submissions_submission_id_seq OWNER TO md_admin;

--
-- Name: submissions_submission_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: md_admin
--

ALTER SEQUENCE public.submissions_submission_id_seq OWNED BY public.submissions.submission_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: md_admin
--

CREATE TABLE public.users (
    id character varying(255) NOT NULL,
    username character varying(255) NOT NULL,
    discriminator character varying(255),
    email character varying(255),
    avatar character varying(255),
    verified boolean,
    locale character varying(255) NOT NULL,
    mfa_enabled boolean NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    remember_token character varying(100),
    global_name character varying(255),
    banner character varying(255),
    banner_color character varying(255),
    accent_color character varying(255),
    premium_type character varying(255),
    public_flags character varying(255),
    perms smallint DEFAULT 0 NOT NULL
);


ALTER TABLE public.users OWNER TO md_admin;

--
-- Name: apps id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.apps ALTER COLUMN id SET DEFAULT nextval('public.apps_id_seq'::regclass);


--
-- Name: awards award_id; Type: DEFAULT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.awards ALTER COLUMN award_id SET DEFAULT nextval('public.awards_award_id_seq'::regclass);


--
-- Name: discord_access_tokens id; Type: DEFAULT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.discord_access_tokens ALTER COLUMN id SET DEFAULT nextval('public.discord_access_tokens_id_seq'::regclass);


--
-- Name: failed_jobs id; Type: DEFAULT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.failed_jobs ALTER COLUMN id SET DEFAULT nextval('public.failed_jobs_id_seq'::regclass);


--
-- Name: jobs id; Type: DEFAULT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.jobs ALTER COLUMN id SET DEFAULT nextval('public.jobs_id_seq'::regclass);


--
-- Name: migrations id; Type: DEFAULT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.migrations ALTER COLUMN id SET DEFAULT nextval('public.migrations_id_seq'::regclass);


--
-- Name: season season_id; Type: DEFAULT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.season ALTER COLUMN season_id SET DEFAULT nextval('public.season_season_id_seq'::regclass);


--
-- Name: submissions submission_id; Type: DEFAULT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.submissions ALTER COLUMN submission_id SET DEFAULT nextval('public.submissions_submission_id_seq'::regclass);


--
-- Data for Name: apps; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.apps (id, user_id, fav_artists, least_fav_artists, fav_genres, least_fav_genres, judging_style, safe_pick_criteria, bonus, banned_artists, longer, created_at, updated_at) FROM stdin;
1	1012090391807414402	a\r\n\r\nb	c\r\n\r\nd	e\r\n\r\nf	g\r\n\r\nh	i\r\n\r\n\r\n\r\n\r\n\r\nj	sdfsdf	t	b\r\na\r\nl\r\nl	t	2025-12-04 12:11:53	2025-12-04 12:11:53
\.


--
-- Data for Name: awards; Type: TABLE DATA; Schema: public; Owner: md_admin
--

COPY public.awards (award_id, name, description, role_id, role_color, award_icon) FROM stdin;
\.


--
-- Data for Name: blacklist; Type: TABLE DATA; Schema: public; Owner: md_admin
--

COPY public.blacklist (bad) FROM stdin;
\.


--
-- Data for Name: cache; Type: TABLE DATA; Schema: public; Owner: md_admin
--

COPY public.cache (key, value, expiration) FROM stdin;
\.


--
-- Data for Name: cache_locks; Type: TABLE DATA; Schema: public; Owner: md_admin
--

COPY public.cache_locks (key, owner, expiration) FROM stdin;
\.


--
-- Data for Name: contestants; Type: TABLE DATA; Schema: public; Owner: md_admin
--

COPY public.contestants (id, season_id, eliminated, md_group, extension_hours, special, submission_date, group_legacy) FROM stdin;
1012090391807414402	18	f	0	0	f	\N	\N
\.


--
-- Data for Name: discord_access_tokens; Type: TABLE DATA; Schema: public; Owner: md_admin
--

COPY public.discord_access_tokens (id, access_token, refresh_token, token_type, expires_in, expires_at, scope, user_id, created_at, updated_at) FROM stdin;
1	eyJpdiI6Ik1ETmh4N0dQWm5KOE1ocFBiWTVqcnc9PSIsInZhbHVlIjoiN1VLTkh5ZVpRR3JPK3BSaVZXdEM2cVBFMTJVRHBlTUNMZVAvaytzVVNWblF0d0VEVXNwSUZiQWlOb2hkcTd5ZTd3TkFkWlIzSytlc1hZU0ZIY0NCVHc9PSIsIm1hYyI6ImY3MGQ1NjYwNDdkOTMxOTFkNzNiNzNjYzc1OGM4ZjM5MzY4OTQyZDNjMzlhMGNhOTg1ZTJhMWEwYTdlOWE4MjMiLCJ0YWciOiIifQ==	eyJpdiI6IkNrV3dPMW9tWFRJeDdHako3aHBka3c9PSIsInZhbHVlIjoiWGNjRTVMazQ4cnpIQ1Y1c1lBYUtvcHNBZHZrZU13UitTTndJUi9NMWFnWT0iLCJtYWMiOiJjNjIxYTkwZGNlM2QxOGZmMDU4ZDFmYzA0MDc5ZGFkZDA1MjVhYmM0NzMxNTAzYWNkMWY3NmU3OTFjMmQyOGU2IiwidGFnIjoiIn0=	Bearer	604800	2025-12-11 11:30:01	identify email	1012090391807414402	2025-11-14 14:28:26	2025-12-04 11:30:02
\.


--
-- Data for Name: failed_jobs; Type: TABLE DATA; Schema: public; Owner: md_admin
--

COPY public.failed_jobs (id, uuid, connection, queue, payload, exception, failed_at) FROM stdin;
\.


--
-- Data for Name: job_batches; Type: TABLE DATA; Schema: public; Owner: md_admin
--

COPY public.job_batches (id, name, total_jobs, pending_jobs, failed_jobs, failed_job_ids, options, cancelled_at, created_at, finished_at) FROM stdin;
\.


--
-- Data for Name: jobs; Type: TABLE DATA; Schema: public; Owner: md_admin
--

COPY public.jobs (id, queue, payload, attempts, reserved_at, available_at, created_at) FROM stdin;
\.


--
-- Data for Name: judge_upvotes; Type: TABLE DATA; Schema: public; Owner: md_admin
--

COPY public.judge_upvotes (app_id, staff_id, score, comment) FROM stdin;
\.


--
-- Data for Name: judges; Type: TABLE DATA; Schema: public; Owner: md_admin
--

COPY public.judges (id, season_id, round, md_group, judge_number) FROM stdin;
\.


--
-- Data for Name: migrations; Type: TABLE DATA; Schema: public; Owner: md_admin
--

COPY public.migrations (id, migration, batch) FROM stdin;
1	0001_01_01_000000_create_users_table	1
2	0001_01_01_000001_create_cache_table	1
3	0001_01_01_000002_create_jobs_table	1
4	2023_05_25_121158_add_remember_token_to_users_table	1
5	2023_05_26_165816_create_discord_access_tokens_table	1
6	2023_05_27_055058_remove_refresh_token_from_users_table	1
7	2023_06_11_062809_update_users_table	1
8	2025_06_10_164347_update_access_token_and_refresh_token_table	1
9	2025_08_12_155959_import_md_database	2
10	2025_08_22_154507_add_perms_column	3
11	2025_08_22_210751_add_default_spectator	4
12	2025_09_02_120539_create_judge_number	5
13	2025_09_02_125608_order_subs	6
14	2025_10_03_123557_rename_column	7
15	2025_10_03_124822_add_sub_date	8
16	2025_10_10_143653_add_round_finished	9
17	2025_10_15_232155_rework_judge	10
18	2025_10_16_000206_create_judge_apps_table	11
19	2025_10_16_000607_change_user_id_to_bigint_in_apps_table	11
20	2025_10_16_114302_create_judge_upvotes	12
21	2025_11_03_205323_add_marked_for_resub	13
22	2025_11_09_225546_add_is_valid	14
23	2025_11_10_141705_add_slide_bgs	15
\.


--
-- Data for Name: password_reset_tokens; Type: TABLE DATA; Schema: public; Owner: md_admin
--

COPY public.password_reset_tokens (email, token, created_at) FROM stdin;
\.


--
-- Data for Name: player_artists; Type: TABLE DATA; Schema: public; Owner: md_admin
--

COPY public.player_artists (id, artist, favorite, banned) FROM stdin;
\.


--
-- Data for Name: player_awards; Type: TABLE DATA; Schema: public; Owner: md_admin
--

COPY public.player_awards (id, award_id) FROM stdin;
\.


--
-- Data for Name: player_genres; Type: TABLE DATA; Schema: public; Owner: md_admin
--

COPY public.player_genres (id, genre, favorite) FROM stdin;
\.


--
-- Data for Name: round; Type: TABLE DATA; Schema: public; Owner: md_admin
--

COPY public.round (season_id, round_number, title, description, mode, eliminate_number, is_merge, deadline, status, slidebg_first, slidebg_second, slidebg_third, slidebg_normal, slidebg_elim) FROM stdin;
18	1	TBA	TBA	default	1	t	2026-02-12 00:00:00	0	\N	\N	\N	\N	\N
\.


--
-- Data for Name: season; Type: TABLE DATA; Schema: public; Owner: md_admin
--

COPY public.season (season_id, name, active, is_merged) FROM stdin;
18	micdrop18.xyz	t	\N
\.


--
-- Data for Name: sessions; Type: TABLE DATA; Schema: public; Owner: md_admin
--

COPY public.sessions (id, user_id, ip_address, user_agent, payload, last_activity) FROM stdin;
GwHLc57F7NH81aAiYap3up1IlNhmCl7c20aa3tSF	1012090391807414402	::1	Mozilla/5.0 (X11; Linux x86_64; rv:142.0) Gecko/20100101 Firefox/142.0	YTo0OntzOjY6Il90b2tlbiI7czo0MDoiSmZ5dHVaYzFUajdQUlkzd0RFY3ByQ0t0QTJXendYSXp5NW1GWHBxUiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mzg6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMC9zdWJtaXQtanVkZ2UtYXBwIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO3M6MTk6IjEwMTIwOTAzOTE4MDc0MTQ0MDIiO30=	1764850562
c3JdCWivQSQP5w5U3hRqqXA5jdS1ZlqFJZ1KAktC	1012090391807414402	::1	Mozilla/5.0 (X11; Linux x86_64; rv:142.0) Gecko/20100101 Firefox/142.0	YTo0OntzOjY6Il90b2tlbiI7czo0MDoiVW5welBiaHNEN2lzTlRzNzNJcGpOalFYRW84dlFzZWxHM1NzekJydyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMC9hZG1pbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtzOjE5OiIxMDEyMDkwMzkxODA3NDE0NDAyIjt9	1763134938
CKqnSMT47WLXW9P9jJIQnvIEWxvh5lvdZi5O27m5	1012090391807414402	::1	Mozilla/5.0 (X11; Linux x86_64; rv:142.0) Gecko/20100101 Firefox/142.0	YTo0OntzOjY6Il90b2tlbiI7czo0MDoib1VmaTg2NGh3Rm5qR3o1aFVFaG43dDk1ZG1IU0ZLVDdiamlvOVZuMiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzE6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMC92aWV3LWFwcHMiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7czoxOToiMTAxMjA5MDM5MTgwNzQxNDQwMiI7fQ==	1763161463
\.


--
-- Data for Name: staff; Type: TABLE DATA; Schema: public; Owner: md_admin
--

COPY public.staff (id, season_id, host) FROM stdin;
\.


--
-- Data for Name: submissions; Type: TABLE DATA; Schema: public; Owner: md_admin
--

COPY public.submissions (submission_id, contestant_id, season_id, judge_id, round, md_group, artist, title, url, status, score, review, override, special, marked_for_resub, is_valid) FROM stdin;
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: md_admin
--

COPY public.users (id, username, discriminator, email, avatar, verified, locale, mfa_enabled, created_at, updated_at, remember_token, global_name, banner, banner_color, accent_color, premium_type, public_flags, perms) FROM stdin;
1012090391807414402	subspace.mp4	0	sendstuffhere2005@gmail.com	1ad7894d15ee7c334f21bfde984c5144	t	en-GB	t	2025-11-14 14:28:26	2025-11-14 14:28:26	\N	subspace	\N	#ab7fb6	11239350	0	0	7
\.


--
-- Name: apps_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.apps_id_seq', 1, true);


--
-- Name: awards_award_id_seq; Type: SEQUENCE SET; Schema: public; Owner: md_admin
--

SELECT pg_catalog.setval('public.awards_award_id_seq', 1, false);


--
-- Name: discord_access_tokens_id_seq; Type: SEQUENCE SET; Schema: public; Owner: md_admin
--

SELECT pg_catalog.setval('public.discord_access_tokens_id_seq', 1, true);


--
-- Name: failed_jobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: md_admin
--

SELECT pg_catalog.setval('public.failed_jobs_id_seq', 1, false);


--
-- Name: jobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: md_admin
--

SELECT pg_catalog.setval('public.jobs_id_seq', 1, false);


--
-- Name: migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: md_admin
--

SELECT pg_catalog.setval('public.migrations_id_seq', 1, false);


--
-- Name: season_season_id_seq; Type: SEQUENCE SET; Schema: public; Owner: md_admin
--

SELECT pg_catalog.setval('public.season_season_id_seq', 1, false);


--
-- Name: submissions_submission_id_seq; Type: SEQUENCE SET; Schema: public; Owner: md_admin
--

SELECT pg_catalog.setval('public.submissions_submission_id_seq', 1, false);


--
-- Name: apps apps_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.apps
    ADD CONSTRAINT apps_pkey PRIMARY KEY (id);


--
-- Name: awards awards_name_unique; Type: CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.awards
    ADD CONSTRAINT awards_name_unique UNIQUE (name);


--
-- Name: awards awards_pkey; Type: CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.awards
    ADD CONSTRAINT awards_pkey PRIMARY KEY (award_id);


--
-- Name: awards awards_role_id_unique; Type: CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.awards
    ADD CONSTRAINT awards_role_id_unique UNIQUE (role_id);


--
-- Name: blacklist blacklist_pkey; Type: CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.blacklist
    ADD CONSTRAINT blacklist_pkey PRIMARY KEY (bad);


--
-- Name: cache_locks cache_locks_pkey; Type: CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.cache_locks
    ADD CONSTRAINT cache_locks_pkey PRIMARY KEY (key);


--
-- Name: cache cache_pkey; Type: CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.cache
    ADD CONSTRAINT cache_pkey PRIMARY KEY (key);


--
-- Name: contestants contestants_pkey; Type: CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.contestants
    ADD CONSTRAINT contestants_pkey PRIMARY KEY (id, season_id);


--
-- Name: discord_access_tokens discord_access_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.discord_access_tokens
    ADD CONSTRAINT discord_access_tokens_pkey PRIMARY KEY (id);


--
-- Name: failed_jobs failed_jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_pkey PRIMARY KEY (id);


--
-- Name: failed_jobs failed_jobs_uuid_unique; Type: CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_uuid_unique UNIQUE (uuid);


--
-- Name: job_batches job_batches_pkey; Type: CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.job_batches
    ADD CONSTRAINT job_batches_pkey PRIMARY KEY (id);


--
-- Name: jobs jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.jobs
    ADD CONSTRAINT jobs_pkey PRIMARY KEY (id);


--
-- Name: judges judges_pkey; Type: CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.judges
    ADD CONSTRAINT judges_pkey PRIMARY KEY (id, season_id, round);


--
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- Name: password_reset_tokens password_reset_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.password_reset_tokens
    ADD CONSTRAINT password_reset_tokens_pkey PRIMARY KEY (email);


--
-- Name: player_artists player_artists_pkey; Type: CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.player_artists
    ADD CONSTRAINT player_artists_pkey PRIMARY KEY (id, artist);


--
-- Name: player_awards player_awards_pkey; Type: CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.player_awards
    ADD CONSTRAINT player_awards_pkey PRIMARY KEY (id, award_id);


--
-- Name: player_genres player_genres_pkey; Type: CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.player_genres
    ADD CONSTRAINT player_genres_pkey PRIMARY KEY (id, genre);


--
-- Name: round round_pkey; Type: CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.round
    ADD CONSTRAINT round_pkey PRIMARY KEY (season_id, round_number);


--
-- Name: season season_pkey; Type: CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.season
    ADD CONSTRAINT season_pkey PRIMARY KEY (season_id);


--
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- Name: staff staff_pkey; Type: CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.staff
    ADD CONSTRAINT staff_pkey PRIMARY KEY (id, season_id);


--
-- Name: submissions submissions_pkey; Type: CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.submissions
    ADD CONSTRAINT submissions_pkey PRIMARY KEY (submission_id);


--
-- Name: users users_email_unique; Type: CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_unique UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: idx_apps_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_apps_user_id ON public.apps USING btree (user_id);


--
-- Name: jobs_queue_index; Type: INDEX; Schema: public; Owner: md_admin
--

CREATE INDEX jobs_queue_index ON public.jobs USING btree (queue);


--
-- Name: sessions_last_activity_index; Type: INDEX; Schema: public; Owner: md_admin
--

CREATE INDEX sessions_last_activity_index ON public.sessions USING btree (last_activity);


--
-- Name: sessions_user_id_index; Type: INDEX; Schema: public; Owner: md_admin
--

CREATE INDEX sessions_user_id_index ON public.sessions USING btree (user_id);


--
-- Name: blacklist blacklist_bad_foreign; Type: FK CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.blacklist
    ADD CONSTRAINT blacklist_bad_foreign FOREIGN KEY (bad) REFERENCES public.users(id);


--
-- Name: contestants contestants_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.contestants
    ADD CONSTRAINT contestants_id_foreign FOREIGN KEY (id) REFERENCES public.users(id);


--
-- Name: contestants contestants_season_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.contestants
    ADD CONSTRAINT contestants_season_id_foreign FOREIGN KEY (season_id) REFERENCES public.season(season_id);


--
-- Name: discord_access_tokens discord_access_tokens_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.discord_access_tokens
    ADD CONSTRAINT discord_access_tokens_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: apps fk_user; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.apps
    ADD CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: judge_upvotes judge_upvotes_app_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.judge_upvotes
    ADD CONSTRAINT judge_upvotes_app_id_foreign FOREIGN KEY (app_id) REFERENCES public.apps(id) ON DELETE CASCADE;


--
-- Name: judge_upvotes judge_upvotes_staff_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.judge_upvotes
    ADD CONSTRAINT judge_upvotes_staff_id_foreign FOREIGN KEY (staff_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: judges judges_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.judges
    ADD CONSTRAINT judges_id_foreign FOREIGN KEY (id) REFERENCES public.users(id);


--
-- Name: judges judges_season_id_round_foreign; Type: FK CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.judges
    ADD CONSTRAINT judges_season_id_round_foreign FOREIGN KEY (season_id, round) REFERENCES public.round(season_id, round_number);


--
-- Name: player_artists player_artists_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.player_artists
    ADD CONSTRAINT player_artists_id_foreign FOREIGN KEY (id) REFERENCES public.users(id);


--
-- Name: player_awards player_awards_award_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.player_awards
    ADD CONSTRAINT player_awards_award_id_foreign FOREIGN KEY (award_id) REFERENCES public.awards(award_id);


--
-- Name: player_awards player_awards_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.player_awards
    ADD CONSTRAINT player_awards_id_foreign FOREIGN KEY (id) REFERENCES public.users(id);


--
-- Name: player_genres player_genres_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.player_genres
    ADD CONSTRAINT player_genres_id_foreign FOREIGN KEY (id) REFERENCES public.users(id);


--
-- Name: round round_season_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.round
    ADD CONSTRAINT round_season_id_foreign FOREIGN KEY (season_id) REFERENCES public.season(season_id);


--
-- Name: staff staff_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.staff
    ADD CONSTRAINT staff_id_foreign FOREIGN KEY (id) REFERENCES public.users(id);


--
-- Name: staff staff_season_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.staff
    ADD CONSTRAINT staff_season_id_foreign FOREIGN KEY (season_id) REFERENCES public.season(season_id);


--
-- Name: submissions submissions_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.submissions
    ADD CONSTRAINT submissions_id_foreign FOREIGN KEY (contestant_id) REFERENCES public.users(id);


--
-- Name: submissions submissions_judge_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.submissions
    ADD CONSTRAINT submissions_judge_id_foreign FOREIGN KEY (judge_id) REFERENCES public.users(id);


--
-- Name: submissions submissions_season_id_round_foreign; Type: FK CONSTRAINT; Schema: public; Owner: md_admin
--

ALTER TABLE ONLY public.submissions
    ADD CONSTRAINT submissions_season_id_round_foreign FOREIGN KEY (season_id, round) REFERENCES public.round(season_id, round_number);


--
-- PostgreSQL database dump complete
--


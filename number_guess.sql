--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22),
    games_played integer DEFAULT 0,
    best_game integer
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (2, 'user_1771522277656', NULL, 701);
INSERT INTO public.users VALUES (1, 'user_1771522277657', NULL, 415);
INSERT INTO public.users VALUES (18, 'user_1771523857426', NULL, 795);
INSERT INTO public.users VALUES (30, 'user_1771525468529', NULL, 270);
INSERT INTO public.users VALUES (17, 'user_1771523857427', NULL, 63);
INSERT INTO public.users VALUES (4, 'user_1771522512429', NULL, 91);
INSERT INTO public.users VALUES (29, 'user_1771525468530', NULL, 115);
INSERT INTO public.users VALUES (3, 'user_1771522512430', NULL, 304);
INSERT INTO public.users VALUES (5, 'user_1771522879165', NULL, NULL);
INSERT INTO public.users VALUES (6, 'user_1771522879164', NULL, NULL);
INSERT INTO public.users VALUES (7, 'user_1771523061042', NULL, NULL);
INSERT INTO public.users VALUES (8, 'user_1771523061041', NULL, NULL);
INSERT INTO public.users VALUES (20, 'user_1771523994561', NULL, 327);
INSERT INTO public.users VALUES (10, 'user_1771523269167', NULL, 43);
INSERT INTO public.users VALUES (9, 'user_1771523269168', NULL, 80);
INSERT INTO public.users VALUES (19, 'user_1771523994562', NULL, 56);
INSERT INTO public.users VALUES (12, 'user_1771523304244', NULL, 97);
INSERT INTO public.users VALUES (11, 'user_1771523304245', NULL, 198);
INSERT INTO public.users VALUES (33, 'user_1771526049514', 2, 535);
INSERT INTO public.users VALUES (22, 'user_1771525402526', NULL, 15);
INSERT INTO public.users VALUES (14, 'user_1771523354487', NULL, 728);
INSERT INTO public.users VALUES (21, 'user_1771525402527', NULL, 176);
INSERT INTO public.users VALUES (13, 'user_1771523354488', NULL, 90);
INSERT INTO public.users VALUES (32, 'user_1771526049515', 5, 139);
INSERT INTO public.users VALUES (31, 'pappu', NULL, 11);
INSERT INTO public.users VALUES (16, 'user_1771523392606', NULL, 340);
INSERT INTO public.users VALUES (15, 'user_1771523392607', NULL, 189);
INSERT INTO public.users VALUES (24, 'user_1771525407474', NULL, 61);
INSERT INTO public.users VALUES (35, 'user_1771526114110', 2, 292);
INSERT INTO public.users VALUES (34, 'user_1771526114111', 5, 96);
INSERT INTO public.users VALUES (23, 'user_1771525407475', NULL, 77);
INSERT INTO public.users VALUES (27, 'user_1771525408377', NULL, 76);
INSERT INTO public.users VALUES (28, 'user_1771525409118', NULL, 345);
INSERT INTO public.users VALUES (25, 'user_1771525408378', NULL, 28);
INSERT INTO public.users VALUES (26, 'user_1771525409119', NULL, 374);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 35, true);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- PostgreSQL database dump complete
--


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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    user_id integer NOT NULL,
    guesses integer NOT NULL,
    secret_number integer NOT NULL,
    played_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL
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
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (48, 22, 5, 500, '2025-12-29 08:08:57.974007');
INSERT INTO public.games VALUES (49, 22, 3, 500, '2025-12-29 08:08:57.974007');
INSERT INTO public.games VALUES (50, 23, 337, 336, '2025-12-29 08:09:24.50727');
INSERT INTO public.games VALUES (51, 23, 853, 852, '2025-12-29 08:09:24.854607');
INSERT INTO public.games VALUES (52, 24, 224, 223, '2025-12-29 08:09:25.070633');
INSERT INTO public.games VALUES (53, 24, 790, 789, '2025-12-29 08:09:25.386529');
INSERT INTO public.games VALUES (54, 23, 508, 505, '2025-12-29 08:09:25.666513');
INSERT INTO public.games VALUES (55, 23, 713, 712, '2025-12-29 08:09:25.965805');
INSERT INTO public.games VALUES (56, 23, 603, 602, '2025-12-29 08:09:26.276695');
INSERT INTO public.games VALUES (57, 25, 192, 191, '2025-12-29 08:20:05.437504');
INSERT INTO public.games VALUES (58, 25, 182, 181, '2025-12-29 08:20:05.711036');
INSERT INTO public.games VALUES (59, 26, 682, 681, '2025-12-29 08:20:05.997793');
INSERT INTO public.games VALUES (60, 26, 625, 624, '2025-12-29 08:20:06.297565');
INSERT INTO public.games VALUES (61, 25, 410, 407, '2025-12-29 08:20:06.575746');
INSERT INTO public.games VALUES (62, 25, 533, 532, '2025-12-29 08:20:06.875073');
INSERT INTO public.games VALUES (63, 25, 23, 22, '2025-12-29 08:20:07.106312');
INSERT INTO public.games VALUES (64, 28, 5, 100, '2025-12-29 08:21:22.561858');
INSERT INTO public.games VALUES (65, 28, 3, 200, '2025-12-29 08:21:22.561858');
INSERT INTO public.games VALUES (66, 29, 182, 181, '2025-12-29 08:21:32.613406');
INSERT INTO public.games VALUES (67, 30, 646, 645, '2025-12-29 08:21:33.05769');
INSERT INTO public.games VALUES (68, 29, 387, 384, '2025-12-29 08:21:33.277151');
INSERT INTO public.games VALUES (69, 29, 786, 785, '2025-12-29 08:21:33.533459');
INSERT INTO public.games VALUES (70, 29, 972, 971, '2025-12-29 08:21:33.806923');
INSERT INTO public.games VALUES (71, 32, 10, 100, '2025-12-29 08:22:49.671244');
INSERT INTO public.games VALUES (72, 32, 5, 200, '2025-12-29 08:22:49.671244');
INSERT INTO public.games VALUES (73, 32, 7, 300, '2025-12-29 08:22:49.671244');
INSERT INTO public.games VALUES (74, 33, 5, 4, '2025-12-29 08:23:01.026286');
INSERT INTO public.games VALUES (75, 33, 434, 433, '2025-12-29 08:23:01.282342');
INSERT INTO public.games VALUES (76, 34, 266, 265, '2025-12-29 08:23:01.528128');
INSERT INTO public.games VALUES (77, 34, 507, 506, '2025-12-29 08:23:01.792791');
INSERT INTO public.games VALUES (78, 33, 395, 392, '2025-12-29 08:23:02.028354');
INSERT INTO public.games VALUES (79, 33, 687, 686, '2025-12-29 08:23:02.273087');
INSERT INTO public.games VALUES (80, 33, 83, 82, '2025-12-29 08:23:02.480504');
INSERT INTO public.games VALUES (81, 35, 865, 864, '2025-12-29 08:35:14.028035');
INSERT INTO public.games VALUES (82, 35, 694, 693, '2025-12-29 08:35:14.281123');
INSERT INTO public.games VALUES (83, 36, 675, 674, '2025-12-29 08:35:14.529185');
INSERT INTO public.games VALUES (84, 36, 194, 193, '2025-12-29 08:35:14.747966');
INSERT INTO public.games VALUES (85, 35, 53, 50, '2025-12-29 08:35:14.93894');
INSERT INTO public.games VALUES (86, 35, 461, 460, '2025-12-29 08:35:15.199335');
INSERT INTO public.games VALUES (87, 35, 917, 916, '2025-12-29 08:35:15.466841');
INSERT INTO public.games VALUES (88, 37, 38, 37, '2025-12-29 08:37:37.20533');
INSERT INTO public.games VALUES (89, 37, 808, 807, '2025-12-29 08:37:37.491161');
INSERT INTO public.games VALUES (90, 38, 250, 249, '2025-12-29 08:37:37.702471');
INSERT INTO public.games VALUES (91, 38, 272, 271, '2025-12-29 08:37:37.909777');
INSERT INTO public.games VALUES (92, 37, 894, 891, '2025-12-29 08:37:38.175611');
INSERT INTO public.games VALUES (93, 37, 178, 177, '2025-12-29 08:37:38.399699');
INSERT INTO public.games VALUES (94, 37, 346, 345, '2025-12-29 08:37:38.623303');


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (22, 'testplayer');
INSERT INTO public.users VALUES (23, 'user_1767013764246');
INSERT INTO public.users VALUES (24, 'user_1767013764245');
INSERT INTO public.users VALUES (25, 'user_1767014405201');
INSERT INTO public.users VALUES (26, 'user_1767014405200');
INSERT INTO public.users VALUES (27, 'TestUser123');
INSERT INTO public.users VALUES (28, 'PlayerOne');
INSERT INTO public.users VALUES (29, 'user_1767014492173');
INSERT INTO public.users VALUES (30, 'user_1767014492172');
INSERT INTO public.users VALUES (31, 'AliceWonder');
INSERT INTO public.users VALUES (32, 'GameMaster');
INSERT INTO public.users VALUES (33, 'user_1767014580820');
INSERT INTO public.users VALUES (34, 'user_1767014580819');
INSERT INTO public.users VALUES (35, 'user_1767015313687');
INSERT INTO public.users VALUES (36, 'user_1767015313686');
INSERT INTO public.users VALUES (37, 'user_1767015456995');
INSERT INTO public.users VALUES (38, 'user_1767015456994');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 94, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 38, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--


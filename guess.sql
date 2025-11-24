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

DROP DATABASE guess;
--
-- Name: guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE guess OWNER TO freecodecamp;

\connect guess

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
    id integer NOT NULL,
    user_id integer,
    guesses integer NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_id_seq OWNER TO freecodecamp;

--
-- Name: games_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_id_seq OWNED BY public.games.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    id integer NOT NULL,
    username character varying(22) NOT NULL,
    games_played integer DEFAULT 0,
    best_game integer
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_id_seq OWNER TO freecodecamp;

--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: games id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN id SET DEFAULT nextval('public.games_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 3, 260);
INSERT INTO public.games VALUES (2, 3, 307);
INSERT INTO public.games VALUES (3, 4, 597);
INSERT INTO public.games VALUES (4, 4, 699);
INSERT INTO public.games VALUES (5, 3, 974);
INSERT INTO public.games VALUES (6, 3, 393);
INSERT INTO public.games VALUES (7, 3, 676);
INSERT INTO public.games VALUES (8, 7, 416);
INSERT INTO public.games VALUES (9, 8, 236);
INSERT INTO public.games VALUES (10, 7, 329);
INSERT INTO public.games VALUES (11, 7, 575);
INSERT INTO public.games VALUES (12, 7, 753);
INSERT INTO public.games VALUES (13, 10, 525);
INSERT INTO public.games VALUES (14, 11, 450);
INSERT INTO public.games VALUES (15, 10, 95);
INSERT INTO public.games VALUES (16, 10, 240);
INSERT INTO public.games VALUES (17, 10, 870);
INSERT INTO public.games VALUES (18, 12, 748);
INSERT INTO public.games VALUES (19, 13, 760);
INSERT INTO public.games VALUES (20, 12, 193);
INSERT INTO public.games VALUES (21, 12, 639);
INSERT INTO public.games VALUES (22, 12, 481);
INSERT INTO public.games VALUES (23, 14, 717);
INSERT INTO public.games VALUES (24, 14, 350);
INSERT INTO public.games VALUES (25, 15, 593);
INSERT INTO public.games VALUES (26, 15, 842);
INSERT INTO public.games VALUES (27, 14, 400);
INSERT INTO public.games VALUES (28, 14, 180);
INSERT INTO public.games VALUES (29, 14, 289);
INSERT INTO public.games VALUES (30, 9, 7);
INSERT INTO public.games VALUES (31, 16, 12);
INSERT INTO public.games VALUES (32, 9, 8);
INSERT INTO public.games VALUES (33, 9, 9);
INSERT INTO public.games VALUES (34, 9, 10);
INSERT INTO public.games VALUES (35, 9, 11);
INSERT INTO public.games VALUES (36, 17, 11);
INSERT INTO public.games VALUES (37, 18, 519);
INSERT INTO public.games VALUES (38, 18, 668);
INSERT INTO public.games VALUES (39, 19, 506);
INSERT INTO public.games VALUES (40, 19, 585);
INSERT INTO public.games VALUES (41, 18, 49);
INSERT INTO public.games VALUES (42, 18, 790);
INSERT INTO public.games VALUES (43, 18, 455);
INSERT INTO public.games VALUES (44, 9, 9);
INSERT INTO public.games VALUES (45, 20, 233);
INSERT INTO public.games VALUES (46, 20, 571);
INSERT INTO public.games VALUES (47, 21, 819);
INSERT INTO public.games VALUES (48, 21, 189);
INSERT INTO public.games VALUES (49, 20, 864);
INSERT INTO public.games VALUES (50, 20, 464);
INSERT INTO public.games VALUES (51, 20, 305);
INSERT INTO public.games VALUES (52, 22, 744);
INSERT INTO public.games VALUES (53, 22, 47);
INSERT INTO public.games VALUES (54, 23, 150);
INSERT INTO public.games VALUES (55, 23, 883);
INSERT INTO public.games VALUES (56, 22, 873);
INSERT INTO public.games VALUES (57, 22, 3);
INSERT INTO public.games VALUES (58, 22, 942);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'user_1764019053603', 0, NULL);
INSERT INTO public.users VALUES (2, 'user_1764019053602', 0, NULL);
INSERT INTO public.users VALUES (16, 'john', 1, 12);
INSERT INTO public.users VALUES (4, 'user_1764019181288', 2, 597);
INSERT INTO public.users VALUES (3, 'user_1764019181289', 5, 260);
INSERT INTO public.users VALUES (6, 'user_1764021269630', 1, 291);
INSERT INTO public.users VALUES (17, 'Gus', 1, 11);
INSERT INTO public.users VALUES (5, 'user_1764021269631', 4, 210);
INSERT INTO public.users VALUES (8, 'user_1764021344072', 1, 236);
INSERT INTO public.users VALUES (19, 'user_1764022157109', 2, 506);
INSERT INTO public.users VALUES (7, 'user_1764021344073', 4, 329);
INSERT INTO public.users VALUES (11, 'user_1764021600073', 1, 450);
INSERT INTO public.users VALUES (18, 'user_1764022157110', 5, 49);
INSERT INTO public.users VALUES (9, 'gus', 6, 7);
INSERT INTO public.users VALUES (10, 'user_1764021600074', 4, 95);
INSERT INTO public.users VALUES (13, 'user_1764021667466', 1, 760);
INSERT INTO public.users VALUES (12, 'user_1764021667467', 4, 193);
INSERT INTO public.users VALUES (21, 'user_1764022397296', 2, 189);
INSERT INTO public.users VALUES (20, 'user_1764022397297', 5, 233);
INSERT INTO public.users VALUES (15, 'user_1764021698585', 2, 593);
INSERT INTO public.users VALUES (14, 'user_1764021698586', 5, 180);
INSERT INTO public.users VALUES (23, 'user_1764022431518', 2, 150);
INSERT INTO public.users VALUES (22, 'user_1764022431519', 5, 3);


--
-- Name: games_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_id_seq', 58, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_id_seq', 23, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- PostgreSQL database dump complete
--


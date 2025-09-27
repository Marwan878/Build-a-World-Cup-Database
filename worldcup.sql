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

DROP DATABASE worldcup;
--
-- Name: worldcup; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE worldcup WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE worldcup OWNER TO freecodecamp;

\connect worldcup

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
    year integer NOT NULL,
    round character varying(50) NOT NULL,
    winner_goals integer NOT NULL,
    opponent_goals integer NOT NULL,
    winner_id integer NOT NULL,
    opponent_id integer NOT NULL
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
-- Name: teams; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.teams (
    team_id integer NOT NULL,
    name character varying(150) NOT NULL
);


ALTER TABLE public.teams OWNER TO freecodecamp;

--
-- Name: teams_team_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.teams_team_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.teams_team_id_seq OWNER TO freecodecamp;

--
-- Name: teams_team_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.teams_team_id_seq OWNED BY public.teams.team_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: teams team_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams ALTER COLUMN team_id SET DEFAULT nextval('public.teams_team_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (161, 2018, 'Final', 4, 2, 181, 182);
INSERT INTO public.games VALUES (162, 2018, 'Third Place', 2, 0, 183, 184);
INSERT INTO public.games VALUES (163, 2018, 'Semi-Final', 2, 1, 182, 184);
INSERT INTO public.games VALUES (164, 2018, 'Semi-Final', 1, 0, 181, 183);
INSERT INTO public.games VALUES (165, 2018, 'Quarter-Final', 3, 2, 182, 185);
INSERT INTO public.games VALUES (166, 2018, 'Quarter-Final', 2, 0, 184, 186);
INSERT INTO public.games VALUES (167, 2018, 'Quarter-Final', 2, 1, 183, 187);
INSERT INTO public.games VALUES (168, 2018, 'Quarter-Final', 2, 0, 181, 188);
INSERT INTO public.games VALUES (169, 2018, 'Eighth-Final', 2, 1, 184, 189);
INSERT INTO public.games VALUES (170, 2018, 'Eighth-Final', 1, 0, 186, 190);
INSERT INTO public.games VALUES (171, 2018, 'Eighth-Final', 3, 2, 183, 191);
INSERT INTO public.games VALUES (172, 2018, 'Eighth-Final', 2, 0, 187, 192);
INSERT INTO public.games VALUES (173, 2018, 'Eighth-Final', 2, 1, 182, 193);
INSERT INTO public.games VALUES (174, 2018, 'Eighth-Final', 2, 1, 185, 194);
INSERT INTO public.games VALUES (175, 2018, 'Eighth-Final', 2, 1, 188, 195);
INSERT INTO public.games VALUES (176, 2018, 'Eighth-Final', 4, 3, 181, 196);
INSERT INTO public.games VALUES (177, 2014, 'Final', 1, 0, 197, 196);
INSERT INTO public.games VALUES (178, 2014, 'Third Place', 3, 0, 198, 187);
INSERT INTO public.games VALUES (179, 2014, 'Semi-Final', 1, 0, 196, 198);
INSERT INTO public.games VALUES (180, 2014, 'Semi-Final', 7, 1, 197, 187);
INSERT INTO public.games VALUES (181, 2014, 'Quarter-Final', 1, 0, 198, 199);
INSERT INTO public.games VALUES (182, 2014, 'Quarter-Final', 1, 0, 196, 183);
INSERT INTO public.games VALUES (183, 2014, 'Quarter-Final', 2, 1, 187, 189);
INSERT INTO public.games VALUES (184, 2014, 'Quarter-Final', 1, 0, 197, 181);
INSERT INTO public.games VALUES (185, 2014, 'Eighth-Final', 2, 1, 187, 200);
INSERT INTO public.games VALUES (186, 2014, 'Eighth-Final', 2, 0, 189, 188);
INSERT INTO public.games VALUES (187, 2014, 'Eighth-Final', 2, 0, 181, 201);
INSERT INTO public.games VALUES (188, 2014, 'Eighth-Final', 2, 1, 197, 202);
INSERT INTO public.games VALUES (189, 2014, 'Eighth-Final', 2, 1, 198, 192);
INSERT INTO public.games VALUES (190, 2014, 'Eighth-Final', 2, 1, 199, 203);
INSERT INTO public.games VALUES (191, 2014, 'Eighth-Final', 1, 0, 196, 190);
INSERT INTO public.games VALUES (192, 2014, 'Eighth-Final', 2, 1, 183, 204);


--
-- Data for Name: teams; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.teams VALUES (181, 'France');
INSERT INTO public.teams VALUES (182, 'Croatia');
INSERT INTO public.teams VALUES (183, 'Belgium');
INSERT INTO public.teams VALUES (184, 'England');
INSERT INTO public.teams VALUES (185, 'Russia');
INSERT INTO public.teams VALUES (186, 'Sweden');
INSERT INTO public.teams VALUES (187, 'Brazil');
INSERT INTO public.teams VALUES (188, 'Uruguay');
INSERT INTO public.teams VALUES (189, 'Colombia');
INSERT INTO public.teams VALUES (190, 'Switzerland');
INSERT INTO public.teams VALUES (191, 'Japan');
INSERT INTO public.teams VALUES (192, 'Mexico');
INSERT INTO public.teams VALUES (193, 'Denmark');
INSERT INTO public.teams VALUES (194, 'Spain');
INSERT INTO public.teams VALUES (195, 'Portugal');
INSERT INTO public.teams VALUES (196, 'Argentina');
INSERT INTO public.teams VALUES (197, 'Germany');
INSERT INTO public.teams VALUES (198, 'Netherlands');
INSERT INTO public.teams VALUES (199, 'Costa Rica');
INSERT INTO public.teams VALUES (200, 'Chile');
INSERT INTO public.teams VALUES (201, 'Nigeria');
INSERT INTO public.teams VALUES (202, 'Algeria');
INSERT INTO public.teams VALUES (203, 'Greece');
INSERT INTO public.teams VALUES (204, 'United States');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 192, true);


--
-- Name: teams_team_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.teams_team_id_seq', 204, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: teams name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT name_unique UNIQUE (name);


--
-- Name: teams teams_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_pkey PRIMARY KEY (team_id);


--
-- Name: games games_opponent_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_opponent_id_fkey FOREIGN KEY (opponent_id) REFERENCES public.teams(team_id);


--
-- Name: games games_winner_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_winner_id_fkey FOREIGN KEY (winner_id) REFERENCES public.teams(team_id);


--
-- PostgreSQL database dump complete
--


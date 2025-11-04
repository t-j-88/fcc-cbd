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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    star_id integer NOT NULL,
    name character varying(20) NOT NULL,
    area integer,
    volume integer,
    age_in_years numeric,
    type text
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    planet_id integer NOT NULL,
    name character varying(20) NOT NULL,
    area integer,
    volume integer,
    age numeric,
    material text,
    has_life boolean,
    has_water boolean
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: more_info; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.more_info (
    more_info_id integer NOT NULL,
    object_id integer,
    name character varying(20) NOT NULL,
    description text
);


ALTER TABLE public.more_info OWNER TO freecodecamp;

--
-- Name: more_info_more_info_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.more_info_more_info_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.more_info_more_info_id_seq OWNER TO freecodecamp;

--
-- Name: more_info_more_info_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.more_info_more_info_id_seq OWNED BY public.more_info.more_info_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    star_id integer NOT NULL,
    moon_id integer NOT NULL,
    name character varying(20) NOT NULL,
    area integer,
    volume integer,
    age numeric,
    material text,
    has_life boolean,
    has_water boolean
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    galaxy_id integer NOT NULL,
    planet_id integer NOT NULL,
    name character varying(20) NOT NULL,
    area integer,
    volume integer,
    age numeric,
    type text
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: more_info more_info_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.more_info ALTER COLUMN more_info_id SET DEFAULT nextval('public.more_info_more_info_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 1, 'Milky Way', 495, 879, 274, 'Elliptical');
INSERT INTO public.galaxy VALUES (2, 2, 'Big Galaxy', 660, 330, 940, 'Spiral');
INSERT INTO public.galaxy VALUES (3, 3, 'The Nebula', 81, 79, 870, 'Elliptical');
INSERT INTO public.galaxy VALUES (4, 4, 'Far Far Away', 718, 440, 14, 'Quasar');
INSERT INTO public.galaxy VALUES (5, 5, 'Even Further Way', 329, 899, 263, 'Irregular');
INSERT INTO public.galaxy VALUES (6, 6, 'Deep Space Field', 223, 127, 555, 'Elliptical');
INSERT INTO public.galaxy VALUES (7, 7, 'Pillar of Creation', 993, 745, 607, 'Quasar');
INSERT INTO public.galaxy VALUES (8, 8, 'Black Mass', 107, 612, 110, 'Elliptical');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 1, 'Tatooine Moon 1', 781, 121, 336, 'Rocks', false, false);
INSERT INTO public.moon VALUES (2, 1, 'Tatooine Moon 2', 102, 685, 832, 'Rocks', false, false);
INSERT INTO public.moon VALUES (3, 1, 'Tatooine Moon 3', 943, 438, 603, 'Rocks', false, false);
INSERT INTO public.moon VALUES (4, 1, 'Tatooine Moon 4', 551, 857, 72, 'Rocks', false, false);
INSERT INTO public.moon VALUES (5, 1, 'Tatooine Moon 5', 26, 933, 884, 'Rocks', false, false);
INSERT INTO public.moon VALUES (6, 1, 'Tatooine Moon 6', 128, 204, 313, 'Rocks', false, false);
INSERT INTO public.moon VALUES (7, 1, 'Tatooine Moon 7', 211, 481, 602, 'Rocks', false, false);
INSERT INTO public.moon VALUES (8, 1, 'Tatooine Moon 8', 894, 296, 863, 'Rocks', false, false);
INSERT INTO public.moon VALUES (9, 1, 'Tatooine Moon 9', 293, 909, 820, 'Rocks', false, false);
INSERT INTO public.moon VALUES (10, 1, 'Tatooine Moon 10', 306, 892, 775, 'Rocks', false, false);
INSERT INTO public.moon VALUES (11, 1, 'Tatooine Moon 11', 707, 472, 485, 'Rocks', false, false);
INSERT INTO public.moon VALUES (12, 1, 'Tatooine Moon 12', 279, 796, 398, 'Rocks', false, false);
INSERT INTO public.moon VALUES (13, 8, 'Hoth Moon 1', 817, 560, 655, 'Rocks', false, false);
INSERT INTO public.moon VALUES (14, 8, 'Hoth Moon 2', 572, 886, 801, 'Rocks', false, false);
INSERT INTO public.moon VALUES (15, 8, 'Hoth Moon 3', 875, 283, 476, 'Rocks', false, false);
INSERT INTO public.moon VALUES (16, 8, 'Hoth Moon 4', 288, 494, 608, 'Rocks', false, false);
INSERT INTO public.moon VALUES (17, 2, 'Bespin Moon 1', 659, 908, 71, 'Rocks', false, false);
INSERT INTO public.moon VALUES (18, 2, 'Bespin Moon 2', 795, 870, 153, 'Rocks', false, false);
INSERT INTO public.moon VALUES (19, 2, 'Bespin Moon 3', 216, 443, 990, 'Rocks', false, false);
INSERT INTO public.moon VALUES (20, 2, 'Bespin Moon 4', 39, 698, 605, 'Rocks', false, false);


--
-- Data for Name: more_info; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.more_info VALUES (1, 1, '1', 'text');
INSERT INTO public.more_info VALUES (2, 2, '2', 'text2');
INSERT INTO public.more_info VALUES (3, 3, '3', 'text3');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 1, 1, 'Tattooine I', 109, 873, 226, 'Desert', true, true);
INSERT INTO public.planet VALUES (2, 2, 2, 'Coruscant I', 417, 713, 661, 'Urban', true, true);
INSERT INTO public.planet VALUES (3, 3, 3, 'Jeddah I', 317, 794, 633, 'Desert', true, true);
INSERT INTO public.planet VALUES (4, 4, 4, 'Scarif I', 546, 251, 48, 'Water', true, true);
INSERT INTO public.planet VALUES (5, 5, 5, 'Jakku I', 627, 252, 164, 'Desert', true, false);
INSERT INTO public.planet VALUES (6, 6, 6, 'Alderan I', 184, 39, 850, 'Urban', true, true);
INSERT INTO public.planet VALUES (7, 7, 7, 'Naboo I', 602, 335, 5, 'Fauna', true, true);
INSERT INTO public.planet VALUES (8, 8, 8, 'Hoth I', 91, 42, 596, 'Snow', true, true);
INSERT INTO public.planet VALUES (9, 9, 9, 'Bespin I', 542, 297, 854, 'Unknown', true, true);
INSERT INTO public.planet VALUES (10, 9, 10, 'Bespin II', 910, 193, 28, 'Unknown', true, true);
INSERT INTO public.planet VALUES (11, 9, 11, 'Bespin III', 385, 60, 779, 'Unknown', true, true);
INSERT INTO public.planet VALUES (12, 9, 12, 'Bespin IV', 279, 451, 644, 'Unknown', true, true);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 1, 1, 'Tattooine', 784, 531, 719, 'Red Dwarf');
INSERT INTO public.star VALUES (2, 2, 2, 'Coruscant', 571, 734, 815, 'Brown Dwarf');
INSERT INTO public.star VALUES (3, 3, 3, 'Jeddah', 675, 902, 39, 'Purple Giant');
INSERT INTO public.star VALUES (4, 4, 4, 'Scarif', 321, 252, 300, 'Red Dwarf');
INSERT INTO public.star VALUES (5, 5, 5, 'Jakku', 350, 467, 5, 'Brown Dwarf');
INSERT INTO public.star VALUES (6, 6, 6, 'Alderan', 304, 491, 86, 'Purple Giant');
INSERT INTO public.star VALUES (7, 7, 7, 'Naboo', 453, 615, 770, 'Red Dwarf');
INSERT INTO public.star VALUES (8, 8, 8, 'Hoth', 279, 218, 148, 'Brown Dwarf');
INSERT INTO public.star VALUES (9, 8, 8, 'Bespin', 38, 458, 437, 'Purple Giant');


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 1, false);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 1, false);


--
-- Name: more_info_more_info_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.more_info_more_info_id_seq', 1, false);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 1, false);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 1, false);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: more_info more_info_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.more_info
    ADD CONSTRAINT more_info_name_key UNIQUE (name);


--
-- Name: more_info more_info_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.more_info
    ADD CONSTRAINT more_info_pkey PRIMARY KEY (more_info_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: galaxy galaxy_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_moon_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_moon_id_fkey FOREIGN KEY (moon_id) REFERENCES public.moon(moon_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: star star_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- PostgreSQL database dump complete
--


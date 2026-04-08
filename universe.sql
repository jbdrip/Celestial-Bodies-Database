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
-- Name: constellation; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.constellation (
    constellation_id integer NOT NULL,
    name character varying(100) NOT NULL,
    abbreviation character varying(5) NOT NULL,
    area_sq_degrees numeric(8,2) NOT NULL,
    number_of_stars integer NOT NULL,
    is_zodiac boolean NOT NULL,
    brightest_star character varying(100)
);


ALTER TABLE public.constellation OWNER TO freecodecamp;

--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.constellation_constellation_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.constellation_constellation_id_seq OWNER TO freecodecamp;

--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.constellation_constellation_id_seq OWNED BY public.constellation.constellation_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    age_in_millions_years integer NOT NULL,
    number_of_stars integer,
    has_black_hole boolean NOT NULL,
    is_observable boolean NOT NULL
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
    name character varying(100) NOT NULL,
    planet_id integer NOT NULL,
    radius_km integer NOT NULL,
    orbital_period_days numeric(10,4) NOT NULL,
    is_spherical boolean NOT NULL,
    has_atmosphere boolean NOT NULL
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
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(100) NOT NULL,
    star_id integer NOT NULL,
    orbital_period_days numeric(12,4) NOT NULL,
    diameter_km integer NOT NULL,
    has_moons boolean NOT NULL,
    is_habitable boolean NOT NULL,
    planet_type character varying(50)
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
    name character varying(100) NOT NULL,
    galaxy_id integer NOT NULL,
    age_in_millions_years integer NOT NULL,
    mass_solar_units numeric(10,4) NOT NULL,
    is_main_sequence boolean NOT NULL,
    has_planets boolean NOT NULL,
    spectral_type character varying(10)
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
-- Name: constellation constellation_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation ALTER COLUMN constellation_id SET DEFAULT nextval('public.constellation_constellation_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: constellation; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.constellation VALUES (1, 'Orion', 'Ori', 594.12, 81, false, 'Rigel');
INSERT INTO public.constellation VALUES (2, 'Ursa Major', 'UMa', 1279.66, 93, false, 'Alioth');
INSERT INTO public.constellation VALUES (3, 'Scorpius', 'Sco', 496.78, 46, true, 'Antares');
INSERT INTO public.constellation VALUES (4, 'Leo', 'Leo', 946.96, 53, true, 'Regulus');
INSERT INTO public.constellation VALUES (5, 'Cassiopeia', 'Cas', 598.41, 53, false, 'Schedar');
INSERT INTO public.constellation VALUES (6, 'Gemini', 'Gem', 513.76, 70, true, 'Pollux');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our home spiral galaxy', 13600, 400000, true, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest large galaxy to the Milky Way', 10000, 1000000, true, true);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Third-largest in the Local Group', 5000, 40000, false, true);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 'Classic spiral with active satellite galaxy', 8000, 300000, true, true);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 'Prominent dust lane and large bulge', 9000, 800000, true, true);
INSERT INTO public.galaxy VALUES (6, 'Centaurus A', 'Peculiar galaxy with a massive dust band', 12000, 500000, true, true);
INSERT INTO public.galaxy VALUES (7, 'Large Magellanic', 'Irregular satellite galaxy of the Milky Way', 1000, 30000, false, true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 1737, 27.3217, true, true);
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 11, 0.3189, false, false);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 6, 1.2624, false, false);
INSERT INTO public.moon VALUES (4, 'Io', 5, 1821, 1.7692, true, true);
INSERT INTO public.moon VALUES (5, 'Europa', 5, 1560, 3.5512, true, true);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 2631, 7.1546, true, true);
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 2410, 16.6890, true, true);
INSERT INTO public.moon VALUES (8, 'Amalthea', 5, 83, 0.4982, false, false);
INSERT INTO public.moon VALUES (9, 'Titan', 6, 2574, 15.9454, true, true);
INSERT INTO public.moon VALUES (10, 'Enceladus', 6, 252, 1.3702, true, true);
INSERT INTO public.moon VALUES (11, 'Mimas', 6, 198, 0.9424, true, false);
INSERT INTO public.moon VALUES (12, 'Dione', 6, 561, 2.7369, true, false);
INSERT INTO public.moon VALUES (13, 'Rhea', 6, 764, 4.5175, true, false);
INSERT INTO public.moon VALUES (14, 'Iapetus', 6, 735, 79.3215, true, false);
INSERT INTO public.moon VALUES (15, 'Miranda', 7, 235, 1.4135, true, false);
INSERT INTO public.moon VALUES (16, 'Ariel', 7, 579, 2.5204, true, false);
INSERT INTO public.moon VALUES (17, 'Umbriel', 7, 584, 4.1442, true, false);
INSERT INTO public.moon VALUES (18, 'Titania', 7, 788, 8.7059, true, false);
INSERT INTO public.moon VALUES (19, 'Oberon', 7, 761, 13.4632, true, false);
INSERT INTO public.moon VALUES (20, 'Triton', 8, 1353, 5.8768, true, true);
INSERT INTO public.moon VALUES (21, 'Nereid', 8, 170, 360.1362, false, false);
INSERT INTO public.moon VALUES (22, 'Larissa', 8, 97, 0.5548, false, false);
INSERT INTO public.moon VALUES (23, 'Elara', 5, 40, 259.6528, false, false);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 87.9691, 4879, false, false, 'Terrestrial');
INSERT INTO public.planet VALUES (2, 'Venus', 1, 224.7010, 12104, false, false, 'Terrestrial');
INSERT INTO public.planet VALUES (3, 'Earth', 1, 365.2500, 12742, true, true, 'Terrestrial');
INSERT INTO public.planet VALUES (4, 'Mars', 1, 686.9710, 6779, true, false, 'Terrestrial');
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 4332.5900, 139820, true, false, 'Gas Giant');
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 10759.2200, 116460, true, false, 'Gas Giant');
INSERT INTO public.planet VALUES (7, 'Uranus', 1, 30688.5000, 50724, true, false, 'Ice Giant');
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 60195.0000, 49244, true, false, 'Ice Giant');
INSERT INTO public.planet VALUES (9, 'Proxima b', 2, 11.1860, 13000, false, true, 'Terrestrial');
INSERT INTO public.planet VALUES (10, 'Proxima c', 2, 1928.0000, 18000, false, false, 'Super-Earth');
INSERT INTO public.planet VALUES (11, 'Tau Ceti e', 8, 162.8700, 15000, false, true, 'Super-Earth');
INSERT INTO public.planet VALUES (12, 'Tau Ceti f', 8, 636.1300, 18200, false, false, 'Super-Earth');
INSERT INTO public.planet VALUES (13, 'Gl 667Cc', 9, 28.1400, 14000, false, true, 'Super-Earth');
INSERT INTO public.planet VALUES (14, '58 Eri b', 10, 350.0000, 11000, true, false, 'Terrestrial');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 4600, 1.0000, true, true, 'G2V');
INSERT INTO public.star VALUES (2, 'Proxima Cen', 1, 500, 0.1221, true, true, 'M5.5Ve');
INSERT INTO public.star VALUES (3, 'Sirius A', 1, 242, 2.0630, true, false, 'A1V');
INSERT INTO public.star VALUES (4, 'Betelgeuse', 1, 8, 16.5000, false, false, 'M1-M2');
INSERT INTO public.star VALUES (5, 'Vega', 1, 455, 2.1350, true, false, 'A0Va');
INSERT INTO public.star VALUES (6, 'Rigel', 1, 8, 21.0000, false, false, 'B8Ia');
INSERT INTO public.star VALUES (7, 'Alpha Cen A', 1, 5300, 1.1000, true, false, 'G2V');
INSERT INTO public.star VALUES (8, 'Tau Ceti', 2, 5800, 0.7830, true, true, 'G8.5V');
INSERT INTO public.star VALUES (9, 'Gl 667C', 2, 200, 0.3300, true, true, 'M1.5V');
INSERT INTO public.star VALUES (10, '58 Eridani', 3, 3600, 0.9200, true, true, 'G3V');


--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.constellation_constellation_id_seq', 6, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 7, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 23, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 14, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 10, true);


--
-- Name: constellation constellation_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_name_key UNIQUE (name);


--
-- Name: constellation constellation_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_pkey PRIMARY KEY (constellation_id);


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
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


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
-- PostgreSQL database dump complete
--


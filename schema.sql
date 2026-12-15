-- =====================================================================
-- Cinémas de Dijon - schéma
-- Exécuté par le vérificateur sur une base vide, dans le schéma public.
-- =====================================================================

CREATE TABLE genre (
    id_genre INTEGER PRIMARY KEY,
    nom TEXT UNIQUE NOT NULL
);

CREATE TABLE film (
    id_film INTEGER PRIMARY KEY,
    titre TEXT UNIQUE NOT NULL,
    id_genre INTEGER NOT NULL REFERENCES genre(id_genre),
    duree INTEGER NOT NULL,
    annee_sortie INTEGER NOT NULL,
    CHECK (duree > 0),
    CHECK (annee_sortie >= 1888)
);

CREATE TABLE cinema (
    id_cinema INTEGER PRIMARY KEY,
    nom TEXT UNIQUE NOT NULL,
    adresse TEXT NOT NULL
);

CREATE TABLE salle (
    id_salle INTEGER PRIMARY KEY,
    id_cinema INTEGER NOT NULL REFERENCES cinema(id_cinema),
    nom TEXT NOT NULL,
    capacite INTEGER NOT NULL,
    CHECK (capacite > 0),
    UNIQUE (id_cinema, nom)
);

CREATE TABLE seance (
    id_seance INTEGER PRIMARY KEY,
    id_salle INTEGER NOT NULL REFERENCES salle(id_salle),
    id_film INTEGER NOT NULL REFERENCES film(id_film),
    debut TIMESTAMP NOT NULL,
    places_vendues INTEGER NOT NULL,
    prix NUMERIC(6,2),
    CHECK (places_vendues >= 0),
    CHECK (prix IS NULL OR prix > 0),
    UNIQUE (id_salle, debut)
);

CREATE VIEW v_cinema AS
SELECT nom AS cinema
FROM cinema;

CREATE VIEW v_film AS
SELECT f.titre AS film,
       g.nom AS genre,
       f.duree AS duree_min
FROM film f
INNER JOIN genre g ON f.id_genre = g.id_genre;

CREATE VIEW v_seance AS
SELECT c.nom AS cinema,
       sa.nom AS salle,
       f.titre AS film,
       s.debut,
       sa.capacite,
       s.places_vendues,
       s.prix
FROM seance s
INNER JOIN salle sa ON s.id_salle = sa.id_salle
INNER JOIN cinema c ON sa.id_cinema = c.id_cinema
INNER JOIN film f ON s.id_film = f.id_film;

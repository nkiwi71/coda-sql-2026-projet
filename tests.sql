-- =====================================================================
-- Cinémas de Dijon - contre-exemples
-- Chaque bloc commence par -- @refuse ou -- @accepte.
-- Le vérificateur annule chaque bloc après son exécution.
-- =====================================================================

-- @refuse capacité de salle nulle
INSERT INTO salle (id_salle, id_cinema, nom, capacite)
VALUES (9001, 1, 'Salle refusée 1', 0);

-- @refuse cinéma inexistant
INSERT INTO salle (id_salle, id_cinema, nom, capacite)
VALUES (9002, 9999, 'Salle refusée 2', 10);

-- @refuse durée de film négative
INSERT INTO film (id_film, titre, id_genre, duree, annee_sortie)
VALUES (9003, 'Film durée refusée', 1, -5, 2025);

-- @refuse genre inexistant
INSERT INTO film (id_film, titre, id_genre, duree, annee_sortie)
VALUES (9004, 'Film genre refusé', 9999, 90, 2025);

-- @refuse places vendues négatives
INSERT INTO seance (id_seance, id_salle, id_film, debut, places_vendues, prix)
VALUES (9005, 1, 1, '2099-01-11 10:00', -1, 10);

-- @refuse prix égal à zéro
INSERT INTO seance (id_seance, id_salle, id_film, debut, places_vendues, prix)
VALUES (9006, 1, 1, '2099-01-11 11:00', 0, 0);

-- @refuse deux séances dans la même salle au même moment
INSERT INTO seance (id_seance, id_salle, id_film, debut, places_vendues, prix)
VALUES (9007, 1, 1, '2027-01-11 15:00', 0, 10);

-- @refuse titre de film déjà utilisé
INSERT INTO film (id_film, titre, id_genre, duree, annee_sortie)
VALUES (9008, 'Dune : Deuxième partie', 1, 166, 2024);

-- @accepte prix inconnu
INSERT INTO seance (id_seance, id_salle, id_film, debut, places_vendues, prix)
VALUES (9009, 1, 1, '2099-01-11 12:00', 0, NULL);

-- @accepte salle avec une place
INSERT INTO salle (id_salle, id_cinema, nom, capacite)
VALUES (9010, 1, 'Salle acceptée une place', 1);

-- @accepte séance complète
INSERT INTO seance (id_seance, id_salle, id_film, debut, places_vendues, prix)
VALUES (9011, 2, 1, '2099-01-11 13:00', 90, 10);

-- @accepte film avec année de sortie valide
INSERT INTO film (id_film, titre, id_genre, duree, annee_sortie)
VALUES (9012, 'Film accepté', 1, 100, 2025);

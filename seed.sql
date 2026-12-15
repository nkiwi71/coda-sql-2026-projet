-- =====================================================================
-- Cinémas de Dijon - données d'exercice
-- Les noms et adresses des cinémas sont réels ; les salles, capacités,
-- séances, prix, durées de films fictifs et ventes sont des données
-- d'exercice, pas une programmation réelle.
-- =====================================================================

INSERT INTO genre (id_genre, nom) VALUES
    (1, 'Science-fiction'),
    (2, 'Animation'),
    (3, 'Drame'),
    (4, 'Concert'),
    (5, 'Comédie'),
    (6, 'Documentaire');

INSERT INTO cinema (id_cinema, nom, adresse) VALUES
    (1, 'Cinéville Dijon', '16 avenue Maréchal Foch, 21000 Dijon'),
    (2, 'Pathé Dijon', '12 parvis de l''UNESCO, 21000 Dijon'),
    (3, 'Cinéma Le Darcy', '8 place Darcy, 21000 Dijon'),
    (4, 'Cinéma L''Eldorado', '21 rue Alfred de Musset, 21000 Dijon'),
    (5, 'Cinémathèque régionale de Bourgogne Jean Douchet', '2 rue Auguste Comte, 21000 Dijon');

INSERT INTO salle (id_salle, id_cinema, nom, capacite) VALUES
    (1, 1, 'Salle 1', 150),
    (2, 1, 'Salle 2', 90),
    (3, 1, 'Salle 3', 120),
    (4, 1, 'Salle 4', 110),
    (5, 1, 'Salle 5', 95),
    (6, 1, 'Salle 6', 85),
    (7, 1, 'Salle 7', 80),
    (8, 1, 'Salle 8', 70),
    (9, 1, 'Salle 9', 65),
    (10, 1, 'Salle 10', 60),
    (11, 2, 'Salle 1', 140),
    (12, 2, 'Salle 2', 130),
    (13, 2, 'Salle 3', 120),
    (14, 2, 'Salle 4', 110),
    (15, 2, 'Salle 5', 100),
    (16, 2, 'Salle 6', 90),
    (17, 2, 'Salle 7', 85),
    (18, 2, 'Salle 8', 80),
    (19, 2, 'Salle 9', 75),
    (20, 3, 'Salle 1', 90),
    (21, 3, 'Salle 2', 80),
    (22, 3, 'Salle 3', 70),
    (23, 3, 'Salle 4', 60),
    (24, 3, 'Salle 5', 50),
    (25, 3, 'Salle 6', 40),
    (26, 4, 'Salle 1', 100),
    (27, 4, 'Salle 2', 70),
    (28, 4, 'Salle 3', 50),
    (29, 5, 'Salle 1', 90),
    (30, 5, 'Salle 2', 60);

INSERT INTO film (id_film, titre, id_genre, duree, annee_sortie) VALUES
    (1, 'Dune : Deuxième partie', 1, 166, 2024),
    (2, 'Le Robot sauvage', 2, 102, 2024),
    (3, 'Interstellar', 1, 169, 2014),
    (4, 'Billie Eilish - Hit Me Hard and Soft: The Tour (Live in 3D)', 4, 120, 2026),
    (5, 'Inception', 1, 148, 2010),
    (6, 'Spider-Man: Across the Spider-Verse', 2, 140, 2023),
    (7, 'Le Fabuleux Destin d''Amélie Poulain', 3, 122, 2001),
    (8, 'Whiplash', 3, 107, 2014),
    (9, 'Parasite', 3, 132, 2019),
    (10, 'Le Voyage de Chihiro', 2, 125, 2001),
    (11, 'Les Étoiles de minuit', 3, 114, 2025),
    (12, 'La Dernière Bobine', 5, 98, 2025),
    (13, 'Planète bleue : demain', 6, 91, 2025),
    (14, 'Code Jupiter', 1, 130, 2026),
    (15, 'Le Château des nuages', 2, 104, 2024),
    (16, 'Un dimanche à Dijon', 5, 105, 2025);

INSERT INTO seance
    (id_seance, id_salle, id_film, debut, places_vendues, prix)
VALUES
    -- Dune est projeté dans trois cinémas durant la semaine.
    (1, 1, 1, '2027-01-11 15:00:00', 40, 11),
    (2, 20, 1, '2027-01-12 16:00:00', 0, 9),
    (3, 26, 1, '2027-01-11 20:00:00', 43, 10),

    -- Séances de la semaine, avec une séance complète.
    (4, 11, 2, '2027-01-12 17:00:00', 140, 12),
    (5, 1, 5, '2027-01-13 18:00:00', 83, 10),
    (6, 1, 6, '2027-01-14 20:00:00', 120, 11),

    -- Cette séance et la séance 2 sont ex æquo au plus faible remplissage.
    (7, 21, 3, '2027-01-13 13:00:00', 0, 8),
    (8, 20, 7, '2027-01-13 19:00:00', 50, 7),
    (9, 20, 8, '2027-01-15 15:00:00', 20, NULL),
    (10, 25, 10, '2027-01-17 17:00:00', 40, 9),
    (11, 26, 2, '2027-01-12 17:00:00', 100, 10),

    -- Séance le dimanche après 20 h.
    (12, 28, 4, '2027-01-17 21:00:00', 68, 13),
    (13, 27, 6, '2027-01-14 21:00:00', 65, 10),

    -- Le cinéma 5 et Parasite n'ont pas de séance pendant la semaine.
    -- Ces séances sont respectivement avant et après la semaine de référence.
    (14, 29, 9, '2027-01-10 18:00:00', 25, 8),
    (15, 29, 9, '2027-01-20 19:00:00', 30, 8),

    -- Séances supplémentaires réparties entre les cinémas.
    (16, 5, 11, '2027-01-15 17:00:00', 74, 10),
    (17, 21, 12, '2027-01-14 16:00:00', 61, 9),
    (18, 27, 13, '2027-01-16 17:00:00', 40, 8),
    (19, 6, 14, '2027-01-15 20:30:00', 55, 11),
    (20, 22, 15, '2027-01-16 14:00:00', 70, 12),
    (21, 24, 4, '2027-01-17 18:00:00', 45, 13),
    (22, 27, 12, '2027-01-16 20:00:00', 38, 9),
    (23, 30, 11, '2027-01-09 16:00:00', 20, 8),
    (24, 30, 16, '2027-01-21 16:00:00', 18, 8),
    (25, 7, 1, '2027-01-17 21:30:00', 95, 11),
    (26, 22, 14, '2027-01-17 22:00:00', 1, 10),
    (27, 28, 4, '2027-01-14 18:00:00', 50, NULL),
    (28, 4, 16, '2027-01-16 18:00:00', 80, 9);

-- =====================================================================
-- Cinémas de Dijon - requêtes
-- Une seule requête SELECT après chaque marqueur « -- Qn ». Ne changez
-- ni les marqueurs ni les noms de colonnes demandés.
-- Semaine de référence : du lundi 11 au dimanche 17 janvier 2027.
-- =====================================================================

-- Q1 Séances de la semaine et prix moyen, pour chaque cinéma (cinema, nb_seances, prix_moyen)
SELECT c.nom AS cinema,
       COUNT(s.id_seance) AS nb_seances,
       ROUND(AVG(s.prix), 2) AS prix_moyen
FROM cinema c
LEFT JOIN salle sa ON sa.id_cinema = c.id_cinema
LEFT JOIN seance s
       ON s.id_salle = sa.id_salle
      AND s.debut >= '2027-01-11 00:00'
      AND s.debut < '2027-01-18 00:00'
GROUP BY c.id_cinema, c.nom;


-- Q2 Séance la moins remplie, ex æquo compris (cinema, salle, film, debut, taux_remplissage)
SELECT c.nom AS cinema,
       sa.nom AS salle,
       f.titre AS film,
       s.debut,
       ROUND(s.places_vendues * 100.0 / sa.capacite, 2)
           AS taux_remplissage
FROM seance s
INNER JOIN salle sa ON s.id_salle = sa.id_salle
INNER JOIN cinema c ON sa.id_cinema = c.id_cinema
INNER JOIN film f ON s.id_film = f.id_film
WHERE s.debut >= '2027-01-11 00:00'
  AND s.debut < '2027-01-18 00:00'
ORDER BY s.places_vendues * 100.0 / sa.capacite
FETCH FIRST 1 ROWS WITH TIES;


-- Q3 Films projetés dans au moins 3 cinémas (film, nb_cinemas)
SELECT f.titre AS film,
       COUNT(DISTINCT c.id_cinema) AS nb_cinemas
FROM seance s
INNER JOIN salle sa ON s.id_salle = sa.id_salle
INNER JOIN cinema c ON sa.id_cinema = c.id_cinema
INNER JOIN film f ON s.id_film = f.id_film
WHERE s.debut >= '2027-01-11 00:00'
  AND s.debut < '2027-01-18 00:00'
GROUP BY f.id_film, f.titre
HAVING COUNT(DISTINCT c.id_cinema) >= 3
ORDER BY nb_cinemas DESC, film;


-- Q4 Films sans aucune séance de la semaine à moins de 7 € (film)
SELECT f.titre AS film
FROM film f
WHERE NOT EXISTS (
    SELECT 1
    FROM seance s
    WHERE s.id_film = f.id_film
      AND s.debut >= '2027-01-11 00:00'
      AND s.debut < '2027-01-18 00:00'
      AND s.prix < 7
);


-- Q5 Top 3 des films par places vendues, ex æquo compris (film, places_vendues)
SELECT f.titre AS film,
       SUM(s.places_vendues) AS places_vendues
FROM seance s
INNER JOIN film f ON s.id_film = f.id_film
WHERE s.debut >= '2027-01-11 00:00'
  AND s.debut < '2027-01-18 00:00'
GROUP BY f.id_film, f.titre
ORDER BY places_vendues DESC
FETCH FIRST 3 ROWS WITH TIES;

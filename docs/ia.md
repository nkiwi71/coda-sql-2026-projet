# Une proposition d'IA, vérifiée

1. **Prompt utilisé** (copié tel quel) :

aide moi ou je pourrait mettre les trois check les deux unique et 3 FK


2. **Proposition reçue** (extrait utile) :

L'IA a proposé de mettre un `CHECK` sur `places_vendues` pour vérifier que
ce nombre est supérieur ou égal à zéro.

3. **Ce que j'ai vérifié, et comment** (petit jeu de données, contre-exemple,
   calcul à la main...) :

La salle 1 de Cinéville Dijon a une capacité de 150 places dans `seed.sql`.
Le `CHECK (places_vendues >= 0)` ne vérifie que la limite basse : 151 est
supérieur à zéro, mais dépasse la capacité de la salle.

Pour vérifier ce cas dans une base de test, après avoir chargé `schema.sql`
et `seed.sql`, je peux exécuter :

```sql
BEGIN;

INSERT INTO seance (id_seance, id_salle, id_film, debut, places_vendues, prix)
VALUES (9999, 1, 1, '2099-01-01 10:00', 151, 10);

ROLLBACK;
```

Cette insertion devrait être refusée selon la règle métier, mais le schéma
actuel devrait l'accepter : il ne compare pas les places vendues à la
capacité. Il faut encore exécuter ce test pour confirmer le résultat.

4. **Ce que j'ai gardé, corrigé ou rejeté, et pourquoi** :

Je garde le `CHECK` pour empêcher les nombres négatifs, mais il ne suffit
pas à garantir la règle complète. La limite supérieure reste à gérer : la
capacité est dans une autre table et un `CHECK` simple ne la compare pas.

5. **Ce que j'aurais dû préciser dans le prompt** :
Je dois préciser que je veux vérifier les deux limites : les places vendues
doivent être au moins égales à zéro et ne pas dépasser la capacité de la
salle, qui se trouve dans une autre table.

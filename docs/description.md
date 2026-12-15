# Description fonctionnelle

## Ce que la base doit permettre

La base doit permettre de gérer les cinémas de Dijon, leurs salles, leurs films
et leurs séances.

## Entités et règles métier

- Un cinéma a un nom unique et une adresse.
- Un cinéma possède une ou plusieurs salles, mais peut n'avoir aucune séance
  programmée.
- Une salle appartient à un seul cinéma.
- Dans un même cinéma, deux salles ne peuvent pas avoir le même nom.
- Chaque salle a une capacité en places strictement positive.
- Un film a un titre unique, une durée en minutes positive, une année de sortie
  valide et appartient à un genre.
- Un genre peut être associé à plusieurs films.
- Une séance concerne un seul film et a lieu dans une seule salle.
- Une salle ne commence pas deux séances au même moment.
- Une séance possède une date et une heure de début.
- Une séance a un prix connu strictement positif ou un prix inconnu représenté
  par NULL.
- Le nombre de places vendues est compris entre zéro et la capacité de la salle.
- Les séances passées et futures sont conservées.

## Hypothèses
<!-- Ce que le sujet ne dit pas et que vous avez décidé. Une hypothèse = une
     phrase + pourquoi. Exemple : « Une séance ne projette qu'un film : les
     doubles programmes sont hors sujet. » -->

- Une séance projette un seul film : les doubles programmes ne sont pas pris en compte.
- Deux films ayant exactement le même titre sont considérés comme une seule
  œuvre : le titre identifie un film.
- Un film appartient à un seul genre : les films multi-genres ne sont pas pris
  en compte.
- Les tarifs réduits ne sont pas utilisés : une séance possède un seul prix plein.
- Les réservations individuelles ne sont pas suivies : seuls le nombre total de
  places vendues et la capacité de la salle sont conservés.
- Les doublages VO/VF ne sont pas distingués.
- Une adresse est enregistrée sous forme de texte sans séparation en rue,
  code postal et ville.

## Limites connues

- Une séance possède un seul prix plein.
- Les horaires de fin ne sont pas enregistrés.
- Le modèle ne gère pas les réservations ou achats individuels.
- Il ne conserve ni le nom ni l'identité des spectateurs.
- Les tarifs réduits, abonnements et remboursements ne sont pas pris en compte.
- Les acteurs, réalisateurs et distributeurs ne sont pas modélisés.
- La base ne gère pas les événements exceptionnels, comme une salle fermée
  ou une séance annulée.

# Diagramme

<!-- Diagramme entité-relation en Mermaid (rendu par GitHub). -->

```mermaid
erDiagram
    CINEMA ||--|{ SALLE : "possède"
    SALLE ||--o{ SEANCE : "accueille"
    FILM ||--o{ SEANCE : "est projeté dans"
    GENRE ||--o{ FILM : "catégorise"

    GENRE {
        int id_genre PK
        varchar nom UK
    }

    FILM {
        int id_film PK
        varchar titre UK
        int id_genre FK
        int duree
        int annee_sortie
    }

    CINEMA {
        int id_cinema PK
        varchar nom UK
        varchar adresse
    }

    SALLE {
        int id_salle PK
        int id_cinema FK
        varchar nom
        int capacite
    }


    SEANCE {
        int id_seance PK
        int id_salle FK
        int id_film FK
        timestamp debut
        decimal prix
        int places_vendues
    }
```

## Cardinalités
<!-- Lisez chaque relation dans les deux sens, en français. -->

- Un cinéma possède une ou plusieurs salles (1, n) ; une salle appartient à un seul cinéma (1, 1).
- Une salle peut accueillir zéro ou plusieurs séances (0, n) ; une séance a lieu dans une seule salle (1, 1).
- Un film peut être projeté dans zéro ou plusieurs séances (0, n) ; une séance concerne un seul film (1, 1).
- Un genre peut être associé à zéro ou plusieurs films (0, n) ; un film appartient à un seul genre (1, 1).
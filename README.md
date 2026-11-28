# 4a-isi-projet-db

Projet Pol-eat-heck (partie db).

## Collaborateurs

- [alimoussaoui178](https://github.com/alimoussaoui178)
- [shawskyy](https://github.com/shawskyy)
- [simosaj](https://github.com/simosaj)
- [mouaad009](https://github.com/mouaad009)
- [esirem-chassel](https://github.com/esirem-chassel) (enseignant)

## Autres dépôts

- [4a-isi-projet-db](https://github.com/alimoussaoui178/4a-isi-projet-db)
- [4a-isi-projet-front](https://github.com/alimoussaoui178/4a-isi-projet-front)
- [4a-isi-projet-back](https://github.com/alimoussaoui178/4a-isi-projet-back)


## Schéma relationnel

```mermaid
erDiagram
    users ||--o{ orders : passe
    orders ||--o{ order_items : contient
    products |o--o{ order_items : "produit commandé"
    menus |o--o{ order_items : "menu commandé"
    menus ||--o{ menu_products : contient
    products ||--o{ menu_products : compose
    menus ||--o{ menu_weekdays : "est servi"
    closing_days {
        TEXT date PK
        TEXT reason
    }
```

Une commande appartient à un utilisateur. Chaque ligne de `order_items` désigne exactement un produit ou un menu et conserve sa quantité et son prix unitaire en centimes au moment de la réservation.

La composition des menus se trouve dans `menu_products` et leurs jours de service dans `menu_weekdays`. Avant d’accepter une réservation, le back-end consulte `closing_days` pour vérifier que la date de retrait est ouverte.

## Créer la base en local

Depuis la racine du dépôt, ouvrir une nouvelle base avec SQLite :

```sh
sqlite3 polieatheck.db
```

Dans SQLite, exécuter le schéma une fois sur la base vide, puis vérifier que les huit tables apparaissent :

```text
.read schema.sql
.tables
```

À chaque nouvelle connexion, exécuter `PRAGMA foreign_keys = ON;` pour activer la vérification des clés étrangères. La commande `.quit` permet de revenir au terminal.

# Buvette de l'INSEA — Base de données Oracle SQL

Projet de modélisation et d'analyse SQL d'une buvette étudiante (INSEA Rabat), basé sur des données réelles : produits, prix, créneaux horaires, filières et suivi des ardoises (dettes).

## Structure du dépôt

| Fichier | Description |
| :--- | :--- |
| `01_schema.sql` | Création des 5 tables (`STUDENTS`, `PRODUCTS`, `ORDERS`, `ORDER_ITEMS`, `RESTOCK_LOG`) avec contraintes (`PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `CHECK`). |
| `02_data.sql` | Insertion de 110 lignes de données (20 étudiants, 10 produits, 25 commandes, 40 lignes de commande, 15 réapprovisionnements). |
| `03_queries.sql` | 10 requêtes analytiques Oracle SQL (chiffre d'affaires par créneau, marges, dettes par filière avec `ROLLUP`, taux de perte, CTE). |
| `04_transaction.sql` | Scénario transactionnel complet avec `INSERT`, `UPDATE`, `SAVEPOINT`, `ROLLBACK TO` et `COMMIT`. |
| `SKILLS.md` | Liste des compétences SQL mobilisées dans le projet. |
| `AI.md` | Transparence sur l'utilisation de l'IA lors de la conception. |

## Règles métier clés

- **Filières** : `DS`, `DSE`, `AF`, `RO`, `STAICO`, `DEMO` (promos `1A`, `2A`, `3A`).
- **Ardoise (`debt_dh`)** : dette comprise entre `0` et `200 DH` (aucun dépôt d'avance).
- **Produits (10)** : Café (5 DH), Café Crème (6 DH), Thé (2.5 DH), Mille-Feuille (2 DH), Msemen Chocolat (7 DH), Msemen Fromage (7 DH), Tortilla (15 DH), Pastichio (15 DH), Pizza (18 DH), Tacos (20 DH).
- **Créneaux** : `Matin`, `Petit-dej 10h30`, `Dejeuner 12h30`, `Soir 18h`.
- **Paiement** : `Cash` ou `Credit`.

## Exécution (Oracle SQL)

Exécuter les scripts dans l'ordre :
1. `@01_schema.sql`
2. `@02_data.sql`
3. `@03_queries.sql`
4. `@04_transaction.sql`

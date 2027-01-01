# Compétences Oracle SQL couvertes

1. **Modélisation DDL & Contraintes** : `CREATE TABLE`, `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `NOT NULL`, `DEFAULT`, `CHECK`.
2. **Insertion de données (DML)** : `INSERT INTO`, gestion des dates (`DATE`), horodatages (`TIMESTAMP`) et valeurs `NULL`.
3. **Jointures** : `INNER JOIN` multi-tables et `LEFT JOIN` (détection des étudiants sans commande et commandes non payées).
4. **Gestion des valeurs nulles** : `IS NULL` et `NVL` (visiteurs externes et pertes non inventoriées).
5. **Agrégation & Filtres** : `COUNT`, `SUM`, `AVG`, `ROUND`, `GROUP BY`, `HAVING`.
6. **Agrégation avancée** : `ROLLUP(filiere, promo)` pour les sous-totaux d'ardoises.
7. **Logique conditionnelle** : `CASE WHEN ... THEN ... ELSE ... END` pour le niveau de risque des dettes.
8. **Sous-requêtes** : comparaison avec la moyenne globale (`WHERE price_dh > (SELECT AVG(...))`).
9. **CTE (`WITH`)** : factorisation des dépenses par étudiant pour identifier les paniers supérieurs à la moyenne.
10. **Transactions ACID** : `INSERT`, `UPDATE`, `SAVEPOINT`, `ROLLBACK TO` et `COMMIT`.

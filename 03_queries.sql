-- ============================================================
-- 03_queries.sql : 10 requêtes analytiques "Buvette de l'INSEA"
-- ============================================================

-- Q1 : Chiffre d'affaires et nombre de commandes par créneau horaire
-- (Objectif : identifier le pic d'affluence, ex. Petit-dej 10h30 vs Dejeuner 12h30)
SELECT
    o.time_slot,
    COUNT(DISTINCT o.order_id)               AS nb_commandes,
    SUM(oi.qty * oi.unit_price_dh)           AS ca_total_dh
FROM ORDERS o
JOIN ORDER_ITEMS oi ON o.order_id = oi.order_id
GROUP BY o.time_slot
ORDER BY ca_total_dh DESC;

-- Q2 : Top produits vendus avec marge brute estimée
-- (Objectif : repérer les produits les plus rentables)
SELECT
    p.name,
    p.category,
    SUM(oi.qty)                                         AS qte_vendue,
    SUM(oi.qty * oi.unit_price_dh)                      AS ca_dh,
    SUM(oi.qty * (oi.unit_price_dh - p.cost_dh))        AS marge_dh
FROM PRODUCTS p
JOIN ORDER_ITEMS oi ON p.product_id = oi.product_id
GROUP BY p.name, p.category
ORDER BY marge_dh DESC;

-- Q3 : Étudiants qui n'ont encore passé aucune commande (LEFT JOIN + IS NULL)
-- (Objectif : vérifier la jointure externe, doit retourner 1019 et 1020)
SELECT
    s.student_id,
    s.promo,
    s.filiere,
    s.email
FROM STUDENTS s
LEFT JOIN ORDERS o ON s.student_id = o.student_id
WHERE o.order_id IS NULL
ORDER BY s.student_id;

-- Q4 : Commandes de visiteurs externes vs étudiants (gestion des NULL avec NVL)
SELECT
    o.order_id,
    NVL(TO_CHAR(o.student_id), 'VISITEUR EXTERNE') AS client,
    o.time_slot,
    o.payment_method,
    SUM(oi.qty * oi.unit_price_dh)                 AS total_dh
FROM ORDERS o
JOIN ORDER_ITEMS oi ON o.order_id = oi.order_id
GROUP BY o.order_id, o.student_id, o.time_slot, o.payment_method
ORDER BY o.order_id;

-- Q5 : Suivi des dettes (ardoises) par filière et par promo avec sous-totaux (ROLLUP)
SELECT
    NVL(filiere, 'TOTAL FILIERES') AS filiere,
    NVL(promo, 'TOUS')             AS promo,
    COUNT(*)                       AS nb_etudiants,
    SUM(debt_dh)                   AS dette_totale_dh,
    ROUND(AVG(debt_dh), 2)         AS dette_moyenne_dh
FROM STUDENTS
GROUP BY ROLLUP(filiere, promo)
ORDER BY filiere, promo;

-- Q6 : Étudiants débiteurs avec statut de risque (CASE) et commandes non payées
SELECT
    s.student_id,
    s.filiere,
    s.promo,
    s.debt_dh,
    COUNT(o.order_id) AS nb_commandes_impayees,
    CASE
        WHEN s.debt_dh >= 100 THEN 'Critique'
        WHEN s.debt_dh >= 50  THEN 'A surveiller'
        ELSE 'Faible'
    END AS niveau_risque
FROM STUDENTS s
LEFT JOIN ORDERS o
    ON s.student_id = o.student_id AND o.is_paid = 'N'
WHERE s.debt_dh > 0
GROUP BY s.student_id, s.filiere, s.promo, s.debt_dh
ORDER BY s.debt_dh DESC;

-- Q7 : Filières dont le chiffre d'affaires total dépasse 80 DH (GROUP BY + HAVING)
SELECT
    s.filiere,
    COUNT(DISTINCT o.order_id)     AS nb_commandes,
    SUM(oi.qty * oi.unit_price_dh) AS ca_dh
FROM STUDENTS s
JOIN ORDERS o       ON s.student_id = o.student_id
JOIN ORDER_ITEMS oi ON o.order_id = oi.order_id
GROUP BY s.filiere
HAVING SUM(oi.qty * oi.unit_price_dh) > 80
ORDER BY ca_dh DESC;

-- Q8 : Taux de perte (gaspillage) par fournisseur et produit (NVL sur qty_wasted NULL)
SELECT
    r.supplier_name,
    p.name                                                  AS produit,
    SUM(r.qty_added)                                        AS total_ajoute,
    SUM(NVL(r.qty_wasted, 0))                               AS total_jete,
    ROUND(100 * SUM(NVL(r.qty_wasted, 0)) / SUM(r.qty_added), 2) AS taux_perte_pct
FROM RESTOCK_LOG r
JOIN PRODUCTS p ON r.product_id = p.product_id
GROUP BY r.supplier_name, p.name
ORDER BY taux_perte_pct DESC;

-- Q9 : Produits dont le prix est supérieur à la moyenne de la buvette (sous-requête)
SELECT
    product_id,
    name,
    category,
    price_dh
FROM PRODUCTS
WHERE price_dh > (SELECT AVG(price_dh) FROM PRODUCTS)
ORDER BY price_dh DESC;

-- Q10 : Panier moyen global et étudiants dépensant au-dessus de cette moyenne (CTE / WITH)
WITH depenses_par_etudiant AS (
    SELECT
        o.student_id,
        SUM(oi.qty * oi.unit_price_dh) AS total_depense_dh
    FROM ORDERS o
    JOIN ORDER_ITEMS oi ON o.order_id = oi.order_id
    WHERE o.student_id IS NOT NULL
    GROUP BY o.student_id
)
SELECT
    s.student_id,
    s.filiere,
    d.total_depense_dh
FROM depenses_par_etudiant d
JOIN STUDENTS s ON d.student_id = s.student_id
WHERE d.total_depense_dh > (SELECT AVG(total_depense_dh) FROM depenses_par_etudiant)
ORDER BY d.total_depense_dh DESC;

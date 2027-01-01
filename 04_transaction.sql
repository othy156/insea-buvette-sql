-- ============================================================
-- 04_transaction.sql : Scénario transactionnel "Buvette de l'INSEA"
-- Objectif : Commande à crédit + mise à jour du stock + SAVEPOINT/ROLLBACK/COMMIT
-- ============================================================

-- 1. Vérifier l'état initial de l'étudiant 1002 et des stocks
SELECT student_id, filiere, debt_dh
FROM STUDENTS
WHERE student_id = 1002;

SELECT product_id, name, stock_qty, price_dh
FROM PRODUCTS
WHERE product_id IN (2003, 2009, 2010);

-- 2. Début de la transaction : nouvelle commande #3026 à crédit (Petit-dej / Dejeuner)
INSERT INTO ORDERS (order_id, student_id, order_ts, time_slot, payment_method, is_paid)
VALUES (3026, 1002, CURRENT_TIMESTAMP, 'Dejeuner 12h30', 'Credit', 'N');

-- Ajout d'un Tacos (20 DH) et d'un Thé (2.50 DH)
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh)
VALUES (4041, 3026, 2010, 1, 20.00);

INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh)
VALUES (4042, 3026, 2003, 1, 2.50);

-- Mise à jour des stocks correspondants
UPDATE PRODUCTS SET stock_qty = stock_qty - 1 WHERE product_id = 2010;
UPDATE PRODUCTS SET stock_qty = stock_qty - 1 WHERE product_id = 2003;

-- Mise à jour de la dette (ardoise) de l'étudiant 1002 (+22.50 DH)
UPDATE STUDENTS
SET debt_dh = debt_dh + 22.50
WHERE student_id = 1002;

-- Point de sauvegarde avant un ajout erroné
SAVEPOINT sp_avant_pizza;

-- 3. Erreur simulée : l'étudiant change d'avis après ajout d'une Pizza (18 DH)
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh)
VALUES (4043, 3026, 2009, 1, 18.00);

UPDATE PRODUCTS SET stock_qty = stock_qty - 1 WHERE product_id = 2009;
UPDATE STUDENTS SET debt_dh = debt_dh + 18.00 WHERE student_id = 1002;

-- Annulation uniquement de la Pizza grâce au SAVEPOINT
ROLLBACK TO sp_avant_pizza;

-- 4. Validation définitive de la commande (Tacos + Thé uniquement)
COMMIT;

-- 5. Vérification finale après COMMIT
SELECT student_id, filiere, debt_dh
FROM STUDENTS
WHERE student_id = 1002;

SELECT product_id, name, stock_qty
FROM PRODUCTS
WHERE product_id IN (2003, 2009, 2010);

SELECT order_id, item_id, product_id, qty, unit_price_dh
FROM ORDER_ITEMS
WHERE order_id = 3026;

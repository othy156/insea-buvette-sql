-- ============================================================
-- 02_data.sql : Données réelles pour "Buvette de l'INSEA"
-- Total : 20 étudiants + 10 produits + 25 commandes + 40 lignes + 15 réappro = 110 lignes
-- ============================================================

-- 1. STUDENTS (20 lignes) - Filières : DS, DSE, AF, RO, STAICO, DEMO
-- Les étudiants 1019 et 1020 n'ont aucune commande (LEFT JOIN)
INSERT INTO STUDENTS (student_id, promo, filiere, email, debt_dh) VALUES (1001, '1A', 'DS',     'stu1001@insea.ac.ma',   0.00);
INSERT INTO STUDENTS (student_id, promo, filiere, email, debt_dh) VALUES (1002, '1A', 'DS',     'stu1002@insea.ac.ma',  35.00);
INSERT INTO STUDENTS (student_id, promo, filiere, email, debt_dh) VALUES (1003, '1A', 'AF',     'stu1003@insea.ac.ma',   0.00);
INSERT INTO STUDENTS (student_id, promo, filiere, email, debt_dh) VALUES (1004, '1A', 'STAICO', 'stu1004@insea.ac.ma',  80.00);
INSERT INTO STUDENTS (student_id, promo, filiere, email, debt_dh) VALUES (1005, '1A', 'RO',     'stu1005@insea.ac.ma',   0.00);
INSERT INTO STUDENTS (student_id, promo, filiere, email, debt_dh) VALUES (1006, '2A', 'DS',     'stu1006@insea.ac.ma',  15.00);
INSERT INTO STUDENTS (student_id, promo, filiere, email, debt_dh) VALUES (1007, '2A', 'DS',     'stu1007@insea.ac.ma',   0.00);
INSERT INTO STUDENTS (student_id, promo, filiere, email, debt_dh) VALUES (1008, '2A', 'AF',     'stu1008@insea.ac.ma', 120.00);
INSERT INTO STUDENTS (student_id, promo, filiere, email, debt_dh) VALUES (1009, '2A', 'DEMO',   'stu1009@insea.ac.ma',   0.00);
INSERT INTO STUDENTS (student_id, promo, filiere, email, debt_dh) VALUES (1010, '2A', 'DSE',    'stu1010@insea.ac.ma',  45.00);
INSERT INTO STUDENTS (student_id, promo, filiere, email, debt_dh) VALUES (1011, '3A', 'DS',     'stu1011@insea.ac.ma',   0.00);
INSERT INTO STUDENTS (student_id, promo, filiere, email, debt_dh) VALUES (1012, '3A', 'AF',     'stu1012@insea.ac.ma',  20.00);
INSERT INTO STUDENTS (student_id, promo, filiere, email, debt_dh) VALUES (1013, '3A', 'STAICO', 'stu1013@insea.ac.ma',   0.00);
INSERT INTO STUDENTS (student_id, promo, filiere, email, debt_dh) VALUES (1014, '3A', 'RO',     'stu1014@insea.ac.ma',  60.00);
INSERT INTO STUDENTS (student_id, promo, filiere, email, debt_dh) VALUES (1015, '1A', 'DEMO',   'stu1015@insea.ac.ma',   0.00);
INSERT INTO STUDENTS (student_id, promo, filiere, email, debt_dh) VALUES (1016, '2A', 'STAICO', 'stu1016@insea.ac.ma',   5.00);
INSERT INTO STUDENTS (student_id, promo, filiere, email, debt_dh) VALUES (1017, '3A', 'DSE',    'stu1017@insea.ac.ma',   0.00);
INSERT INTO STUDENTS (student_id, promo, filiere, email, debt_dh) VALUES (1018, '1A', 'DSE',    'stu1018@insea.ac.ma',  95.00);
INSERT INTO STUDENTS (student_id, promo, filiere, email, debt_dh) VALUES (1019, '2A', 'RO',     'stu1019@insea.ac.ma',   0.00);
INSERT INTO STUDENTS (student_id, promo, filiere, email, debt_dh) VALUES (1020, '3A', 'DEMO',   'stu1020@insea.ac.ma',   0.00);

-- 2. PRODUCTS (10 vrais produits de la buvette)
INSERT INTO PRODUCTS (product_id, name, category, price_dh, cost_dh, stock_qty, is_perishable) VALUES (2001, 'Cafe',               'Cafe',         5.00,  1.50, 120, 'N');
INSERT INTO PRODUCTS (product_id, name, category, price_dh, cost_dh, stock_qty, is_perishable) VALUES (2002, 'Cafe Creme',         'Cafe',         6.00,  2.00, 100, 'N');
INSERT INTO PRODUCTS (product_id, name, category, price_dh, cost_dh, stock_qty, is_perishable) VALUES (2003, 'The',                'Cafe',         2.50,  0.80, 150, 'N');
INSERT INTO PRODUCTS (product_id, name, category, price_dh, cost_dh, stock_qty, is_perishable) VALUES (2004, 'Mille-Feuille',      'Viennoiserie', 2.00,  1.00,  40, 'Y');
INSERT INTO PRODUCTS (product_id, name, category, price_dh, cost_dh, stock_qty, is_perishable) VALUES (2005, 'Msemen Chocolat',    'Viennoiserie', 7.00,  3.50,  30, 'Y');
INSERT INTO PRODUCTS (product_id, name, category, price_dh, cost_dh, stock_qty, is_perishable) VALUES (2006, 'Msemen Fromage',     'Viennoiserie', 7.00,  3.50,  30, 'Y');
INSERT INTO PRODUCTS (product_id, name, category, price_dh, cost_dh, stock_qty, is_perishable) VALUES (2007, 'Tortilla',           'Sandwich',    15.00,  8.00,  20, 'Y');
INSERT INTO PRODUCTS (product_id, name, category, price_dh, cost_dh, stock_qty, is_perishable) VALUES (2008, 'Pastichio',          'Sandwich',    15.00,  8.50,  18, 'Y');
INSERT INTO PRODUCTS (product_id, name, category, price_dh, cost_dh, stock_qty, is_perishable) VALUES (2009, 'Pizza',              'Sandwich',    18.00, 10.00,  15, 'Y');
INSERT INTO PRODUCTS (product_id, name, category, price_dh, cost_dh, stock_qty, is_perishable) VALUES (2010, 'Tacos',              'Sandwich',    20.00, 11.50,  22, 'Y');

-- 3. ORDERS (25 lignes) - student_id NULL pour visiteurs externes (3005, 3012, 3020)
INSERT INTO ORDERS (order_id, student_id, order_ts, time_slot, payment_method, is_paid) VALUES (3001, 1001, TIMESTAMP '2026-12-10 08:15:00', 'Matin',           'Cash',   'Y');
INSERT INTO ORDERS (order_id, student_id, order_ts, time_slot, payment_method, is_paid) VALUES (3002, 1002, TIMESTAMP '2026-12-10 10:35:00', 'Petit-dej 10h30', 'Credit', 'N');
INSERT INTO ORDERS (order_id, student_id, order_ts, time_slot, payment_method, is_paid) VALUES (3003, 1003, TIMESTAMP '2026-12-10 10:42:00', 'Petit-dej 10h30', 'Cash',   'Y');
INSERT INTO ORDERS (order_id, student_id, order_ts, time_slot, payment_method, is_paid) VALUES (3004, 1004, TIMESTAMP '2026-12-10 12:35:00', 'Dejeuner 12h30',  'Credit', 'N');
INSERT INTO ORDERS (order_id, student_id, order_ts, time_slot, payment_method, is_paid) VALUES (3005, NULL, TIMESTAMP '2026-12-11 10:48:00', 'Petit-dej 10h30', 'Cash',   'Y');
INSERT INTO ORDERS (order_id, student_id, order_ts, time_slot, payment_method, is_paid) VALUES (3006, 1005, TIMESTAMP '2026-12-11 18:10:00', 'Soir 18h',        'Cash',   'Y');
INSERT INTO ORDERS (order_id, student_id, order_ts, time_slot, payment_method, is_paid) VALUES (3007, 1006, TIMESTAMP '2026-12-12 10:37:00', 'Petit-dej 10h30', 'Credit', 'N');
INSERT INTO ORDERS (order_id, student_id, order_ts, time_slot, payment_method, is_paid) VALUES (3008, 1007, TIMESTAMP '2026-12-12 12:45:00', 'Dejeuner 12h30',  'Cash',   'Y');
INSERT INTO ORDERS (order_id, student_id, order_ts, time_slot, payment_method, is_paid) VALUES (3009, 1008, TIMESTAMP '2026-12-13 10:50:00', 'Petit-dej 10h30', 'Credit', 'N');
INSERT INTO ORDERS (order_id, student_id, order_ts, time_slot, payment_method, is_paid) VALUES (3010, 1009, TIMESTAMP '2026-12-14 08:25:00', 'Matin',           'Cash',   'Y');
INSERT INTO ORDERS (order_id, student_id, order_ts, time_slot, payment_method, is_paid) VALUES (3011, 1010, TIMESTAMP '2026-12-14 10:40:00', 'Petit-dej 10h30', 'Credit', 'Y');
INSERT INTO ORDERS (order_id, student_id, order_ts, time_slot, payment_method, is_paid) VALUES (3012, NULL, TIMESTAMP '2026-12-15 12:40:00', 'Dejeuner 12h30',  'Cash',   'Y');
INSERT INTO ORDERS (order_id, student_id, order_ts, time_slot, payment_method, is_paid) VALUES (3013, 1011, TIMESTAMP '2026-12-15 10:39:00', 'Petit-dej 10h30', 'Cash',   'Y');
INSERT INTO ORDERS (order_id, student_id, order_ts, time_slot, payment_method, is_paid) VALUES (3014, 1012, TIMESTAMP '2026-12-16 18:15:00', 'Soir 18h',        'Credit', 'N');
INSERT INTO ORDERS (order_id, student_id, order_ts, time_slot, payment_method, is_paid) VALUES (3015, 1013, TIMESTAMP '2026-12-16 12:35:00', 'Dejeuner 12h30',  'Cash',   'Y');
INSERT INTO ORDERS (order_id, student_id, order_ts, time_slot, payment_method, is_paid) VALUES (3016, 1014, TIMESTAMP '2026-12-17 10:45:00', 'Petit-dej 10h30', 'Credit', 'N');
INSERT INTO ORDERS (order_id, student_id, order_ts, time_slot, payment_method, is_paid) VALUES (3017, 1015, TIMESTAMP '2026-12-18 08:10:00', 'Matin',           'Cash',   'Y');
INSERT INTO ORDERS (order_id, student_id, order_ts, time_slot, payment_method, is_paid) VALUES (3018, 1016, TIMESTAMP '2026-12-18 10:52:00', 'Petit-dej 10h30', 'Credit', 'Y');
INSERT INTO ORDERS (order_id, student_id, order_ts, time_slot, payment_method, is_paid) VALUES (3019, 1017, TIMESTAMP '2026-12-19 12:55:00', 'Dejeuner 12h30',  'Cash',   'Y');
INSERT INTO ORDERS (order_id, student_id, order_ts, time_slot, payment_method, is_paid) VALUES (3020, NULL, TIMESTAMP '2026-12-20 18:05:00', 'Soir 18h',        'Cash',   'Y');
INSERT INTO ORDERS (order_id, student_id, order_ts, time_slot, payment_method, is_paid) VALUES (3021, 1018, TIMESTAMP '2026-12-21 10:33:00', 'Petit-dej 10h30', 'Credit', 'N');
INSERT INTO ORDERS (order_id, student_id, order_ts, time_slot, payment_method, is_paid) VALUES (3022, 1001, TIMESTAMP '2026-12-22 10:44:00', 'Petit-dej 10h30', 'Cash',   'Y');
INSERT INTO ORDERS (order_id, student_id, order_ts, time_slot, payment_method, is_paid) VALUES (3023, 1006, TIMESTAMP '2026-12-23 12:40:00', 'Dejeuner 12h30',  'Cash',   'Y');
INSERT INTO ORDERS (order_id, student_id, order_ts, time_slot, payment_method, is_paid) VALUES (3024, 1007, TIMESTAMP '2026-12-24 10:46:00', 'Petit-dej 10h30', 'Cash',   'Y');
INSERT INTO ORDERS (order_id, student_id, order_ts, time_slot, payment_method, is_paid) VALUES (3025, 1008, TIMESTAMP '2026-12-25 12:50:00', 'Dejeuner 12h30',  'Credit', 'N');

-- 4. ORDER_ITEMS (40 lignes)
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4001, 3001, 2001, 1,  5.00);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4002, 3001, 2004, 2,  2.00);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4003, 3002, 2002, 1,  6.00);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4004, 3002, 2005, 1,  7.00);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4005, 3003, 2001, 2,  5.00);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4006, 3003, 2006, 1,  7.00);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4007, 3004, 2010, 1, 20.00);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4008, 3004, 2003, 1,  2.50);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4009, 3005, 2001, 1,  5.00);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4010, 3006, 2003, 1,  2.50);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4011, 3006, 2004, 2,  2.00);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4012, 3007, 2002, 1,  6.00);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4013, 3007, 2005, 1,  7.00);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4014, 3008, 2009, 1, 18.00);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4015, 3008, 2003, 1,  2.50);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4016, 3009, 2001, 2,  5.00);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4017, 3009, 2006, 1,  7.00);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4018, 3010, 2003, 1,  2.50);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4019, 3010, 2004, 2,  2.00);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4020, 3011, 2002, 1,  6.00);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4021, 3012, 2007, 1, 15.00);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4022, 3012, 2003, 1,  2.50);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4023, 3013, 2001, 1,  5.00);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4024, 3013, 2005, 1,  7.00);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4025, 3014, 2003, 1,  2.50);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4026, 3015, 2010, 1, 20.00);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4027, 3015, 2004, 1,  2.00);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4028, 3016, 2002, 2,  6.00);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4029, 3016, 2006, 1,  7.00);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4030, 3017, 2001, 1,  5.00);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4031, 3018, 2005, 1,  7.00);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4032, 3019, 2008, 1, 15.00);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4033, 3020, 2003, 2,  2.50);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4034, 3021, 2001, 1,  5.00);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4035, 3022, 2002, 1,  6.00);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4036, 3023, 2009, 1, 18.00);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4037, 3024, 2004, 2,  2.00);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4038, 3025, 2010, 1, 20.00);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4039, 3025, 2003, 1,  2.50);
INSERT INTO ORDER_ITEMS (item_id, order_id, product_id, qty, unit_price_dh) VALUES (4040, 3025, 2006, 1,  7.00);

-- 5. RESTOCK_LOG (15 lignes) - qty_wasted NULL lorsque la perte n'est pas encore inventoriée
INSERT INTO RESTOCK_LOG (log_id, product_id, supplier_name, qty_added, qty_wasted, log_date) VALUES (5001, 2001, 'Cafe Atlas',         100,    0, DATE '2026-12-09');
INSERT INTO RESTOCK_LOG (log_id, product_id, supplier_name, qty_added, qty_wasted, log_date) VALUES (5002, 2002, 'Cafe Atlas',          80,    0, DATE '2026-12-09');
INSERT INTO RESTOCK_LOG (log_id, product_id, supplier_name, qty_added, qty_wasted, log_date) VALUES (5003, 2003, 'Souk El Had',         90, NULL, DATE '2026-12-10');
INSERT INTO RESTOCK_LOG (log_id, product_id, supplier_name, qty_added, qty_wasted, log_date) VALUES (5004, 2004, 'Boulangerie Agdal',   60,    5, DATE '2026-12-10');
INSERT INTO RESTOCK_LOG (log_id, product_id, supplier_name, qty_added, qty_wasted, log_date) VALUES (5005, 2005, 'Preparation Buvette', 50,    4, DATE '2026-12-11');
INSERT INTO RESTOCK_LOG (log_id, product_id, supplier_name, qty_added, qty_wasted, log_date) VALUES (5006, 2006, 'Preparation Buvette', 50,    3, DATE '2026-12-12');
INSERT INTO RESTOCK_LOG (log_id, product_id, supplier_name, qty_added, qty_wasted, log_date) VALUES (5007, 2007, 'Snack Madinat',       30,    2, DATE '2026-12-12');
INSERT INTO RESTOCK_LOG (log_id, product_id, supplier_name, qty_added, qty_wasted, log_date) VALUES (5008, 2008, 'Snack Madinat',       25,    3, DATE '2026-12-13');
INSERT INTO RESTOCK_LOG (log_id, product_id, supplier_name, qty_added, qty_wasted, log_date) VALUES (5009, 2009, 'Snack Madinat',       20,    1, DATE '2026-12-14');
INSERT INTO RESTOCK_LOG (log_id, product_id, supplier_name, qty_added, qty_wasted, log_date) VALUES (5010, 2010, 'Snack Madinat',       30,    2, DATE '2026-12-15');
INSERT INTO RESTOCK_LOG (log_id, product_id, supplier_name, qty_added, qty_wasted, log_date) VALUES (5011, 2004, 'Boulangerie Agdal',   40, NULL, DATE '2026-12-16');
INSERT INTO RESTOCK_LOG (log_id, product_id, supplier_name, qty_added, qty_wasted, log_date) VALUES (5012, 2005, 'Preparation Buvette', 40,    2, DATE '2026-12-17');
INSERT INTO RESTOCK_LOG (log_id, product_id, supplier_name, qty_added, qty_wasted, log_date) VALUES (5013, 2006, 'Preparation Buvette', 40, NULL, DATE '2026-12-18');
INSERT INTO RESTOCK_LOG (log_id, product_id, supplier_name, qty_added, qty_wasted, log_date) VALUES (5014, 2009, 'Snack Madinat',       20,    2, DATE '2026-12-19');
INSERT INTO RESTOCK_LOG (log_id, product_id, supplier_name, qty_added, qty_wasted, log_date) VALUES (5015, 2010, 'Snack Madinat',       25,    0, DATE '2026-12-20');

COMMIT;

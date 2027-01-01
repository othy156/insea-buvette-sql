-- ============================================================
-- 01_schema.sql : Schéma de la base "Buvette de l'INSEA"
-- ============================================================

-- 1. Table des étudiants (avec suivi de l'ardoise / dette)
CREATE TABLE STUDENTS (
    student_id   NUMBER(6)     PRIMARY KEY,
    promo        VARCHAR2(5)   NOT NULL,
    filiere      VARCHAR2(20)  NOT NULL,
    email        VARCHAR2(100) UNIQUE NOT NULL,
    debt_dh      NUMBER(8, 2)  DEFAULT 0 NOT NULL,
    CONSTRAINT chk_promo   CHECK (promo IN ('1A', '2A', '3A')),
    CONSTRAINT chk_filiere CHECK (filiere IN ('DS', 'DSE', 'AF', 'RO', 'STAICO', 'DEMO')),
    CONSTRAINT chk_debt    CHECK (debt_dh >= 0 AND debt_dh <= 200) -- Plafond d'ardoise à 200 DH
);

-- 2. Table des produits vendus à la buvette
CREATE TABLE PRODUCTS (
    product_id     NUMBER(6)     PRIMARY KEY,
    name           VARCHAR2(80)  UNIQUE NOT NULL,
    category       VARCHAR2(30)  NOT NULL,
    price_dh       NUMBER(6, 2)  NOT NULL,
    cost_dh        NUMBER(6, 2)  NOT NULL,
    stock_qty      NUMBER(6)     DEFAULT 0 NOT NULL,
    is_perishable  CHAR(1)       DEFAULT 'N' NOT NULL,
    CONSTRAINT chk_category   CHECK (category IN ('Boisson', 'Sandwich', 'Snack', 'Cafe', 'Viennoiserie')),
    CONSTRAINT chk_price      CHECK (price_dh > 0),
    CONSTRAINT chk_cost       CHECK (cost_dh >= 0),
    CONSTRAINT chk_stock      CHECK (stock_qty >= 0),
    CONSTRAINT chk_perishable CHECK (is_perishable IN ('Y', 'N'))
);

-- 3. Table des commandes (student_id nullable pour les visiteurs externes)
CREATE TABLE ORDERS (
    order_id        NUMBER(8)     PRIMARY KEY,
    student_id      NUMBER(6)     NULL,
    order_ts        TIMESTAMP     DEFAULT CURRENT_TIMESTAMP NOT NULL,
    time_slot       VARCHAR2(20)  NOT NULL,
    payment_method  VARCHAR2(20)  NOT NULL,
    is_paid         CHAR(1)       DEFAULT 'Y' NOT NULL,
    CONSTRAINT fk_orders_student FOREIGN KEY (student_id) REFERENCES STUDENTS(student_id),
    CONSTRAINT chk_time_slot     CHECK (time_slot IN ('Matin', 'Pause 10h', 'Midi', 'Apres-midi')),
    CONSTRAINT chk_payment       CHECK (payment_method IN ('Cash', 'Credit', 'Carte')),
    CONSTRAINT chk_is_paid       CHECK (is_paid IN ('Y', 'N'))
);

-- 4. Lignes de commande
CREATE TABLE ORDER_ITEMS (
    item_id        NUMBER(10)    PRIMARY KEY,
    order_id       NUMBER(8)     NOT NULL,
    product_id     NUMBER(6)     NOT NULL,
    qty            NUMBER(4)     NOT NULL,
    unit_price_dh  NUMBER(6, 2)  NOT NULL,
    CONSTRAINT fk_items_order   FOREIGN KEY (order_id) REFERENCES ORDERS(order_id),
    CONSTRAINT fk_items_product FOREIGN KEY (product_id) REFERENCES PRODUCTS(product_id),
    CONSTRAINT chk_qty          CHECK (qty > 0),
    CONSTRAINT chk_unit_price   CHECK (unit_price_dh > 0)
);

-- 5. Journal de réapprovisionnement et des pertes (qty_wasted nullable)
CREATE TABLE RESTOCK_LOG (
    log_id         NUMBER(8)     PRIMARY KEY,
    product_id     NUMBER(6)     NOT NULL,
    supplier_name  VARCHAR2(80)  NOT NULL,
    qty_added      NUMBER(6)     NOT NULL,
    qty_wasted     NUMBER(6)     NULL,
    log_date       DATE          DEFAULT SYSDATE NOT NULL,
    CONSTRAINT fk_restock_product FOREIGN KEY (product_id) REFERENCES PRODUCTS(product_id),
    CONSTRAINT chk_qty_added      CHECK (qty_added > 0),
    CONSTRAINT chk_qty_wasted     CHECK (qty_wasted IS NULL OR qty_wasted >= 0)
);

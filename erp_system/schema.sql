-- ============================================================
-- ERP System - Core Schema
-- Modules: Inventory, Procurement, Sales, Finance, HR
-- ============================================================

CREATE DATABASE IF NOT EXISTS erp_system;
USE erp_system;

-- -----------------------------------------------
-- Organization structure
-- -----------------------------------------------

CREATE TABLE company (
    company_id      INT UNSIGNED    NOT NULL AUTO_INCREMENT,
    company_name    VARCHAR(150)    NOT NULL,
    tax_id          VARCHAR(50),
    address         VARCHAR(300),
    currency_code   CHAR(3)         DEFAULT 'USD',
    fiscal_year_start TINYINT       DEFAULT 1,  -- month number
    PRIMARY KEY (company_id)
);

CREATE TABLE department (
    dept_id         INT UNSIGNED    NOT NULL AUTO_INCREMENT,
    company_id      INT UNSIGNED    NOT NULL,
    dept_code       VARCHAR(20)     NOT NULL,
    dept_name       VARCHAR(100)    NOT NULL,
    parent_dept_id  INT UNSIGNED,
    cost_center     VARCHAR(20),
    is_active       TINYINT(1)      DEFAULT 1,
    PRIMARY KEY (dept_id),
    FOREIGN KEY (company_id) REFERENCES company(company_id),
    FOREIGN KEY (parent_dept_id) REFERENCES department(dept_id)
);

CREATE TABLE employee (
    emp_id          INT UNSIGNED    NOT NULL AUTO_INCREMENT,
    emp_code        VARCHAR(20)     NOT NULL UNIQUE,
    company_id      INT UNSIGNED    NOT NULL,
    dept_id         INT UNSIGNED    NOT NULL,
    first_name      VARCHAR(60)     NOT NULL,
    last_name       VARCHAR(60)     NOT NULL,
    job_title       VARCHAR(100),
    employment_type ENUM('full_time','part_time','contract','intern') DEFAULT 'full_time',
    manager_id      INT UNSIGNED,
    hire_date       DATE            NOT NULL,
    termination_date DATE,
    base_salary     DECIMAL(12,2),
    email           VARCHAR(120)    UNIQUE,
    phone           VARCHAR(20),
    is_active       TINYINT(1)      DEFAULT 1,
    PRIMARY KEY (emp_id),
    INDEX idx_dept (dept_id),
    FOREIGN KEY (company_id) REFERENCES company(company_id),
    FOREIGN KEY (dept_id)    REFERENCES department(dept_id),
    FOREIGN KEY (manager_id) REFERENCES employee(emp_id)
);

-- -----------------------------------------------
-- Product / Inventory
-- -----------------------------------------------

CREATE TABLE product_category (
    category_id     INT UNSIGNED    NOT NULL AUTO_INCREMENT,
    category_name   VARCHAR(100)    NOT NULL,
    parent_id       INT UNSIGNED,
    PRIMARY KEY (category_id),
    FOREIGN KEY (parent_id) REFERENCES product_category(category_id)
);

CREATE TABLE unit_of_measure (
    uom_code    VARCHAR(10)  NOT NULL,
    uom_name    VARCHAR(50)  NOT NULL,
    PRIMARY KEY (uom_code)
);

CREATE TABLE product (
    product_id      INT UNSIGNED    NOT NULL AUTO_INCREMENT,
    sku             VARCHAR(50)     NOT NULL UNIQUE,
    product_name    VARCHAR(200)    NOT NULL,
    category_id     INT UNSIGNED,
    uom_code        VARCHAR(10)     NOT NULL,
    description     TEXT,
    standard_cost   DECIMAL(15,4),
    list_price      DECIMAL(15,4),
    weight_kg       DECIMAL(8,3),
    is_purchasable  TINYINT(1)      DEFAULT 1,
    is_sellable     TINYINT(1)      DEFAULT 1,
    is_active       TINYINT(1)      DEFAULT 1,
    created_at      DATETIME        DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (product_id),
    INDEX idx_sku (sku),
    FOREIGN KEY (category_id) REFERENCES product_category(category_id),
    FOREIGN KEY (uom_code)    REFERENCES unit_of_measure(uom_code)
);

CREATE TABLE warehouse (
    warehouse_id    INT UNSIGNED    NOT NULL AUTO_INCREMENT,
    warehouse_code  VARCHAR(20)     NOT NULL UNIQUE,
    warehouse_name  VARCHAR(100)    NOT NULL,
    company_id      INT UNSIGNED    NOT NULL,
    address         VARCHAR(300),
    city            VARCHAR(80),
    country         VARCHAR(80),
    is_active       TINYINT(1)      DEFAULT 1,
    PRIMARY KEY (warehouse_id),
    FOREIGN KEY (company_id) REFERENCES company(company_id)
);

CREATE TABLE inventory (
    inventory_id    BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    product_id      INT UNSIGNED    NOT NULL,
    warehouse_id    INT UNSIGNED    NOT NULL,
    qty_on_hand     DECIMAL(15,4)   NOT NULL DEFAULT 0,
    qty_reserved    DECIMAL(15,4)   NOT NULL DEFAULT 0,
    qty_available   DECIMAL(15,4)   GENERATED ALWAYS AS (qty_on_hand - qty_reserved) VIRTUAL,
    reorder_point   DECIMAL(15,4)   DEFAULT 0,
    reorder_qty     DECIMAL(15,4)   DEFAULT 0,
    last_updated    DATETIME        DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (inventory_id),
    UNIQUE KEY uq_product_warehouse (product_id, warehouse_id),
    FOREIGN KEY (product_id)   REFERENCES product(product_id),
    FOREIGN KEY (warehouse_id) REFERENCES warehouse(warehouse_id)
);

CREATE TABLE inventory_movement (
    movement_id     BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    product_id      INT UNSIGNED    NOT NULL,
    warehouse_id    INT UNSIGNED    NOT NULL,
    movement_type   ENUM('receipt','dispatch','transfer_in','transfer_out','adjustment','return') NOT NULL,
    reference_type  VARCHAR(30),   -- 'PO', 'SO', 'WO', 'ADJ'
    reference_id    INT UNSIGNED,
    qty             DECIMAL(15,4)  NOT NULL,
    unit_cost       DECIMAL(15,4),
    moved_by        INT UNSIGNED,
    moved_at        DATETIME       DEFAULT CURRENT_TIMESTAMP,
    notes           VARCHAR(500),
    PRIMARY KEY (movement_id),
    INDEX idx_product_date (product_id, moved_at),
    FOREIGN KEY (product_id)   REFERENCES product(product_id),
    FOREIGN KEY (warehouse_id) REFERENCES warehouse(warehouse_id)
);

-- -----------------------------------------------
-- Procurement (Purchase)
-- -----------------------------------------------

CREATE TABLE vendor (
    vendor_id       INT UNSIGNED    NOT NULL AUTO_INCREMENT,
    vendor_code     VARCHAR(20)     NOT NULL UNIQUE,
    vendor_name     VARCHAR(150)    NOT NULL,
    contact_name    VARCHAR(100),
    email           VARCHAR(120),
    phone           VARCHAR(20),
    address         VARCHAR(300),
    country         VARCHAR(80),
    payment_terms   INT             DEFAULT 30,  -- days
    currency_code   CHAR(3)         DEFAULT 'USD',
    tax_id          VARCHAR(50),
    rating          TINYINT         DEFAULT 3,   -- 1-5
    is_active       TINYINT(1)      DEFAULT 1,
    PRIMARY KEY (vendor_id)
);

CREATE TABLE purchase_order (
    po_id           INT UNSIGNED    NOT NULL AUTO_INCREMENT,
    po_number       VARCHAR(20)     NOT NULL UNIQUE,
    vendor_id       INT UNSIGNED    NOT NULL,
    company_id      INT UNSIGNED    NOT NULL,
    warehouse_id    INT UNSIGNED    NOT NULL,
    ordered_by      INT UNSIGNED,  -- employee
    status          ENUM('draft','submitted','approved','sent','partial','received','cancelled') DEFAULT 'draft',
    order_date      DATE            NOT NULL,
    expected_date   DATE,
    received_date   DATE,
    currency_code   CHAR(3)         DEFAULT 'USD',
    subtotal        DECIMAL(15,2)   DEFAULT 0.00,
    tax_amount      DECIMAL(12,2)   DEFAULT 0.00,
    total_amount    DECIMAL(15,2)   DEFAULT 0.00,
    notes           TEXT,
    PRIMARY KEY (po_id),
    INDEX idx_vendor (vendor_id),
    INDEX idx_status (status),
    FOREIGN KEY (vendor_id)    REFERENCES vendor(vendor_id),
    FOREIGN KEY (company_id)   REFERENCES company(company_id),
    FOREIGN KEY (warehouse_id) REFERENCES warehouse(warehouse_id)
);

CREATE TABLE po_line_item (
    line_id         INT UNSIGNED    NOT NULL AUTO_INCREMENT,
    po_id           INT UNSIGNED    NOT NULL,
    product_id      INT UNSIGNED    NOT NULL,
    qty_ordered     DECIMAL(15,4)   NOT NULL,
    qty_received    DECIMAL(15,4)   DEFAULT 0,
    unit_price      DECIMAL(15,4)   NOT NULL,
    tax_rate        DECIMAL(5,4)    DEFAULT 0.0000,
    line_total      DECIMAL(15,2)   NOT NULL,
    PRIMARY KEY (line_id),
    FOREIGN KEY (po_id)       REFERENCES purchase_order(po_id),
    FOREIGN KEY (product_id)  REFERENCES product(product_id)
);

-- -----------------------------------------------
-- Sales
-- -----------------------------------------------

CREATE TABLE customer (
    customer_id     INT UNSIGNED    NOT NULL AUTO_INCREMENT,
    customer_code   VARCHAR(20)     NOT NULL UNIQUE,
    company_name    VARCHAR(150),
    contact_name    VARCHAR(100),
    email           VARCHAR(120),
    phone           VARCHAR(20),
    billing_address VARCHAR(300),
    shipping_address VARCHAR(300),
    country         VARCHAR(80),
    credit_limit    DECIMAL(12,2)   DEFAULT 0.00,
    payment_terms   INT             DEFAULT 30,
    tax_id          VARCHAR(50),
    is_active       TINYINT(1)      DEFAULT 1,
    PRIMARY KEY (customer_id)
);

CREATE TABLE sales_order (
    so_id           INT UNSIGNED    NOT NULL AUTO_INCREMENT,
    so_number       VARCHAR(20)     NOT NULL UNIQUE,
    customer_id     INT UNSIGNED    NOT NULL,
    company_id      INT UNSIGNED    NOT NULL,
    warehouse_id    INT UNSIGNED    NOT NULL,
    sales_rep_id    INT UNSIGNED,
    status          ENUM('draft','confirmed','picking','packed','shipped','delivered','cancelled','returned') DEFAULT 'draft',
    order_date      DATE            NOT NULL,
    promised_date   DATE,
    shipped_date    DATE,
    delivered_date  DATE,
    shipping_address VARCHAR(300),
    currency_code   CHAR(3)         DEFAULT 'USD',
    subtotal        DECIMAL(15,2)   DEFAULT 0.00,
    discount_amount DECIMAL(12,2)   DEFAULT 0.00,
    tax_amount      DECIMAL(12,2)   DEFAULT 0.00,
    shipping_cost   DECIMAL(10,2)   DEFAULT 0.00,
    total_amount    DECIMAL(15,2)   DEFAULT 0.00,
    notes           TEXT,
    PRIMARY KEY (so_id),
    INDEX idx_customer (customer_id),
    INDEX idx_status (status),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id),
    FOREIGN KEY (company_id)  REFERENCES company(company_id),
    FOREIGN KEY (warehouse_id) REFERENCES warehouse(warehouse_id)
);

CREATE TABLE so_line_item (
    line_id         INT UNSIGNED    NOT NULL AUTO_INCREMENT,
    so_id           INT UNSIGNED    NOT NULL,
    product_id      INT UNSIGNED    NOT NULL,
    qty_ordered     DECIMAL(15,4)   NOT NULL,
    qty_shipped     DECIMAL(15,4)   DEFAULT 0,
    unit_price      DECIMAL(15,4)   NOT NULL,
    discount_pct    DECIMAL(5,4)    DEFAULT 0.0000,
    tax_rate        DECIMAL(5,4)    DEFAULT 0.0800,
    line_total      DECIMAL(15,2)   NOT NULL,
    PRIMARY KEY (line_id),
    FOREIGN KEY (so_id)       REFERENCES sales_order(so_id),
    FOREIGN KEY (product_id)  REFERENCES product(product_id)
);

-- -----------------------------------------------
-- Finance / GL
-- -----------------------------------------------

CREATE TABLE gl_account (
    account_id      INT UNSIGNED    NOT NULL AUTO_INCREMENT,
    account_code    VARCHAR(20)     NOT NULL UNIQUE,
    account_name    VARCHAR(150)    NOT NULL,
    account_type    ENUM('asset','liability','equity','revenue','expense') NOT NULL,
    parent_id       INT UNSIGNED,
    is_active       TINYINT(1)      DEFAULT 1,
    PRIMARY KEY (account_id),
    FOREIGN KEY (parent_id) REFERENCES gl_account(account_id)
);

CREATE TABLE journal_entry (
    entry_id        BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    entry_number    VARCHAR(20)     NOT NULL UNIQUE,
    company_id      INT UNSIGNED    NOT NULL,
    entry_date      DATE            NOT NULL,
    description     VARCHAR(500),
    reference_type  VARCHAR(30),
    reference_id    INT UNSIGNED,
    status          ENUM('draft','posted','reversed') DEFAULT 'draft',
    created_by      INT UNSIGNED,
    posted_at       DATETIME,
    PRIMARY KEY (entry_id),
    INDEX idx_date (entry_date),
    FOREIGN KEY (company_id) REFERENCES company(company_id)
);

CREATE TABLE journal_line (
    line_id         BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    entry_id        BIGINT UNSIGNED NOT NULL,
    account_id      INT UNSIGNED    NOT NULL,
    description     VARCHAR(300),
    debit_amount    DECIMAL(15,2)   DEFAULT 0.00,
    credit_amount   DECIMAL(15,2)   DEFAULT 0.00,
    PRIMARY KEY (line_id),
    FOREIGN KEY (entry_id)  REFERENCES journal_entry(entry_id),
    FOREIGN KEY (account_id) REFERENCES gl_account(account_id)
);

-- -----------------------------------------------
-- Views
-- -----------------------------------------------

CREATE VIEW v_inventory_status AS
SELECT
    p.sku,
    p.product_name,
    pc.category_name,
    w.warehouse_name,
    i.qty_on_hand,
    i.qty_reserved,
    i.qty_available,
    i.reorder_point,
    CASE WHEN i.qty_available <= i.reorder_point THEN 'REORDER' ELSE 'OK' END AS stock_status,
    p.standard_cost,
    i.qty_on_hand * p.standard_cost AS inventory_value
FROM inventory i
JOIN product p          ON i.product_id = p.product_id
JOIN warehouse w        ON i.warehouse_id = w.warehouse_id
LEFT JOIN product_category pc ON p.category_id = pc.category_id;

CREATE VIEW v_open_purchase_orders AS
SELECT
    po.po_number,
    v.vendor_name,
    po.order_date,
    po.expected_date,
    po.total_amount,
    po.status,
    DATEDIFF(CURDATE(), po.expected_date) AS days_overdue
FROM purchase_order po
JOIN vendor v ON po.vendor_id = v.vendor_id
WHERE po.status NOT IN ('received','cancelled')
ORDER BY po.expected_date;

CREATE VIEW v_sales_pipeline AS
SELECT
    so.so_number,
    c.company_name AS customer,
    so.order_date,
    so.promised_date,
    so.total_amount,
    so.status,
    CONCAT(e.first_name, ' ', e.last_name) AS sales_rep
FROM sales_order so
JOIN customer c        ON so.customer_id = c.customer_id
LEFT JOIN employee e   ON so.sales_rep_id = e.emp_id
WHERE so.status NOT IN ('delivered','cancelled','returned');

-- E-Commerce Store Database
-- Schema for products, customers, orders, reviews

CREATE DATABASE IF NOT EXISTS ecommerce_db;
USE ecommerce_db;

CREATE TABLE categories (
    category_id   INT AUTO_INCREMENT PRIMARY KEY,
    name          VARCHAR(100) NOT NULL UNIQUE,
    slug          VARCHAR(100) NOT NULL UNIQUE,
    parent_id     INT NULL,  -- supports sub-categories
    description   TEXT,
    is_active     TINYINT(1) DEFAULT 1,
    FOREIGN KEY (parent_id) REFERENCES categories(category_id)
);

CREATE TABLE products (
    product_id    INT AUTO_INCREMENT PRIMARY KEY,
    sku           VARCHAR(50) UNIQUE NOT NULL,
    name          VARCHAR(255) NOT NULL,
    category_id   INT,
    description   TEXT,
    price         DECIMAL(10,2) NOT NULL,
    cost_price    DECIMAL(10,2),          -- what we paid for it
    stock_qty     INT DEFAULT 0,
    weight_kg     DECIMAL(6,3),
    is_active     TINYINT(1) DEFAULT 1,
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    FOREIGN KEY (category_id) REFERENCES categories(category_id),
    INDEX idx_products_category (category_id),
    INDEX idx_products_sku (sku),
    FULLTEXT INDEX ft_products_search (name, description)
);

-- customers table - keeping email + phone separate from address
CREATE TABLE customers (
    customer_id   INT AUTO_INCREMENT PRIMARY KEY,
    email         VARCHAR(150) UNIQUE NOT NULL,
    first_name    VARCHAR(60) NOT NULL,
    last_name     VARCHAR(60) NOT NULL,
    phone         VARCHAR(20),
    date_of_birth DATE,
    gender        ENUM('M','F','other','prefer_not_to_say'),
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login    TIMESTAMP NULL,
    is_active     TINYINT(1) DEFAULT 1,
    INDEX idx_customers_email (email)
);

CREATE TABLE addresses (
    address_id    INT AUTO_INCREMENT PRIMARY KEY,
    customer_id   INT NOT NULL,
    label         VARCHAR(30) DEFAULT 'home',   -- home, work, etc
    address_line1 VARCHAR(200) NOT NULL,
    address_line2 VARCHAR(200),
    city          VARCHAR(100) NOT NULL,
    state         VARCHAR(100),
    postal_code   VARCHAR(20),
    country       VARCHAR(80) DEFAULT 'US',
    is_default    TINYINT(1) DEFAULT 0,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE orders (
    order_id      INT AUTO_INCREMENT PRIMARY KEY,
    customer_id   INT NOT NULL,
    order_date    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status        ENUM('pending','processing','shipped','delivered','cancelled','refunded') DEFAULT 'pending',
    shipping_address_id INT,
    subtotal      DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    discount_amt  DECIMAL(10,2) DEFAULT 0.00,
    tax_amt       DECIMAL(10,2) DEFAULT 0.00,
    shipping_cost DECIMAL(8,2) DEFAULT 0.00,
    total_amount  DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(40),   -- 'credit_card', 'paypal', etc
    notes         TEXT,
    shipped_at    TIMESTAMP NULL,
    delivered_at  TIMESTAMP NULL,

    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (shipping_address_id) REFERENCES addresses(address_id),
    INDEX idx_orders_customer  (customer_id),
    INDEX idx_orders_status    (status),
    INDEX idx_orders_date      (order_date)
);

CREATE TABLE order_items (
    item_id       INT AUTO_INCREMENT PRIMARY KEY,
    order_id      INT NOT NULL,
    product_id    INT NOT NULL,
    quantity      INT NOT NULL DEFAULT 1,
    unit_price    DECIMAL(10,2) NOT NULL,  -- price at time of purchase (important!)
    discount_pct  DECIMAL(5,2) DEFAULT 0.00,
    line_total    DECIMAL(10,2) GENERATED ALWAYS AS (quantity * unit_price * (1 - discount_pct/100)) STORED,

    FOREIGN KEY (order_id)   REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    INDEX idx_order_items_order   (order_id),
    INDEX idx_order_items_product (product_id)
);

CREATE TABLE reviews (
    review_id     INT AUTO_INCREMENT PRIMARY KEY,
    product_id    INT NOT NULL,
    customer_id   INT NOT NULL,
    rating        TINYINT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    title         VARCHAR(200),
    body          TEXT,
    is_verified_purchase TINYINT(1) DEFAULT 0,
    helpful_count INT DEFAULT 0,
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    UNIQUE KEY uq_review_customer_product (product_id, customer_id),  -- one review per customer per product
    FOREIGN KEY (product_id)  REFERENCES products(product_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- --------------------------------------------------------
-- Views
-- --------------------------------------------------------

-- Sales summary by product
CREATE OR REPLACE VIEW v_product_sales AS
SELECT
    p.product_id,
    p.sku,
    p.name AS product_name,
    c.name AS category,
    p.price AS current_price,
    COALESCE(SUM(oi.quantity), 0) AS total_units_sold,
    COALESCE(SUM(oi.line_total), 0) AS total_revenue,
    COALESCE(AVG(r.rating), 0) AS avg_rating,
    COUNT(DISTINCT r.review_id) AS review_count
FROM products p
LEFT JOIN categories c ON c.category_id = p.category_id
LEFT JOIN order_items oi ON oi.product_id = p.product_id
LEFT JOIN orders o ON o.order_id = oi.order_id AND o.status NOT IN ('cancelled', 'refunded')
LEFT JOIN reviews r ON r.product_id = p.product_id
GROUP BY p.product_id, p.sku, product_name, category, p.price;


-- Customer lifetime value view
CREATE OR REPLACE VIEW v_customer_ltv AS
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    c.email,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COALESCE(SUM(o.total_amount), 0) AS lifetime_value,
    COALESCE(AVG(o.total_amount), 0) AS avg_order_value,
    MAX(o.order_date) AS last_order_date,
    DATEDIFF(CURDATE(), MAX(o.order_date)) AS days_since_last_order
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
    AND o.status NOT IN ('cancelled', 'refunded')
GROUP BY c.customer_id, customer_name, c.email;


-- --------------------------------------------------------
-- Stored Procedure: place a new order
-- --------------------------------------------------------
DELIMITER $$

CREATE PROCEDURE sp_place_order(
    IN  p_customer_id INT,
    IN  p_address_id  INT,
    IN  p_payment     VARCHAR(40),
    OUT p_order_id    INT
)
BEGIN
    -- just creates the order shell; items added separately
    INSERT INTO orders (customer_id, shipping_address_id, payment_method, status, total_amount)
    VALUES (p_customer_id, p_address_id, p_payment, 'pending', 0.00);

    SET p_order_id = LAST_INSERT_ID();
END$$

DELIMITER ;

USE ecommerce_db;

-- ============================================================
-- E-Commerce Queries - sales reports, customer analysis, etc.
-- ============================================================


-- 1. Monthly sales report - revenue, orders, avg order value
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    COUNT(*) AS num_orders,
    COUNT(DISTINCT customer_id) AS unique_customers,
    ROUND(SUM(total_amount), 2) AS gross_revenue,
    ROUND(SUM(discount_amt), 2) AS total_discounts,
    ROUND(AVG(total_amount), 2) AS avg_order_value
FROM orders
WHERE status NOT IN ('cancelled', 'refunded')
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY month DESC;


-- 2. Top selling products by revenue
SELECT
    p.sku,
    p.name,
    c.name AS category,
    SUM(oi.quantity) AS units_sold,
    ROUND(SUM(oi.line_total), 2) AS total_revenue,
    ROUND(AVG(oi.unit_price), 2) AS avg_selling_price
FROM order_items oi
JOIN products p ON p.product_id = oi.product_id
JOIN orders o   ON o.order_id   = oi.order_id
LEFT JOIN categories c ON c.category_id = p.category_id
WHERE o.status NOT IN ('cancelled', 'refunded')
GROUP BY p.product_id, p.sku, p.name, c.name
ORDER BY total_revenue DESC
LIMIT 15;


-- 3. Customer lifetime value (top customers)
SELECT * FROM v_customer_ltv
ORDER BY lifetime_value DESC
LIMIT 10;


-- 4. Customer segmentation: RFM-ish breakdown
--    Recency (days since last order), Frequency (# orders), Monetary (total spend)
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer,
    c.email,
    COUNT(o.order_id) AS frequency,
    ROUND(SUM(o.total_amount), 2) AS monetary,
    DATEDIFF(CURDATE(), MAX(o.order_date)) AS recency_days,
    CASE
        WHEN DATEDIFF(CURDATE(), MAX(o.order_date)) <= 30  THEN 'Active'
        WHEN DATEDIFF(CURDATE(), MAX(o.order_date)) <= 90  THEN 'At Risk'
        WHEN DATEDIFF(CURDATE(), MAX(o.order_date)) <= 180 THEN 'Dormant'
        ELSE 'Lost'
    END AS segment
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
    AND o.status NOT IN ('cancelled')
GROUP BY c.customer_id, customer, c.email
ORDER BY monetary DESC;


-- 5. Product rating summary - average rating and review count
SELECT
    p.name AS product,
    p.price,
    ROUND(AVG(r.rating), 2) AS avg_rating,
    COUNT(r.review_id) AS review_count,
    SUM(CASE WHEN r.rating >= 4 THEN 1 ELSE 0 END) AS positive_reviews,
    SUM(CASE WHEN r.rating <= 2 THEN 1 ELSE 0 END) AS negative_reviews
FROM products p
LEFT JOIN reviews r ON r.product_id = p.product_id
GROUP BY p.product_id, p.name, p.price
HAVING review_count > 0
ORDER BY avg_rating DESC, review_count DESC;


-- 6. Low stock alert - products with fewer than 20 units in stock
SELECT
    sku,
    name,
    stock_qty,
    price
FROM products
WHERE is_active = 1 AND stock_qty < 20
ORDER BY stock_qty ASC;


-- 7. Sales by category
SELECT
    c.name AS category,
    COUNT(DISTINCT oi.order_id) AS orders_with_category,
    SUM(oi.quantity) AS total_units,
    ROUND(SUM(oi.line_total), 2) AS revenue
FROM order_items oi
JOIN products p ON p.product_id = oi.product_id
JOIN categories c ON c.category_id = p.category_id
JOIN orders o ON o.order_id = oi.order_id
WHERE o.status NOT IN ('cancelled', 'refunded')
GROUP BY c.category_id, c.name
ORDER BY revenue DESC;


-- 8. Orders with their items (good for order detail pages)
SELECT
    o.order_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer,
    o.order_date,
    o.status,
    p.name AS product,
    oi.quantity,
    oi.unit_price,
    oi.discount_pct,
    oi.line_total,
    o.total_amount AS order_total
FROM orders o
JOIN customers c    ON c.customer_id = o.customer_id
JOIN order_items oi ON oi.order_id   = o.order_id
JOIN products p     ON p.product_id  = oi.product_id
ORDER BY o.order_date DESC, o.order_id, p.name;


-- 9. Repeat customers vs. one-time buyers
SELECT
    CASE WHEN order_count = 1 THEN 'One-Time Buyer'
         WHEN order_count BETWEEN 2 AND 3 THEN 'Repeat Buyer (2-3x)'
         ELSE 'Loyal Customer (4+)'
    END AS segment,
    COUNT(*) AS num_customers,
    ROUND(AVG(total_spend), 2) AS avg_lifetime_value
FROM (
    SELECT
        customer_id,
        COUNT(order_id) AS order_count,
        SUM(total_amount) AS total_spend
    FROM orders
    WHERE status NOT IN ('cancelled', 'refunded')
    GROUP BY customer_id
) AS customer_summary
GROUP BY segment;


-- 10. Revenue vs. Cost margin analysis by product
SELECT
    p.name,
    p.price AS selling_price,
    p.cost_price,
    ROUND(p.price - p.cost_price, 2) AS unit_margin,
    ROUND(((p.price - p.cost_price) / p.price) * 100, 1) AS margin_pct,
    COALESCE(SUM(oi.quantity), 0) AS units_sold,
    ROUND(COALESCE(SUM(oi.quantity), 0) * (p.price - p.cost_price), 2) AS total_profit
FROM products p
LEFT JOIN order_items oi ON oi.product_id = p.product_id
LEFT JOIN orders o ON o.order_id = oi.order_id AND o.status NOT IN ('cancelled','refunded')
WHERE p.cost_price IS NOT NULL
GROUP BY p.product_id, p.name, p.price, p.cost_price
ORDER BY total_profit DESC;


-- 11. Cancelled orders analysis
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    COUNT(*) AS cancelled_orders,
    ROUND(SUM(subtotal), 2) AS lost_revenue
FROM orders
WHERE status = 'cancelled'
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY month;


-- 12. Customers who reviewed a product they didn't buy (unverified reviews)
SELECT
    r.review_id,
    p.name AS product,
    CONCAT(c.first_name, ' ', c.last_name) AS reviewer,
    r.rating,
    r.created_at
FROM reviews r
JOIN customers c ON c.customer_id = r.customer_id
JOIN products p  ON p.product_id  = r.product_id
WHERE r.is_verified_purchase = 0;

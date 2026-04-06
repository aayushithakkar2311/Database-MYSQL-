-- ERP System - Queries & Reports
USE erp_system;

-- 1. Inventory below reorder point
SELECT * FROM v_inventory_status WHERE stock_status = 'REORDER';

-- 2. Total inventory value by warehouse
SELECT
    w.warehouse_name,
    COUNT(DISTINCT i.product_id)              AS unique_products,
    FORMAT(SUM(i.qty_on_hand * p.standard_cost), 2) AS total_inventory_value
FROM inventory i
JOIN product p   ON i.product_id = p.product_id
JOIN warehouse w ON i.warehouse_id = w.warehouse_id
GROUP BY w.warehouse_id, w.warehouse_name;

-- 3. Open POs overdue
SELECT
    po.po_number,
    v.vendor_name,
    po.order_date,
    po.expected_date,
    DATEDIFF(CURDATE(), po.expected_date) AS days_overdue,
    FORMAT(po.total_amount, 2) AS po_value,
    po.status
FROM purchase_order po
JOIN vendor v ON po.vendor_id = v.vendor_id
WHERE po.status NOT IN ('received','cancelled')
  AND po.expected_date < CURDATE()
ORDER BY days_overdue DESC;

-- 4. Sales by customer YTD
SELECT
    c.company_name AS customer,
    c.country,
    COUNT(so.so_id)                    AS orders,
    FORMAT(SUM(so.total_amount), 2)    AS total_revenue,
    FORMAT(AVG(so.total_amount), 2)    AS avg_order_value
FROM sales_order so
JOIN customer c ON so.customer_id = c.customer_id
WHERE so.status NOT IN ('draft','cancelled')
  AND YEAR(so.order_date) = YEAR(CURDATE())
GROUP BY c.customer_id, c.company_name, c.country
ORDER BY SUM(so.total_amount) DESC;

-- 5. Sales rep performance this quarter
SELECT
    CONCAT(e.first_name, ' ', e.last_name) AS sales_rep,
    COUNT(so.so_id)                AS orders,
    FORMAT(SUM(so.total_amount), 2) AS revenue,
    FORMAT(SUM(so.discount_amount), 2) AS discounts_given,
    COUNT(CASE WHEN so.status = 'delivered' THEN 1 END) AS closed_deals
FROM sales_order so
JOIN employee e ON so.sales_rep_id = e.emp_id
WHERE so.order_date >= DATE_SUB(CURDATE(), INTERVAL 90 DAY)
GROUP BY e.emp_id
ORDER BY SUM(so.total_amount) DESC;

-- 6. Top selling products
SELECT
    p.sku,
    p.product_name,
    SUM(sol.qty_ordered)              AS qty_sold,
    FORMAT(SUM(sol.line_total), 2)    AS revenue,
    FORMAT(SUM(sol.qty_ordered) * p.standard_cost, 2) AS cogs,
    FORMAT(SUM(sol.line_total) - SUM(sol.qty_ordered * p.standard_cost), 2) AS gross_profit
FROM so_line_item sol
JOIN product p     ON sol.product_id = p.product_id
JOIN sales_order so ON sol.so_id = so.so_id
WHERE so.status NOT IN ('draft','cancelled')
GROUP BY p.product_id, p.sku, p.product_name, p.standard_cost
ORDER BY SUM(sol.line_total) DESC;

-- 7. Vendor spend analysis
SELECT
    v.vendor_name,
    v.country,
    v.rating,
    COUNT(po.po_id)                    AS total_pos,
    FORMAT(SUM(po.total_amount), 2)    AS total_spend,
    SUM(CASE WHEN po.status = 'received' AND po.received_date <= po.expected_date THEN 1 ELSE 0 END) AS on_time_deliveries,
    SUM(CASE WHEN po.status = 'received' THEN 1 ELSE 0 END) AS completed_pos
FROM vendor v
LEFT JOIN purchase_order po ON v.vendor_id = po.vendor_id
GROUP BY v.vendor_id, v.vendor_name, v.country, v.rating
ORDER BY SUM(po.total_amount) DESC;

-- 8. Procurement vs Sales demand gap
SELECT
    p.sku,
    p.product_name,
    COALESCE(SUM(CASE WHEN sol.so_id IS NOT NULL THEN sol.qty_ordered END), 0) AS qty_demand,
    COALESCE(SUM(CASE WHEN pol.po_id IS NOT NULL AND po.status NOT IN ('cancelled') THEN pol.qty_ordered - pol.qty_received END), 0) AS qty_on_order,
    i_agg.total_available
FROM product p
LEFT JOIN so_line_item sol ON p.product_id = sol.product_id
LEFT JOIN sales_order so   ON sol.so_id = so.so_id AND so.status IN ('confirmed','picking','packed')
LEFT JOIN po_line_item pol ON p.product_id = pol.product_id
LEFT JOIN purchase_order po ON pol.po_id = po.po_id
LEFT JOIN (
    SELECT product_id, SUM(qty_available) AS total_available
    FROM inventory GROUP BY product_id
) i_agg ON p.product_id = i_agg.product_id
WHERE p.is_sellable = 1
GROUP BY p.product_id, p.sku, p.product_name, i_agg.total_available;

-- 9. Department headcount & payroll
SELECT
    d.dept_name,
    COUNT(e.emp_id)              AS headcount,
    FORMAT(SUM(e.base_salary), 2) AS annual_payroll,
    FORMAT(AVG(e.base_salary), 2) AS avg_salary,
    FORMAT(MIN(e.base_salary), 2) AS min_salary,
    FORMAT(MAX(e.base_salary), 2) AS max_salary
FROM department d
LEFT JOIN employee e ON d.dept_id = e.dept_id AND e.is_active = 1
GROUP BY d.dept_id, d.dept_name
ORDER BY SUM(e.base_salary) DESC;

-- 10. GL trial balance
SELECT
    ga.account_code,
    ga.account_name,
    ga.account_type,
    FORMAT(SUM(jl.debit_amount), 2)  AS total_debits,
    FORMAT(SUM(jl.credit_amount), 2) AS total_credits,
    FORMAT(SUM(jl.debit_amount) - SUM(jl.credit_amount), 2) AS net_balance
FROM gl_account ga
LEFT JOIN journal_line jl ON ga.account_id = jl.account_id
LEFT JOIN journal_entry je ON jl.entry_id = je.entry_id AND je.status = 'posted'
GROUP BY ga.account_id, ga.account_code, ga.account_name, ga.account_type
ORDER BY ga.account_code;

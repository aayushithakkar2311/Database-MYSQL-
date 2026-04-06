-- ============================================================
-- Banking System - Useful Queries & Reports
-- ============================================================

USE banking_system;

-- 1. Account summary for a specific customer
SELECT
    a.account_number,
    at.type_name,
    a.currency_code,
    FORMAT(a.balance, 2)           AS balance,
    FORMAT(a.available_balance, 2) AS available,
    a.status,
    a.last_transaction_at
FROM account a
JOIN account_type at ON a.type_id = at.type_id
WHERE a.customer_id = 1;

-- 2. Monthly transaction volume per account
SELECT
    a.account_number,
    CONCAT(c.first_name, ' ', c.last_name) AS customer,
    DATE_FORMAT(t.initiated_at, '%Y-%m') AS month,
    COUNT(*)                              AS txn_count,
    SUM(CASE WHEN t.direction = 'credit' THEN t.amount ELSE 0 END) AS total_credits,
    SUM(CASE WHEN t.direction = 'debit'  THEN t.amount ELSE 0 END) AS total_debits
FROM transaction t
JOIN account a  ON t.account_id = a.account_id
JOIN customer c ON a.customer_id = c.customer_id
WHERE t.status = 'completed'
GROUP BY a.account_number, c.first_name, c.last_name, DATE_FORMAT(t.initiated_at, '%Y-%m')
ORDER BY month DESC, total_credits DESC;

-- 3. Overdue loans report
SELECT * FROM v_overdue_loans;

-- 4. High-value transactions (> $10,000) in last 30 days  -- AML monitoring
SELECT
    t.reference_number,
    a.account_number,
    CONCAT(c.first_name, ' ', c.last_name) AS customer,
    c.risk_rating,
    t.amount,
    t.direction,
    t.channel,
    t.initiated_at
FROM transaction t
JOIN account a  ON t.account_id = a.account_id
JOIN customer c ON a.customer_id = c.customer_id
WHERE t.amount >= 10000
  AND t.initiated_at >= DATE_SUB(NOW(), INTERVAL 30 DAY)
  AND t.status = 'completed'
ORDER BY t.amount DESC;

-- 5. Branch-wise deposit vs withdrawal summary
SELECT
    b.branch_name,
    COUNT(DISTINCT a.account_id)  AS total_accounts,
    SUM(CASE WHEN t.direction = 'credit' AND t.transaction_type = 'DEPOSIT' THEN t.amount ELSE 0 END) AS total_deposits,
    SUM(CASE WHEN t.direction = 'debit'  AND t.transaction_type = 'WITHDRAWAL' THEN t.amount ELSE 0 END) AS total_withdrawals
FROM branch b
JOIN account a     ON b.branch_id = a.branch_id
LEFT JOIN transaction t ON a.account_id = t.account_id AND t.status = 'completed'
GROUP BY b.branch_id, b.branch_name
ORDER BY total_deposits DESC;

-- 6. Loan portfolio by product type
SELECT
    lp.loan_type,
    lp.product_name,
    COUNT(l.loan_id)               AS active_loans,
    FORMAT(SUM(l.principal_amount), 2) AS total_sanctioned,
    FORMAT(SUM(l.outstanding_balance), 2) AS total_outstanding,
    AVG(l.interest_rate) * 100     AS avg_interest_rate_pct,
    SUM(CASE WHEN l.days_past_due > 0 THEN 1 ELSE 0 END) AS npa_count
FROM loan l
JOIN loan_product lp ON l.product_id = lp.product_id
WHERE l.status = 'active'
GROUP BY lp.loan_type, lp.product_name;

-- 7. Dormant accounts (no transaction in 6+ months)
SELECT
    a.account_number,
    CONCAT(c.first_name, ' ', c.last_name) AS customer,
    c.email,
    c.phone,
    FORMAT(a.balance, 2) AS balance,
    a.last_transaction_at,
    DATEDIFF(NOW(), a.last_transaction_at) AS days_inactive
FROM account a
JOIN customer c ON a.customer_id = c.customer_id
WHERE a.last_transaction_at < DATE_SUB(NOW(), INTERVAL 180 DAY)
   OR a.last_transaction_at IS NULL
ORDER BY days_inactive DESC;

-- 8. Customer 360 view
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS full_name,
    c.email,
    c.kyc_status,
    c.risk_rating,
    COUNT(DISTINCT a.account_id)            AS accounts,
    FORMAT(SUM(a.balance), 2)              AS total_deposits,
    COUNT(DISTINCT l.loan_id)              AS active_loans,
    FORMAT(SUM(l.outstanding_balance), 2)  AS total_loan_exposure,
    COUNT(DISTINCT cd.card_id)             AS cards
FROM customer c
LEFT JOIN account a ON c.customer_id = a.customer_id AND a.status = 'active'
LEFT JOIN loan l    ON c.customer_id = l.customer_id AND l.status = 'active'
LEFT JOIN card cd   ON c.customer_id = cd.customer_id AND cd.status = 'active'
GROUP BY c.customer_id;

-- 9. EMI collection efficiency this month
SELECT
    lr.due_date,
    COUNT(*)                    AS total_due,
    SUM(CASE WHEN lr.status = 'paid' THEN 1 ELSE 0 END) AS paid,
    SUM(CASE WHEN lr.status = 'overdue' THEN 1 ELSE 0 END) AS overdue,
    FORMAT(SUM(lr.principal_due + lr.interest_due), 2) AS total_amount_due,
    FORMAT(SUM(lr.amount_paid), 2) AS collected
FROM loan_repayment lr
WHERE MONTH(lr.due_date) = MONTH(CURDATE()) AND YEAR(lr.due_date) = YEAR(CURDATE())
GROUP BY lr.due_date
ORDER BY lr.due_date;

-- 10. Fraud alerts pending investigation
SELECT
    fa.alert_id,
    t.reference_number,
    a.account_number,
    CONCAT(c.first_name, ' ', c.last_name) AS customer,
    c.risk_rating,
    t.amount,
    t.channel,
    fa.alert_type,
    fa.risk_score,
    fa.reason,
    fa.created_at
FROM fraud_alert fa
JOIN transaction t ON fa.transaction_id = t.transaction_id
JOIN account a     ON t.account_id = a.account_id
JOIN customer c    ON a.customer_id = c.customer_id
WHERE fa.status = 'open'
ORDER BY fa.risk_score DESC;

-- 11. Interest income projection (next 12 months)
SELECT
    at.type_name,
    COUNT(a.account_id)          AS account_count,
    FORMAT(SUM(a.balance), 2)    AS total_deposits,
    at.interest_rate * 100       AS annual_rate_pct,
    FORMAT(SUM(a.balance) * at.interest_rate / 12, 2) AS monthly_interest_payout
FROM account a
JOIN account_type at ON a.type_id = at.type_id
WHERE a.status = 'active'
GROUP BY at.type_id, at.type_name, at.interest_rate;

-- 12. Top 10 customers by total relationship value
SELECT
    CONCAT(c.first_name, ' ', c.last_name) AS customer,
    c.risk_rating,
    FORMAT(COALESCE(SUM(a.balance), 0), 2) AS deposit_value,
    FORMAT(COALESCE(SUM(l.outstanding_balance), 0), 2) AS loan_exposure,
    FORMAT(COALESCE(SUM(a.balance), 0) + COALESCE(SUM(l.outstanding_balance), 0), 2) AS total_relationship_value
FROM customer c
LEFT JOIN account a ON c.customer_id = a.customer_id AND a.status = 'active'
LEFT JOIN loan l    ON c.customer_id = l.customer_id AND l.status IN ('active', 'disbursed')
GROUP BY c.customer_id
ORDER BY COALESCE(SUM(a.balance), 0) + COALESCE(SUM(l.outstanding_balance), 0) DESC
LIMIT 10;

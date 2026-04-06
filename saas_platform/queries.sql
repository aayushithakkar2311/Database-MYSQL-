-- SaaS Platform - Queries
USE saas_platform;

-- 1. MRR breakdown by plan
SELECT * FROM v_mrr_by_plan;

-- Total MRR
SELECT FORMAT(SUM(mrr), 2) AS total_mrr FROM v_mrr_by_plan;

-- 2. Tenant churn analysis - churned/cancelled last 90 days
SELECT
    t.company_name,
    t.industry,
    t.country_code,
    p.plan_name,
    p.price,
    s.cancelled_at,
    DATEDIFF(s.cancelled_at, t.created_at) AS days_as_customer
FROM tenant t
JOIN subscription s ON t.tenant_id = s.tenant_id
JOIN plan p         ON s.plan_id   = p.plan_id
WHERE s.status = 'cancelled'
  AND s.cancelled_at >= DATE_SUB(NOW(), INTERVAL 90 DAY)
ORDER BY s.cancelled_at DESC;

-- 3. Trials expiring in next 7 days
SELECT
    t.tenant_slug,
    t.company_name,
    t.industry,
    u.email          AS owner_email,
    s.trial_end,
    DATEDIFF(s.trial_end, NOW()) AS days_remaining,
    p.plan_name      AS trial_plan
FROM subscription s
JOIN tenant t ON s.tenant_id = t.tenant_id
JOIN plan p   ON s.plan_id   = p.plan_id
JOIN user u   ON t.tenant_id = u.tenant_id AND u.role = 'owner'
WHERE s.status = 'trialing'
  AND s.trial_end BETWEEN NOW() AND DATE_ADD(NOW(), INTERVAL 7 DAY)
ORDER BY s.trial_end;

-- 4. Revenue at risk (past due invoices)
SELECT
    t.company_name,
    u.email AS owner,
    i.invoice_number,
    FORMAT(i.total_amount, 2) AS amount_due,
    i.due_date,
    DATEDIFF(NOW(), i.due_date) AS days_overdue,
    p.plan_name
FROM invoice i
JOIN tenant t       ON i.tenant_id = t.tenant_id
JOIN subscription s ON i.sub_id    = s.sub_id
JOIN plan p         ON s.plan_id   = p.plan_id
JOIN user u         ON t.tenant_id = u.tenant_id AND u.role = 'owner'
WHERE i.status = 'open'
  AND i.due_date < CURDATE()
ORDER BY days_overdue DESC;

-- 5. Usage vs plan limits (API rate)
SELECT
    t.tenant_slug,
    t.company_name,
    p.plan_name,
    p.api_rate_limit,
    ur.quantity AS api_calls_yesterday,
    ROUND(ur.quantity / p.api_rate_limit * 100, 1) AS usage_pct,
    CASE WHEN ur.quantity > p.api_rate_limit THEN 'OVER_LIMIT' ELSE 'OK' END AS status
FROM tenant t
JOIN subscription s ON t.tenant_id = s.tenant_id AND s.status IN ('active','trialing')
JOIN plan p         ON s.plan_id   = p.plan_id
LEFT JOIN usage_record ur ON t.tenant_id = ur.tenant_id
    AND ur.metric_name = 'api_calls'
    AND ur.period_date = DATE_SUB(CURDATE(), INTERVAL 1 DAY)
ORDER BY usage_pct DESC;

-- 6. Feature flag check for a tenant (considering overrides)
-- Which features does tenant 1 (Acme) have?
SELECT
    f.feature_key,
    f.feature_name,
    COALESCE(tfo.value, pf.value, 'false') AS effective_value,
    CASE WHEN tfo.override_id IS NOT NULL THEN 'override' ELSE 'plan' END AS source
FROM feature f
LEFT JOIN plan_feature pf ON f.feature_id = pf.feature_id
    AND pf.plan_id = (SELECT plan_id FROM subscription WHERE tenant_id = 1 AND status = 'active' LIMIT 1)
LEFT JOIN tenant_feature_override tfo ON f.feature_id = tfo.feature_id
    AND tfo.tenant_id = 1
    AND (tfo.expires_at IS NULL OR tfo.expires_at > NOW())
ORDER BY f.feature_key;

-- 7. Inactive tenants (potential churn risk)
SELECT
    t.company_name,
    t.status,
    p.plan_name,
    FORMAT(p.price, 2) AS monthly_price,
    v.days_since_login,
    v.user_count
FROM v_tenant_health v
JOIN tenant t       ON v.tenant_slug = t.tenant_slug
JOIN subscription s ON t.tenant_id = s.tenant_id AND s.status = 'active'
JOIN plan p         ON s.plan_id = p.plan_id
WHERE v.days_since_login > 14
ORDER BY v.days_since_login DESC;

-- 8. ARR (Annual Recurring Revenue) summary
SELECT
    FORMAT(SUM(
        CASE p.billing_cycle
            WHEN 'monthly' THEN p.price * 12
            WHEN 'annual'  THEN p.price
            ELSE 0
        END
    ), 2) AS total_arr,
    COUNT(DISTINCT s.tenant_id) AS paying_customers
FROM subscription s
JOIN plan p ON s.plan_id = p.plan_id
WHERE s.status = 'active';

-- 9. New signups per week (last 8 weeks)
SELECT
    YEARWEEK(created_at, 1)       AS week,
    DATE(DATE_SUB(created_at, INTERVAL WEEKDAY(created_at) DAY)) AS week_start,
    COUNT(*)                       AS new_tenants,
    SUM(CASE WHEN status = 'active' THEN 1 ELSE 0 END) AS converted,
    SUM(CASE WHEN status = 'trial'  THEN 1 ELSE 0 END) AS still_trialing
FROM tenant
WHERE created_at >= DATE_SUB(NOW(), INTERVAL 56 DAY)
GROUP BY YEARWEEK(created_at, 1)
ORDER BY week DESC;

-- 10. Top tenants by revenue
SELECT
    t.company_name,
    t.industry,
    p.plan_name,
    FORMAT(SUM(i.total_amount), 2) AS lifetime_revenue,
    COUNT(i.invoice_id)             AS invoices_paid,
    MIN(i.paid_at)                  AS first_payment,
    MAX(i.paid_at)                  AS last_payment
FROM tenant t
JOIN invoice i      ON t.tenant_id = i.tenant_id AND i.status = 'paid'
JOIN subscription s ON i.sub_id    = s.sub_id
JOIN plan p         ON s.plan_id   = p.plan_id
GROUP BY t.tenant_id, t.company_name, t.industry, p.plan_name
ORDER BY SUM(i.total_amount) DESC
LIMIT 10;

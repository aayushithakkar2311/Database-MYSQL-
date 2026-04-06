-- Logistics & SCM - Queries
USE logistics_scm;

-- 1. Active shipments with current status
SELECT
    s.shipment_number,
    s.shipment_type,
    c.carrier_name,
    s.tracking_number,
    orig.location_name  AS origin,
    orig.country_code   AS from_country,
    dest.location_name  AS destination,
    dest.country_code   AS to_country,
    s.status,
    s.priority,
    s.total_weight_kg,
    s.total_pieces,
    FORMAT(s.freight_cost, 2) AS freight_cost,
    s.estimated_delivery,
    CASE
        WHEN s.estimated_delivery < NOW() AND s.status NOT IN ('delivered','cancelled') THEN 'OVERDUE'
        WHEN DATEDIFF(s.estimated_delivery, NOW()) <= 2 THEN 'DUE_SOON'
        ELSE 'ON_TRACK'
    END AS delivery_risk
FROM shipment s
JOIN carrier c  ON s.carrier_id = c.carrier_id
JOIN location orig ON s.origin_location_id = orig.location_id
JOIN location dest ON s.dest_location_id   = dest.location_id
WHERE s.status NOT IN ('delivered','cancelled')
ORDER BY s.estimated_delivery;

-- 2. Carrier on-time performance
SELECT * FROM v_carrier_performance ORDER BY on_time_pct DESC;

-- 3. Latest tracking event per shipment
SELECT
    s.shipment_number,
    s.tracking_number,
    se.event_type,
    se.event_status,
    COALESCE(l.location_name, se.location_desc) AS event_location,
    se.event_time,
    se.source
FROM shipment s
JOIN shipment_event se ON s.shipment_id = se.shipment_id
LEFT JOIN location l   ON se.location_id = l.location_id
WHERE se.event_id = (
    SELECT MAX(se2.event_id)
    FROM shipment_event se2
    WHERE se2.shipment_id = s.shipment_id
)
ORDER BY s.shipment_number;

-- 4. Freight spend by carrier this year
SELECT
    c.carrier_name,
    c.carrier_type,
    COUNT(s.shipment_id)           AS shipments,
    SUM(s.total_weight_kg)         AS total_kg,
    FORMAT(SUM(s.freight_cost), 2) AS total_freight_spend,
    FORMAT(AVG(s.freight_cost), 2) AS avg_per_shipment,
    FORMAT(SUM(s.freight_cost) / NULLIF(SUM(s.total_weight_kg), 0), 4) AS cost_per_kg
FROM shipment s
JOIN carrier c ON s.carrier_id = c.carrier_id
WHERE YEAR(s.created_at) = YEAR(CURDATE())
GROUP BY c.carrier_id, c.carrier_name, c.carrier_type
ORDER BY SUM(s.freight_cost) DESC;

-- 5. Warehouse inventory status
SELECT
    l.location_name,
    p.sku,
    p.product_name,
    wi.zone,
    wi.qty_on_hand,
    wi.qty_allocated,
    wi.qty_on_hand - wi.qty_allocated AS qty_available,
    FORMAT(wi.qty_on_hand * wi.unit_cost, 2) AS stock_value,
    wi.last_counted_at
FROM warehouse_inventory wi
JOIN product p  ON wi.product_id = p.product_id
JOIN location l ON wi.location_id = l.location_id
ORDER BY l.location_name, wi.zone, p.sku;

-- 6. Shipments requiring customs clearance
SELECT
    s.shipment_number,
    s.tracking_number,
    cd.declaration_number,
    cd.declaration_type,
    co.country_name AS customs_country,
    cd.status       AS customs_status,
    FORMAT(cd.total_declared_value, 2) AS declared_value,
    FORMAT(cd.duty_amount, 2)          AS duty,
    FORMAT(cd.tax_amount, 2)           AS tax,
    cd.submitted_at,
    cd.cleared_at,
    CASE WHEN cd.cleared_at IS NULL THEN DATEDIFF(NOW(), cd.submitted_at) ELSE NULL END AS days_pending
FROM customs_declaration cd
JOIN shipment s ON cd.shipment_id = s.shipment_id
JOIN country co ON cd.country_code = co.country_code
ORDER BY cd.status, days_pending DESC;

-- 7. Shipment volume by trade lane (country pair)
SELECT
    orig_c.country_name AS origin_country,
    dest_c.country_name AS dest_country,
    COUNT(s.shipment_id)           AS shipments,
    SUM(s.total_weight_kg)         AS total_weight_kg,
    FORMAT(SUM(s.freight_cost), 2) AS total_cost
FROM shipment s
JOIN location orig_l ON s.origin_location_id = orig_l.location_id
JOIN location dest_l ON s.dest_location_id   = dest_l.location_id
JOIN country orig_c  ON orig_l.country_code  = orig_c.country_code
JOIN country dest_c  ON dest_l.country_code  = dest_c.country_code
GROUP BY orig_l.country_code, dest_l.country_code
ORDER BY COUNT(s.shipment_id) DESC;

-- 8. Cold-chain shipments (pharma / food)  -- special handling check
SELECT
    s.shipment_number,
    c.carrier_name,
    orig.location_name AS origin,
    dest.location_name AS destination,
    s.status,
    GROUP_CONCAT(p.product_name SEPARATOR ', ') AS cold_chain_products,
    s.estimated_delivery
FROM shipment s
JOIN shipment_item si ON s.shipment_id = si.shipment_id
JOIN product p        ON si.product_id = p.product_id
JOIN carrier c        ON s.carrier_id  = c.carrier_id
JOIN location orig    ON s.origin_location_id = orig.location_id
JOIN location dest    ON s.dest_location_id   = dest.location_id
WHERE p.requires_cold_chain = 1
GROUP BY s.shipment_id;

-- 9. Monthly shipment KPIs
SELECT * FROM v_shipment_kpi ORDER BY month DESC;

-- 10. Total duties & taxes by country YTD
SELECT
    co.country_name,
    COUNT(cd.declaration_id)     AS declarations,
    FORMAT(SUM(cd.duty_amount), 2) AS total_duties,
    FORMAT(SUM(cd.tax_amount), 2)  AS total_taxes,
    FORMAT(SUM(cd.duty_amount + cd.tax_amount), 2) AS total_customs_cost
FROM customs_declaration cd
JOIN country co ON cd.country_code = co.country_code
WHERE cd.status = 'cleared'
  AND YEAR(cd.cleared_at) = YEAR(CURDATE())
GROUP BY co.country_code, co.country_name
ORDER BY SUM(cd.duty_amount + cd.tax_amount) DESC;

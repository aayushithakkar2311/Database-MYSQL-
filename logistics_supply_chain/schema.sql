-- ============================================================
-- Logistics & Supply Chain Management
-- Covers: warehouses, inventory, shipments, carriers,
--         routes, tracking, vendors, purchase orders
-- ============================================================

CREATE DATABASE IF NOT EXISTS logistics_scm;
USE logistics_scm;

CREATE TABLE country (
    country_code    CHAR(2)      NOT NULL,
    country_name    VARCHAR(100) NOT NULL,
    region          VARCHAR(50),
    PRIMARY KEY (country_code)
);

-- -----------------------------------------------
-- Locations
-- -----------------------------------------------

CREATE TABLE location (
    location_id     INT UNSIGNED    NOT NULL AUTO_INCREMENT,
    location_code   VARCHAR(20)     NOT NULL UNIQUE,
    location_name   VARCHAR(150)    NOT NULL,
    location_type   ENUM('warehouse','port','airport','distribution_center','store','customer') NOT NULL,
    address         VARCHAR(300),
    city            VARCHAR(80),
    state           VARCHAR(80),
    country_code    CHAR(2)         NOT NULL,
    latitude        DECIMAL(9,6),
    longitude       DECIMAL(9,6),
    contact_name    VARCHAR(100),
    contact_phone   VARCHAR(25),
    is_active       TINYINT(1)      DEFAULT 1,
    PRIMARY KEY (location_id),
    FOREIGN KEY (country_code) REFERENCES country(country_code)
);

-- -----------------------------------------------
-- Carriers & Vehicles
-- -----------------------------------------------

CREATE TABLE carrier (
    carrier_id      INT UNSIGNED    NOT NULL AUTO_INCREMENT,
    carrier_code    VARCHAR(20)     NOT NULL UNIQUE,
    carrier_name    VARCHAR(150)    NOT NULL,
    carrier_type    ENUM('air','ocean','road','rail','courier','multimodal') NOT NULL,
    scac_code       VARCHAR(10),   -- Standard Carrier Alpha Code
    iata_code       VARCHAR(10),   -- for air carriers
    website         VARCHAR(200),
    rating          DECIMAL(3,2)   DEFAULT 3.00,
    is_active       TINYINT(1)     DEFAULT 1,
    PRIMARY KEY (carrier_id)
);

CREATE TABLE vehicle (
    vehicle_id      INT UNSIGNED    NOT NULL AUTO_INCREMENT,
    carrier_id      INT UNSIGNED    NOT NULL,
    vehicle_code    VARCHAR(30)     NOT NULL UNIQUE,
    vehicle_type    ENUM('truck','van','container_ship','aircraft','train','motorcycle') NOT NULL,
    capacity_kg     DECIMAL(10,2),
    capacity_cbm    DECIMAL(8,2),  -- cubic metres
    registration    VARCHAR(30),
    status          ENUM('available','in_transit','maintenance','retired') DEFAULT 'available',
    current_location_id INT UNSIGNED,
    PRIMARY KEY (vehicle_id),
    FOREIGN KEY (carrier_id) REFERENCES carrier(carrier_id),
    FOREIGN KEY (current_location_id) REFERENCES location(location_id)
);

-- -----------------------------------------------
-- Products
-- -----------------------------------------------

CREATE TABLE product_category (
    category_id   INT UNSIGNED  NOT NULL AUTO_INCREMENT,
    category_name VARCHAR(100)  NOT NULL,
    hazmat_class  VARCHAR(20),  -- hazardous materials classification if applicable
    PRIMARY KEY (category_id)
);

CREATE TABLE product (
    product_id      INT UNSIGNED    NOT NULL AUTO_INCREMENT,
    sku             VARCHAR(50)     NOT NULL UNIQUE,
    product_name    VARCHAR(200)    NOT NULL,
    category_id     INT UNSIGNED,
    weight_kg       DECIMAL(8,3)    NOT NULL DEFAULT 0.000,
    length_cm       DECIMAL(7,2),
    width_cm        DECIMAL(7,2),
    height_cm       DECIMAL(7,2),
    is_hazmat       TINYINT(1)      DEFAULT 0,
    requires_cold_chain TINYINT(1)  DEFAULT 0,
    unit_value      DECIMAL(12,2),  -- for customs declaration
    hs_code         VARCHAR(15),    -- harmonized system code
    PRIMARY KEY (product_id),
    INDEX idx_sku (sku),
    FOREIGN KEY (category_id) REFERENCES product_category(category_id)
);

-- -----------------------------------------------
-- Inventory (warehouse-level)
-- -----------------------------------------------

CREATE TABLE warehouse_inventory (
    inv_id          BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    product_id      INT UNSIGNED    NOT NULL,
    location_id     INT UNSIGNED    NOT NULL,
    zone            VARCHAR(20),    -- A1, B3, etc.
    lot_number      VARCHAR(50),
    expiry_date     DATE,
    qty_on_hand     INT             NOT NULL DEFAULT 0,
    qty_allocated   INT             NOT NULL DEFAULT 0,
    unit_cost       DECIMAL(12,4),
    last_counted_at DATE,
    PRIMARY KEY (inv_id),
    INDEX idx_product_loc (product_id, location_id),
    FOREIGN KEY (product_id)  REFERENCES product(product_id),
    FOREIGN KEY (location_id) REFERENCES location(location_id)
);

-- -----------------------------------------------
-- Shipments (the core entity)
-- -----------------------------------------------

CREATE TABLE shipment (
    shipment_id         BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    shipment_number     VARCHAR(30)     NOT NULL UNIQUE,
    shipment_type       ENUM('inbound','outbound','transfer','return') NOT NULL,
    carrier_id          INT UNSIGNED,
    vehicle_id          INT UNSIGNED,
    origin_location_id  INT UNSIGNED    NOT NULL,
    dest_location_id    INT UNSIGNED    NOT NULL,
    status              ENUM('pending','confirmed','picked_up','in_transit','out_for_delivery','delivered','failed','returned','cancelled') DEFAULT 'pending',
    priority            ENUM('standard','express','overnight','economy') DEFAULT 'standard',
    service_type        VARCHAR(50),
    tracking_number     VARCHAR(100)    UNIQUE,
    carrier_ref         VARCHAR(100),   -- carrier's own reference
    total_weight_kg     DECIMAL(10,3),
    total_cbm           DECIMAL(8,3),
    total_pieces        INT,
    incoterm            VARCHAR(10),    -- FOB, CIF, DAP, etc.
    declared_value      DECIMAL(15,2),
    currency_code       CHAR(3)         DEFAULT 'USD',
    freight_cost        DECIMAL(12,2),
    insurance_cost      DECIMAL(10,2)   DEFAULT 0.00,
    customs_duty        DECIMAL(10,2)   DEFAULT 0.00,
    scheduled_pickup    DATETIME,
    actual_pickup       DATETIME,
    estimated_delivery  DATETIME,
    actual_delivery     DATETIME,
    special_instructions TEXT,
    created_at          DATETIME        DEFAULT CURRENT_TIMESTAMP,
    updated_at          DATETIME        DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (shipment_id),
    INDEX idx_tracking (tracking_number),
    INDEX idx_status (status),
    INDEX idx_origin (origin_location_id),
    INDEX idx_dest (dest_location_id),
    FOREIGN KEY (carrier_id)           REFERENCES carrier(carrier_id),
    FOREIGN KEY (vehicle_id)           REFERENCES vehicle(vehicle_id),
    FOREIGN KEY (origin_location_id)   REFERENCES location(location_id),
    FOREIGN KEY (dest_location_id)     REFERENCES location(location_id)
);

CREATE TABLE shipment_item (
    item_id         BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    shipment_id     BIGINT UNSIGNED NOT NULL,
    product_id      INT UNSIGNED    NOT NULL,
    qty             INT             NOT NULL,
    weight_kg       DECIMAL(10,3),
    description     VARCHAR(200),
    hs_code         VARCHAR(15),
    unit_value      DECIMAL(12,2),
    lot_number      VARCHAR(50),
    PRIMARY KEY (item_id),
    FOREIGN KEY (shipment_id) REFERENCES shipment(shipment_id),
    FOREIGN KEY (product_id)  REFERENCES product(product_id)
);

-- -----------------------------------------------
-- Tracking events (append-only)
-- -----------------------------------------------

CREATE TABLE shipment_event (
    event_id        BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    shipment_id     BIGINT UNSIGNED NOT NULL,
    event_type      VARCHAR(50)     NOT NULL,   -- 'pickup','departure','arrival','customs_cleared', etc.
    event_status    VARCHAR(80),
    location_id     INT UNSIGNED,
    location_desc   VARCHAR(200),   -- free-text for intermediate points not in locations table
    event_time      DATETIME        NOT NULL,
    notes           VARCHAR(500),
    source          ENUM('carrier_api','manual','edi','webhook') DEFAULT 'carrier_api',
    PRIMARY KEY (event_id),
    INDEX idx_shipment (shipment_id),
    INDEX idx_event_time (event_time),
    FOREIGN KEY (shipment_id) REFERENCES shipment(shipment_id)
);

-- -----------------------------------------------
-- Routes & Lanes
-- -----------------------------------------------

CREATE TABLE trade_lane (
    lane_id             INT UNSIGNED    NOT NULL AUTO_INCREMENT,
    origin_country      CHAR(2)         NOT NULL,
    dest_country        CHAR(2)         NOT NULL,
    carrier_id          INT UNSIGNED    NOT NULL,
    transit_time_days   INT,
    frequency           VARCHAR(50),    -- 'daily', 'weekly Mon/Wed/Fri', etc.
    is_active           TINYINT(1)      DEFAULT 1,
    PRIMARY KEY (lane_id),
    FOREIGN KEY (carrier_id)      REFERENCES carrier(carrier_id),
    FOREIGN KEY (origin_country)  REFERENCES country(country_code),
    FOREIGN KEY (dest_country)    REFERENCES country(country_code)
);

-- -----------------------------------------------
-- Customs & Compliance
-- -----------------------------------------------

CREATE TABLE customs_declaration (
    declaration_id      INT UNSIGNED    NOT NULL AUTO_INCREMENT,
    shipment_id         BIGINT UNSIGNED NOT NULL UNIQUE,
    declaration_number  VARCHAR(50),
    declaration_type    ENUM('import','export','transit') NOT NULL,
    country_code        CHAR(2)         NOT NULL,
    status              ENUM('pending','submitted','under_review','cleared','held','rejected') DEFAULT 'pending',
    submitted_at        DATETIME,
    cleared_at          DATETIME,
    total_declared_value DECIMAL(15,2),
    duty_amount         DECIMAL(12,2)   DEFAULT 0.00,
    tax_amount          DECIMAL(12,2)   DEFAULT 0.00,
    broker_reference    VARCHAR(50),
    notes               TEXT,
    PRIMARY KEY (declaration_id),
    FOREIGN KEY (shipment_id)   REFERENCES shipment(shipment_id),
    FOREIGN KEY (country_code)  REFERENCES country(country_code)
);

-- -----------------------------------------------
-- KPI / Metrics view
-- -----------------------------------------------

CREATE VIEW v_shipment_kpi AS
SELECT
    DATE_FORMAT(created_at, '%Y-%m')    AS month,
    shipment_type,
    status,
    COUNT(*)                            AS shipment_count,
    SUM(total_weight_kg)                AS total_weight_kg,
    FORMAT(SUM(freight_cost), 2)        AS total_freight_cost,
    AVG(DATEDIFF(actual_delivery, actual_pickup)) AS avg_transit_days
FROM shipment
WHERE actual_delivery IS NOT NULL
GROUP BY DATE_FORMAT(created_at, '%Y-%m'), shipment_type, status;

CREATE VIEW v_carrier_performance AS
SELECT
    c.carrier_name,
    c.carrier_type,
    COUNT(s.shipment_id)       AS total_shipments,
    SUM(CASE WHEN s.actual_delivery <= s.estimated_delivery THEN 1 ELSE 0 END) AS on_time,
    SUM(CASE WHEN s.status = 'failed' THEN 1 ELSE 0 END)  AS failed,
    ROUND(SUM(CASE WHEN s.actual_delivery <= s.estimated_delivery THEN 1 ELSE 0 END) / COUNT(*) * 100, 1) AS on_time_pct,
    FORMAT(AVG(s.freight_cost), 2) AS avg_freight_cost
FROM carrier c
LEFT JOIN shipment s ON c.carrier_id = s.carrier_id AND s.status IN ('delivered','failed')
GROUP BY c.carrier_id, c.carrier_name, c.carrier_type;

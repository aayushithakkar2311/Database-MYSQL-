-- ============================================================
-- Multi-Tenant SaaS Platform
-- Supports: tenants, plans, subscriptions, billing, users,
--           feature flags, usage metering, audit
-- ============================================================

CREATE DATABASE IF NOT EXISTS saas_platform;
USE saas_platform;

-- -----------------------------------------------
-- Plans & Features
-- -----------------------------------------------

CREATE TABLE plan (
    plan_id         INT UNSIGNED    NOT NULL AUTO_INCREMENT,
    plan_code       VARCHAR(30)     NOT NULL UNIQUE,
    plan_name       VARCHAR(80)     NOT NULL,
    billing_cycle   ENUM('monthly','annual','lifetime') DEFAULT 'monthly',
    price           DECIMAL(10,2)   NOT NULL,
    trial_days      INT             DEFAULT 0,
    max_users       INT             DEFAULT 5,
    max_storage_gb  INT             DEFAULT 10,
    api_rate_limit  INT             DEFAULT 1000,  -- requests per hour
    is_active       TINYINT(1)      DEFAULT 1,
    is_public       TINYINT(1)      DEFAULT 1,     -- hidden enterprise plans
    sort_order      INT             DEFAULT 0,
    PRIMARY KEY (plan_id)
);

CREATE TABLE feature (
    feature_id      INT UNSIGNED    NOT NULL AUTO_INCREMENT,
    feature_key     VARCHAR(80)     NOT NULL UNIQUE,  -- e.g. 'advanced_reporting'
    feature_name    VARCHAR(120)    NOT NULL,
    description     VARCHAR(500),
    is_active       TINYINT(1)      DEFAULT 1,
    PRIMARY KEY (feature_id)
);

CREATE TABLE plan_feature (
    plan_id         INT UNSIGNED    NOT NULL,
    feature_id      INT UNSIGNED    NOT NULL,
    value           VARCHAR(50)     DEFAULT 'true',  -- true/false or numeric limit
    PRIMARY KEY (plan_id, feature_id),
    FOREIGN KEY (plan_id)   REFERENCES plan(plan_id),
    FOREIGN KEY (feature_id) REFERENCES feature(feature_id)
);

-- -----------------------------------------------
-- Tenants (organisations/companies using the SaaS)
-- -----------------------------------------------

CREATE TABLE tenant (
    tenant_id       INT UNSIGNED    NOT NULL AUTO_INCREMENT,
    tenant_slug     VARCHAR(80)     NOT NULL UNIQUE,  -- used in subdomain
    company_name    VARCHAR(150)    NOT NULL,
    industry        VARCHAR(80),
    country_code    CHAR(2),
    timezone        VARCHAR(50)     DEFAULT 'UTC',
    status          ENUM('trial','active','suspended','cancelled','churned') DEFAULT 'trial',
    trial_ends_at   DATETIME,
    created_at      DATETIME        DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (tenant_id),
    INDEX idx_slug (tenant_slug),
    INDEX idx_status (status)
);

-- -----------------------------------------------
-- Subscriptions
-- -----------------------------------------------

CREATE TABLE subscription (
    sub_id          BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    tenant_id       INT UNSIGNED    NOT NULL,
    plan_id         INT UNSIGNED    NOT NULL,
    status          ENUM('trialing','active','past_due','paused','cancelled') DEFAULT 'trialing',
    current_period_start  DATETIME NOT NULL,
    current_period_end    DATETIME NOT NULL,
    cancel_at_period_end  TINYINT(1) DEFAULT 0,
    cancelled_at    DATETIME,
    trial_start     DATETIME,
    trial_end       DATETIME,
    stripe_sub_id   VARCHAR(100),   -- external payment provider reference
    PRIMARY KEY (sub_id),
    INDEX idx_tenant (tenant_id),
    FOREIGN KEY (tenant_id) REFERENCES tenant(tenant_id),
    FOREIGN KEY (plan_id)   REFERENCES plan(plan_id)
);

-- -----------------------------------------------
-- Users (belong to a tenant)
-- -----------------------------------------------

CREATE TABLE user (
    user_id         BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    tenant_id       INT UNSIGNED    NOT NULL,
    email           VARCHAR(150)    NOT NULL,
    password_hash   VARCHAR(255)    NOT NULL,
    first_name      VARCHAR(60),
    last_name       VARCHAR(60),
    role            ENUM('owner','admin','member','viewer','billing') DEFAULT 'member',
    avatar_url      VARCHAR(300),
    is_active       TINYINT(1)      DEFAULT 1,
    email_verified  TINYINT(1)      DEFAULT 0,
    last_login_at   DATETIME,
    mfa_enabled     TINYINT(1)      DEFAULT 0,
    mfa_secret      VARCHAR(100),
    created_at      DATETIME        DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id),
    UNIQUE KEY uq_tenant_email (tenant_id, email),
    INDEX idx_tenant (tenant_id),
    FOREIGN KEY (tenant_id) REFERENCES tenant(tenant_id)
);

CREATE TABLE user_session (
    session_id      VARCHAR(64)     NOT NULL,
    user_id         BIGINT UNSIGNED NOT NULL,
    tenant_id       INT UNSIGNED    NOT NULL,
    ip_address      VARCHAR(45),
    user_agent      VARCHAR(500),
    created_at      DATETIME        DEFAULT CURRENT_TIMESTAMP,
    expires_at      DATETIME        NOT NULL,
    last_active_at  DATETIME,
    is_revoked      TINYINT(1)      DEFAULT 0,
    PRIMARY KEY (session_id),
    INDEX idx_user (user_id),
    INDEX idx_expires (expires_at),
    FOREIGN KEY (user_id) REFERENCES user(user_id)
);

-- -----------------------------------------------
-- Billing & Invoices
-- -----------------------------------------------

CREATE TABLE invoice (
    invoice_id      BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    invoice_number  VARCHAR(30)     NOT NULL UNIQUE,
    tenant_id       INT UNSIGNED    NOT NULL,
    sub_id          BIGINT UNSIGNED NOT NULL,
    status          ENUM('draft','open','paid','void','uncollectible') DEFAULT 'draft',
    currency_code   CHAR(3)         DEFAULT 'USD',
    subtotal        DECIMAL(10,2)   NOT NULL DEFAULT 0.00,
    tax_amount      DECIMAL(10,2)   DEFAULT 0.00,
    discount_amount DECIMAL(10,2)   DEFAULT 0.00,
    total_amount    DECIMAL(10,2)   NOT NULL DEFAULT 0.00,
    amount_paid     DECIMAL(10,2)   DEFAULT 0.00,
    due_date        DATE,
    paid_at         DATETIME,
    period_start    DATETIME,
    period_end      DATETIME,
    stripe_invoice_id VARCHAR(100),
    created_at      DATETIME        DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (invoice_id),
    INDEX idx_tenant (tenant_id),
    INDEX idx_status (status),
    FOREIGN KEY (tenant_id) REFERENCES tenant(tenant_id),
    FOREIGN KEY (sub_id)    REFERENCES subscription(sub_id)
);

CREATE TABLE payment (
    payment_id      BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    invoice_id      BIGINT UNSIGNED NOT NULL,
    tenant_id       INT UNSIGNED    NOT NULL,
    amount          DECIMAL(10,2)   NOT NULL,
    currency_code   CHAR(3)         DEFAULT 'USD',
    status          ENUM('pending','succeeded','failed','refunded') DEFAULT 'pending',
    payment_method  ENUM('card','bank_transfer','paypal','crypto') DEFAULT 'card',
    stripe_charge_id VARCHAR(100),
    failure_reason  VARCHAR(300),
    paid_at         DATETIME,
    created_at      DATETIME        DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (payment_id),
    FOREIGN KEY (invoice_id) REFERENCES invoice(invoice_id),
    FOREIGN KEY (tenant_id)  REFERENCES tenant(tenant_id)
);

-- -----------------------------------------------
-- Usage Metering (for per-seat or per-API plans)
-- -----------------------------------------------

CREATE TABLE usage_record (
    usage_id        BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    tenant_id       INT UNSIGNED    NOT NULL,
    metric_name     VARCHAR(80)     NOT NULL,  -- 'api_calls', 'storage_gb', 'active_users'
    quantity        BIGINT          NOT NULL DEFAULT 0,
    recorded_at     DATETIME        DEFAULT CURRENT_TIMESTAMP,
    period_date     DATE            NOT NULL,
    PRIMARY KEY (usage_id),
    INDEX idx_tenant_metric_date (tenant_id, metric_name, period_date),
    FOREIGN KEY (tenant_id) REFERENCES tenant(tenant_id)
);

-- -----------------------------------------------
-- Feature Flags (tenant-level overrides)
-- -----------------------------------------------

CREATE TABLE tenant_feature_override (
    override_id     INT UNSIGNED    NOT NULL AUTO_INCREMENT,
    tenant_id       INT UNSIGNED    NOT NULL,
    feature_id      INT UNSIGNED    NOT NULL,
    value           VARCHAR(50)     NOT NULL DEFAULT 'true',
    override_reason VARCHAR(300),
    set_by          VARCHAR(100),
    set_at          DATETIME        DEFAULT CURRENT_TIMESTAMP,
    expires_at      DATETIME,
    PRIMARY KEY (override_id),
    UNIQUE KEY uq_tenant_feature (tenant_id, feature_id),
    FOREIGN KEY (tenant_id)  REFERENCES tenant(tenant_id),
    FOREIGN KEY (feature_id) REFERENCES feature(feature_id)
);

-- -----------------------------------------------
-- Audit / Activity log
-- -----------------------------------------------

CREATE TABLE activity_log (
    log_id          BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    tenant_id       INT UNSIGNED    NOT NULL,
    user_id         BIGINT UNSIGNED,
    action          VARCHAR(100)    NOT NULL,   -- 'user.login', 'project.delete'
    resource_type   VARCHAR(50),
    resource_id     VARCHAR(50),
    ip_address      VARCHAR(45),
    user_agent      VARCHAR(300),
    metadata        JSON,
    created_at      DATETIME        DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (log_id),
    INDEX idx_tenant_action (tenant_id, action),
    INDEX idx_user (user_id),
    INDEX idx_created_at (created_at),
    FOREIGN KEY (tenant_id) REFERENCES tenant(tenant_id)
) ENGINE=InnoDB ROW_FORMAT=COMPRESSED;  -- audit tables grow fast

-- -----------------------------------------------
-- Views
-- -----------------------------------------------

CREATE VIEW v_tenant_health AS
SELECT
    t.tenant_slug,
    t.company_name,
    t.status,
    p.plan_name,
    s.status          AS sub_status,
    s.current_period_end,
    COUNT(u.user_id)  AS user_count,
    MAX(u.last_login_at) AS last_active,
    DATEDIFF(NOW(), MAX(u.last_login_at)) AS days_since_login
FROM tenant t
LEFT JOIN subscription s ON t.tenant_id = s.tenant_id
LEFT JOIN plan p         ON s.plan_id   = p.plan_id
LEFT JOIN user u         ON t.tenant_id = u.tenant_id AND u.is_active = 1
GROUP BY t.tenant_id, s.sub_id, p.plan_id;

CREATE VIEW v_mrr_by_plan AS
SELECT
    p.plan_name,
    p.billing_cycle,
    COUNT(s.sub_id) AS active_subscriptions,
    CASE p.billing_cycle
        WHEN 'monthly' THEN SUM(p.price)
        WHEN 'annual'  THEN SUM(p.price / 12)
        ELSE 0
    END AS mrr
FROM subscription s
JOIN plan p ON s.plan_id = p.plan_id
WHERE s.status = 'active'
GROUP BY p.plan_id, p.plan_name, p.billing_cycle;

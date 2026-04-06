-- ============================================================
-- Banking & Financial System
-- Schema v2.3
-- Last updated by dev team - core banking module
-- ============================================================

CREATE DATABASE IF NOT EXISTS banking_system;
USE banking_system;

-- -----------------------------------------------
-- Reference / Lookup tables first
-- -----------------------------------------------

CREATE TABLE currency (
    currency_code   CHAR(3)      NOT NULL,
    currency_name   VARCHAR(50)  NOT NULL,
    symbol          VARCHAR(5),
    is_active       TINYINT(1)   DEFAULT 1,
    PRIMARY KEY (currency_code)
);

CREATE TABLE country (
    country_code    CHAR(2)      NOT NULL,
    country_name    VARCHAR(100) NOT NULL,
    phone_prefix    VARCHAR(10),
    PRIMARY KEY (country_code)
);

-- -----------------------------------------------
-- Core customer / KYC
-- -----------------------------------------------

CREATE TABLE customer (
    customer_id         INT UNSIGNED    NOT NULL AUTO_INCREMENT,
    first_name          VARCHAR(60)     NOT NULL,
    last_name           VARCHAR(60)     NOT NULL,
    date_of_birth       DATE            NOT NULL,
    national_id         VARCHAR(30)     UNIQUE,
    email               VARCHAR(120)    NOT NULL UNIQUE,
    phone               VARCHAR(20),
    address_line1       VARCHAR(150),
    address_line2       VARCHAR(150),
    city                VARCHAR(80),
    state               VARCHAR(80),
    postal_code         VARCHAR(20),
    country_code        CHAR(2)         DEFAULT 'US',
    kyc_status          ENUM('pending','verified','rejected','expired') DEFAULT 'pending',
    kyc_verified_at     DATETIME,
    risk_rating         ENUM('low','medium','high') DEFAULT 'low',
    is_active           TINYINT(1)      DEFAULT 1,
    created_at          DATETIME        DEFAULT CURRENT_TIMESTAMP,
    updated_at          DATETIME        DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (customer_id),
    INDEX idx_email (email),
    INDEX idx_national_id (national_id),
    FOREIGN KEY (country_code) REFERENCES country(country_code)
);

-- -----------------------------------------------
-- Branch / Office
-- -----------------------------------------------

CREATE TABLE branch (
    branch_id       INT UNSIGNED    NOT NULL AUTO_INCREMENT,
    branch_code     VARCHAR(10)     NOT NULL UNIQUE,
    branch_name     VARCHAR(100)    NOT NULL,
    address         VARCHAR(200),
    city            VARCHAR(80),
    state           VARCHAR(80),
    country_code    CHAR(2)         DEFAULT 'US',
    manager_name    VARCHAR(120),
    phone           VARCHAR(20),
    is_active       TINYINT(1)      DEFAULT 1,
    opened_date     DATE,
    PRIMARY KEY (branch_id),
    FOREIGN KEY (country_code) REFERENCES country(country_code)
);

-- -----------------------------------------------
-- Account types and accounts
-- -----------------------------------------------

CREATE TABLE account_type (
    type_id         TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
    type_code       VARCHAR(20)      NOT NULL UNIQUE,
    type_name       VARCHAR(60)      NOT NULL,
    interest_rate   DECIMAL(5,4)     DEFAULT 0.0000,  -- annual rate
    min_balance     DECIMAL(15,2)    DEFAULT 0.00,
    monthly_fee     DECIMAL(8,2)     DEFAULT 0.00,
    PRIMARY KEY (type_id)
);

CREATE TABLE account (
    account_id          BIGINT UNSIGNED  NOT NULL AUTO_INCREMENT,
    account_number      VARCHAR(20)      NOT NULL UNIQUE,
    customer_id         INT UNSIGNED     NOT NULL,
    branch_id           INT UNSIGNED     NOT NULL,
    type_id             TINYINT UNSIGNED NOT NULL,
    currency_code       CHAR(3)          DEFAULT 'USD',
    balance             DECIMAL(18,2)    NOT NULL DEFAULT 0.00,
    available_balance   DECIMAL(18,2)    NOT NULL DEFAULT 0.00,
    status              ENUM('active','dormant','frozen','closed') DEFAULT 'active',
    opened_date         DATE             NOT NULL,
    closed_date         DATE,
    last_transaction_at DATETIME,
    PRIMARY KEY (account_id),
    INDEX idx_customer (customer_id),
    INDEX idx_account_number (account_number),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id),
    FOREIGN KEY (branch_id)   REFERENCES branch(branch_id),
    FOREIGN KEY (type_id)     REFERENCES account_type(type_id),
    FOREIGN KEY (currency_code) REFERENCES currency(currency_code)
);

-- -----------------------------------------------
-- Transactions  (append-only, never UPDATE/DELETE)
-- -----------------------------------------------

CREATE TABLE transaction_type (
    type_code   VARCHAR(20)  NOT NULL,
    description VARCHAR(100),
    PRIMARY KEY (type_code)
);

CREATE TABLE transaction (
    transaction_id      BIGINT UNSIGNED  NOT NULL AUTO_INCREMENT,
    reference_number    VARCHAR(40)      NOT NULL UNIQUE,  -- bank ref
    account_id          BIGINT UNSIGNED  NOT NULL,
    transaction_type    VARCHAR(20)      NOT NULL,
    amount              DECIMAL(18,2)    NOT NULL,
    currency_code       CHAR(3)          DEFAULT 'USD',
    direction           ENUM('debit','credit') NOT NULL,
    balance_after       DECIMAL(18,2)    NOT NULL,
    description         VARCHAR(255),
    channel             ENUM('branch','atm','online','mobile','api') DEFAULT 'online',
    status              ENUM('pending','completed','failed','reversed') DEFAULT 'pending',
    initiated_at        DATETIME         NOT NULL DEFAULT CURRENT_TIMESTAMP,
    completed_at        DATETIME,
    ip_address          VARCHAR(45),
    device_fingerprint  VARCHAR(100),
    -- for inter-account transfers
    counterpart_account_id  BIGINT UNSIGNED,
    PRIMARY KEY (transaction_id),
    INDEX idx_account_date (account_id, initiated_at),
    INDEX idx_reference (reference_number),
    INDEX idx_status (status),
    FOREIGN KEY (account_id)  REFERENCES account(account_id),
    FOREIGN KEY (transaction_type) REFERENCES transaction_type(type_code),
    FOREIGN KEY (currency_code) REFERENCES currency(currency_code)
);

-- -----------------------------------------------
-- Loans
-- -----------------------------------------------

CREATE TABLE loan_product (
    product_id      INT UNSIGNED    NOT NULL AUTO_INCREMENT,
    product_name    VARCHAR(100)    NOT NULL,
    loan_type       ENUM('personal','home','auto','business','education') NOT NULL,
    min_amount      DECIMAL(15,2),
    max_amount      DECIMAL(15,2),
    min_tenure_months  INT,
    max_tenure_months  INT,
    base_interest_rate DECIMAL(5,4) NOT NULL,
    processing_fee_pct DECIMAL(5,4) DEFAULT 0.0100,
    is_active       TINYINT(1)     DEFAULT 1,
    PRIMARY KEY (product_id)
);

CREATE TABLE loan (
    loan_id             BIGINT UNSIGNED  NOT NULL AUTO_INCREMENT,
    loan_number         VARCHAR(20)      NOT NULL UNIQUE,
    customer_id         INT UNSIGNED     NOT NULL,
    product_id          INT UNSIGNED     NOT NULL,
    branch_id           INT UNSIGNED     NOT NULL,
    principal_amount    DECIMAL(15,2)    NOT NULL,
    interest_rate       DECIMAL(5,4)     NOT NULL,
    tenure_months       INT              NOT NULL,
    emi_amount          DECIMAL(12,2)    NOT NULL,  -- monthly installment
    disbursed_amount    DECIMAL(15,2),
    outstanding_balance DECIMAL(15,2),
    status              ENUM('applied','under_review','approved','disbursed','active','closed','defaulted','rejected') DEFAULT 'applied',
    application_date    DATE             NOT NULL,
    approval_date       DATE,
    disbursement_date   DATE,
    maturity_date       DATE,
    next_due_date       DATE,
    days_past_due       INT              DEFAULT 0,
    PRIMARY KEY (loan_id),
    INDEX idx_customer (customer_id),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id),
    FOREIGN KEY (product_id)  REFERENCES loan_product(product_id),
    FOREIGN KEY (branch_id)   REFERENCES branch(branch_id)
);

CREATE TABLE loan_repayment (
    repayment_id        BIGINT UNSIGNED  NOT NULL AUTO_INCREMENT,
    loan_id             BIGINT UNSIGNED  NOT NULL,
    installment_number  INT              NOT NULL,
    due_date            DATE             NOT NULL,
    paid_date           DATE,
    principal_due       DECIMAL(12,2)    NOT NULL,
    interest_due        DECIMAL(12,2)    NOT NULL,
    penalty_amount      DECIMAL(10,2)    DEFAULT 0.00,
    amount_paid         DECIMAL(12,2)    DEFAULT 0.00,
    status              ENUM('pending','paid','partial','overdue') DEFAULT 'pending',
    transaction_id      BIGINT UNSIGNED,
    PRIMARY KEY (repayment_id),
    INDEX idx_loan (loan_id),
    INDEX idx_due_date (due_date),
    FOREIGN KEY (loan_id) REFERENCES loan(loan_id)
);

-- -----------------------------------------------
-- Cards
-- -----------------------------------------------

CREATE TABLE card (
    card_id         BIGINT UNSIGNED  NOT NULL AUTO_INCREMENT,
    card_number     VARCHAR(20)      NOT NULL,  -- store masked / tokenised only
    card_token      VARCHAR(64)      NOT NULL UNIQUE,
    account_id      BIGINT UNSIGNED  NOT NULL,
    customer_id     INT UNSIGNED     NOT NULL,
    card_type       ENUM('debit','credit','prepaid') NOT NULL,
    network         ENUM('visa','mastercard','amex','rupay') DEFAULT 'visa',
    expiry_month    TINYINT          NOT NULL,
    expiry_year     SMALLINT         NOT NULL,
    credit_limit    DECIMAL(12,2),   -- only for credit cards
    billing_cycle_day TINYINT,
    status          ENUM('active','blocked','expired','cancelled') DEFAULT 'active',
    issued_date     DATE,
    PRIMARY KEY (card_id),
    INDEX idx_account (account_id),
    FOREIGN KEY (account_id)  REFERENCES account(account_id),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

-- -----------------------------------------------
-- Fraud & Audit
-- -----------------------------------------------

CREATE TABLE fraud_alert (
    alert_id        BIGINT UNSIGNED  NOT NULL AUTO_INCREMENT,
    transaction_id  BIGINT UNSIGNED  NOT NULL,
    alert_type      VARCHAR(50),
    risk_score      DECIMAL(5,2),
    reason          VARCHAR(500),
    status          ENUM('open','investigating','resolved_fraud','resolved_legit') DEFAULT 'open',
    created_at      DATETIME         DEFAULT CURRENT_TIMESTAMP,
    resolved_at     DATETIME,
    resolved_by     VARCHAR(100),
    PRIMARY KEY (alert_id),
    FOREIGN KEY (transaction_id) REFERENCES transaction(transaction_id)
);

CREATE TABLE audit_log (
    log_id          BIGINT UNSIGNED  NOT NULL AUTO_INCREMENT,
    entity_type     VARCHAR(50)      NOT NULL,  -- 'account','customer','loan'...
    entity_id       VARCHAR(30)      NOT NULL,
    action          VARCHAR(30)      NOT NULL,  -- INSERT, UPDATE, DELETE
    changed_by      VARCHAR(100),
    changed_at      DATETIME         DEFAULT CURRENT_TIMESTAMP,
    old_values      JSON,
    new_values      JSON,
    ip_address      VARCHAR(45),
    PRIMARY KEY (log_id),
    INDEX idx_entity (entity_type, entity_id),
    INDEX idx_changed_at (changed_at)
);

-- -----------------------------------------------
-- Stored Procedures
-- -----------------------------------------------

DELIMITER $$

-- Transfer between accounts (atomic)
CREATE PROCEDURE sp_transfer_funds(
    IN p_from_account_id BIGINT UNSIGNED,
    IN p_to_account_id   BIGINT UNSIGNED,
    IN p_amount          DECIMAL(18,2),
    IN p_description     VARCHAR(255),
    IN p_channel         VARCHAR(20),
    OUT p_status         VARCHAR(50),
    OUT p_ref_number     VARCHAR(40)
)
BEGIN
    DECLARE v_from_balance DECIMAL(18,2);
    DECLARE v_to_balance   DECIMAL(18,2);
    DECLARE v_ref          VARCHAR(40);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SET p_status = 'ERROR';
    END;

    SET v_ref = CONCAT('TXN', DATE_FORMAT(NOW(), '%Y%m%d%H%i%s'), FLOOR(RAND()*10000));

    START TRANSACTION;

    SELECT balance INTO v_from_balance FROM account WHERE account_id = p_from_account_id FOR UPDATE;
    SELECT balance INTO v_to_balance   FROM account WHERE account_id = p_to_account_id   FOR UPDATE;

    IF v_from_balance < p_amount THEN
        ROLLBACK;
        SET p_status = 'INSUFFICIENT_FUNDS';
        LEAVE;
    END IF;

    -- debit source
    UPDATE account SET balance = balance - p_amount,
                       available_balance = available_balance - p_amount,
                       last_transaction_at = NOW()
    WHERE account_id = p_from_account_id;

    -- credit destination
    UPDATE account SET balance = balance + p_amount,
                       available_balance = available_balance + p_amount,
                       last_transaction_at = NOW()
    WHERE account_id = p_to_account_id;

    INSERT INTO transaction (reference_number, account_id, transaction_type, amount, direction, balance_after, description, channel, status, completed_at, counterpart_account_id)
    VALUES (CONCAT(v_ref, '_D'), p_from_account_id, 'TRANSFER', p_amount, 'debit',  v_from_balance - p_amount, p_description, p_channel, 'completed', NOW(), p_to_account_id);

    INSERT INTO transaction (reference_number, account_id, transaction_type, amount, direction, balance_after, description, channel, status, completed_at, counterpart_account_id)
    VALUES (CONCAT(v_ref, '_C'), p_to_account_id, 'TRANSFER', p_amount, 'credit', v_to_balance   + p_amount, p_description, p_channel, 'completed', NOW(), p_from_account_id);

    COMMIT;
    SET p_status = 'SUCCESS';
    SET p_ref_number = v_ref;
END$$

DELIMITER ;

-- -----------------------------------------------
-- Views
-- -----------------------------------------------

CREATE VIEW v_account_summary AS
SELECT
    a.account_number,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    c.email,
    at.type_name AS account_type,
    a.currency_code,
    a.balance,
    a.available_balance,
    a.status,
    a.last_transaction_at,
    b.branch_name
FROM account a
JOIN customer c     ON a.customer_id = c.customer_id
JOIN account_type at ON a.type_id    = at.type_id
JOIN branch b       ON a.branch_id   = b.branch_id;

CREATE VIEW v_overdue_loans AS
SELECT
    l.loan_number,
    CONCAT(c.first_name, ' ', c.last_name) AS borrower,
    c.phone,
    lp.loan_type,
    l.outstanding_balance,
    l.days_past_due,
    l.next_due_date,
    b.branch_name
FROM loan l
JOIN customer c    ON l.customer_id = c.customer_id
JOIN loan_product lp ON l.product_id = lp.product_id
JOIN branch b      ON l.branch_id   = b.branch_id
WHERE l.days_past_due > 0 AND l.status = 'active'
ORDER BY l.days_past_due DESC;

-- Employee Payroll / HR Database
-- Handles employees, departments, salaries, attendance, leaves

CREATE DATABASE IF NOT EXISTS payroll_db;
USE payroll_db;

CREATE TABLE departments (
    dept_id     INT AUTO_INCREMENT PRIMARY KEY,
    dept_name   VARCHAR(100) NOT NULL UNIQUE,
    dept_code   VARCHAR(10) NOT NULL UNIQUE,
    location    VARCHAR(100),
    manager_id  INT NULL,    -- updated after employees are inserted
    budget      DECIMAL(15,2),
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE job_titles (
    title_id    INT AUTO_INCREMENT PRIMARY KEY,
    title       VARCHAR(100) NOT NULL UNIQUE,
    grade       VARCHAR(10),  -- e.g. L1, L2, Senior, Manager
    min_salary  DECIMAL(10,2),
    max_salary  DECIMAL(10,2)
);

CREATE TABLE employees (
    emp_id          INT AUTO_INCREMENT PRIMARY KEY,
    emp_code        VARCHAR(12) UNIQUE NOT NULL,
    first_name      VARCHAR(60) NOT NULL,
    last_name       VARCHAR(60) NOT NULL,
    email           VARCHAR(150) UNIQUE NOT NULL,
    phone           VARCHAR(20),
    date_of_birth   DATE,
    gender          ENUM('M','F','other'),
    hire_date       DATE NOT NULL,
    termination_date DATE NULL,
    dept_id         INT,
    title_id        INT,
    manager_id      INT NULL,   -- self-referential
    employment_type ENUM('full_time','part_time','contract') DEFAULT 'full_time',
    status          ENUM('active','on_leave','terminated') DEFAULT 'active',
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (dept_id)    REFERENCES departments(dept_id),
    FOREIGN KEY (title_id)   REFERENCES job_titles(title_id),
    FOREIGN KEY (manager_id) REFERENCES employees(emp_id),
    INDEX idx_emp_dept    (dept_id),
    INDEX idx_emp_manager (manager_id),
    INDEX idx_emp_status  (status)
);

-- fk for department manager
ALTER TABLE departments
    ADD CONSTRAINT fk_dept_manager FOREIGN KEY (manager_id) REFERENCES employees(emp_id);

-- salary history - track changes over time, not just current salary
CREATE TABLE salary_history (
    salary_id       INT AUTO_INCREMENT PRIMARY KEY,
    emp_id          INT NOT NULL,
    base_salary     DECIMAL(10,2) NOT NULL,
    effective_date  DATE NOT NULL,
    end_date        DATE NULL,    -- null = current salary
    change_reason   VARCHAR(100), -- 'hire', 'promotion', 'annual review', 'market adjustment'
    changed_by      INT,          -- emp_id of HR/manager who made change
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id),
    INDEX idx_salary_emp (emp_id)
);

CREATE TABLE attendance (
    attendance_id   INT AUTO_INCREMENT PRIMARY KEY,
    emp_id          INT NOT NULL,
    work_date       DATE NOT NULL,
    check_in        TIME,
    check_out       TIME,
    hours_worked    DECIMAL(4,2) GENERATED ALWAYS AS (
                        CASE WHEN check_in IS NOT NULL AND check_out IS NOT NULL
                             THEN ROUND(TIME_TO_SEC(TIMEDIFF(check_out, check_in)) / 3600, 2)
                             ELSE NULL END
                    ) STORED,
    status          ENUM('present','absent','half_day','remote','holiday') DEFAULT 'present',
    notes           VARCHAR(200),

    UNIQUE KEY uq_attendance (emp_id, work_date),
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id),
    INDEX idx_attendance_date (work_date)
);

CREATE TABLE leave_types (
    leave_type_id   INT AUTO_INCREMENT PRIMARY KEY,
    name            VARCHAR(60) NOT NULL,  -- Annual, Sick, Maternity, etc.
    days_allowed    INT DEFAULT 0,
    is_paid         TINYINT(1) DEFAULT 1,
    carry_forward   TINYINT(1) DEFAULT 0
);

CREATE TABLE leave_requests (
    leave_id        INT AUTO_INCREMENT PRIMARY KEY,
    emp_id          INT NOT NULL,
    leave_type_id   INT NOT NULL,
    start_date      DATE NOT NULL,
    end_date        DATE NOT NULL,
    num_days        INT,
    reason          TEXT,
    status          ENUM('pending','approved','rejected','cancelled') DEFAULT 'pending',
    approved_by     INT NULL,
    applied_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (emp_id)          REFERENCES employees(emp_id),
    FOREIGN KEY (leave_type_id)   REFERENCES leave_types(leave_type_id),
    FOREIGN KEY (approved_by)     REFERENCES employees(emp_id)
);

-- Monthly payroll runs - one record per employee per month
CREATE TABLE payroll_runs (
    payroll_id      INT AUTO_INCREMENT PRIMARY KEY,
    emp_id          INT NOT NULL,
    pay_period      VARCHAR(7) NOT NULL,   -- '2024-11' format
    base_salary     DECIMAL(10,2) NOT NULL,
    allowances      DECIMAL(10,2) DEFAULT 0.00,   -- housing, transport, etc
    overtime_pay    DECIMAL(10,2) DEFAULT 0.00,
    deductions      DECIMAL(10,2) DEFAULT 0.00,   -- tax, insurance
    net_pay         DECIMAL(10,2) NOT NULL,
    paid_date       DATE,
    status          ENUM('draft','processed','paid') DEFAULT 'draft',

    UNIQUE KEY uq_payroll_period (emp_id, pay_period),
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id),
    INDEX idx_payroll_period (pay_period)
);

-- --------------------------------------------------------
-- Views
-- --------------------------------------------------------

-- current salary for each active employee (latest record in salary_history)
CREATE OR REPLACE VIEW v_current_salaries AS
SELECT
    e.emp_id,
    e.emp_code,
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    d.dept_name,
    jt.title,
    sh.base_salary,
    sh.effective_date AS salary_from,
    sh.change_reason AS last_change_reason
FROM employees e
JOIN salary_history sh ON sh.emp_id = e.emp_id AND sh.end_date IS NULL
JOIN departments d ON d.dept_id = e.dept_id
JOIN job_titles jt ON jt.title_id = e.title_id
WHERE e.status = 'active';


-- department headcount and salary summary
CREATE OR REPLACE VIEW v_dept_summary AS
SELECT
    d.dept_name,
    d.dept_code,
    d.location,
    COUNT(e.emp_id) AS headcount,
    SUM(sh.base_salary) AS total_salary_cost,
    ROUND(AVG(sh.base_salary), 2) AS avg_salary,
    MIN(sh.base_salary) AS min_salary,
    MAX(sh.base_salary) AS max_salary
FROM departments d
LEFT JOIN employees e ON e.dept_id = d.dept_id AND e.status = 'active'
LEFT JOIN salary_history sh ON sh.emp_id = e.emp_id AND sh.end_date IS NULL
GROUP BY d.dept_id, d.dept_name, d.dept_code, d.location;


-- --------------------------------------------------------
-- Stored Procedure: process monthly payroll for all active employees
-- --------------------------------------------------------
DELIMITER $$

CREATE PROCEDURE sp_run_payroll(IN p_period VARCHAR(7))
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE v_emp_id INT;
    DECLARE v_salary DECIMAL(10,2);
    DECLARE v_deduct DECIMAL(10,2);
    DECLARE v_net    DECIMAL(10,2);

    -- cursor over active employees
    DECLARE emp_cur CURSOR FOR
        SELECT e.emp_id, sh.base_salary
        FROM employees e
        JOIN salary_history sh ON sh.emp_id = e.emp_id AND sh.end_date IS NULL
        WHERE e.status = 'active';

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    OPEN emp_cur;

    read_loop: LOOP
        FETCH emp_cur INTO v_emp_id, v_salary;
        IF done THEN LEAVE read_loop; END IF;

        -- simple deduction: 20% tax + 5% insurance
        SET v_deduct = ROUND(v_salary * 0.25, 2);
        SET v_net    = v_salary - v_deduct;

        -- insert or ignore if already exists for this period
        INSERT IGNORE INTO payroll_runs (emp_id, pay_period, base_salary, deductions, net_pay, status)
        VALUES (v_emp_id, p_period, v_salary, v_deduct, v_net, 'draft');

    END LOOP;

    CLOSE emp_cur;

    SELECT CONCAT('Payroll draft created for period: ', p_period) AS result;
END$$

DELIMITER ;

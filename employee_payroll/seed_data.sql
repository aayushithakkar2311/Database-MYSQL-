USE payroll_db;

-- =============================================
-- Departments
-- =============================================
INSERT INTO departments (dept_name, dept_code, location, budget) VALUES
('Engineering',        'ENG',  'Floor 3',          1500000.00),
('Product Management', 'PM',   'Floor 2',           400000.00),
('Sales',              'SALES','Floor 1',           600000.00),
('Human Resources',    'HR',   'Floor 2',           300000.00),
('Finance',            'FIN',  'Floor 2',           350000.00),
('Marketing',          'MKT',  'Floor 1',           450000.00),
('Customer Support',   'CS',   'Floor 1',           280000.00);

-- =============================================
-- Job Titles
-- =============================================
INSERT INTO job_titles (title, grade, min_salary, max_salary) VALUES
('Junior Software Engineer',    'L1',       55000.00,  75000.00),
('Software Engineer',           'L2',       75000.00, 100000.00),
('Senior Software Engineer',    'L3',      100000.00, 135000.00),
('Lead Engineer',               'L4',      130000.00, 160000.00),
('Engineering Manager',         'M1',      140000.00, 180000.00),
('Product Manager',             'PM',       90000.00, 130000.00),
('Senior Product Manager',      'Sr PM',   120000.00, 155000.00),
('Sales Representative',        'S1',       50000.00,  75000.00),  -- base, excl commission
('Sales Manager',               'SM',       80000.00, 110000.00),
('HR Specialist',               'HR1',      55000.00,  75000.00),
('HR Manager',                  'HR-M',     80000.00, 105000.00),
('Financial Analyst',           'FA',       65000.00,  90000.00),
('Finance Manager',             'FM',       90000.00, 120000.00),
('Marketing Specialist',        'MK1',      55000.00,  75000.00),
('Marketing Manager',           'MK-M',     85000.00, 115000.00),
('Support Agent',               'CS1',      40000.00,  58000.00),
('Support Team Lead',           'CS-L',     58000.00,  75000.00);

-- =============================================
-- Employees (20 employees)
-- =============================================
INSERT INTO employees (emp_code, first_name, last_name, email, phone, date_of_birth, gender, hire_date, dept_id, title_id, manager_id, employment_type, status) VALUES
-- Engineering dept (dept_id=1)
('EMP-001', 'Derek',    'Hanson',    'derek.hanson@company.com',    '555-1001', '1982-03-12', 'M', '2018-05-01', 1, 5, NULL,  'full_time', 'active'),    -- Engineering Manager
('EMP-002', 'Aisha',    'Mohammed',  'aisha.m@company.com',         '555-1002', '1990-07-24', 'F', '2019-09-15', 1, 3, 1,    'full_time', 'active'),
('EMP-003', 'Kevin',    'Park',      'k.park@company.com',          '555-1003', '1993-11-08', 'M', '2020-03-01', 1, 2, 1,    'full_time', 'active'),
('EMP-004', 'Sophie',   'Turner',    'sturner@company.com',         '555-1004', '1995-06-30', 'F', '2021-08-15', 1, 2, 1,    'full_time', 'active'),
('EMP-005', 'Raj',      'Krishnan',  'raj.k@company.com',           '555-1005', '1992-01-17', 'M', '2020-11-01', 1, 3, 1,    'full_time', 'active'),
('EMP-006', 'Lauren',   'Bradley',   'lbradley@company.com',        '555-1006', '1998-04-05', 'F', '2023-06-12', 1, 1, 1,    'full_time', 'active'),
-- Product (dept_id=2)
('EMP-007', 'Chris',    'Nakamura',  'cnakamura@company.com',       '555-1007', '1987-09-15', 'M', '2019-02-01', 2, 7, NULL,  'full_time', 'active'),   -- Sr PM
('EMP-008', 'Fatima',   'Al-Hassan', 'f.alhassan@company.com',      '555-1008', '1991-12-20', 'F', '2021-04-05', 2, 6, 7,    'full_time', 'active'),
-- Sales (dept_id=3)
('EMP-009', 'Brandon',  'Walsh',     'bwalsh@company.com',          '555-1009', '1985-02-28', 'M', '2017-03-10', 3, 9, NULL,  'full_time', 'active'),   -- Sales Manager
('EMP-010', 'Chloe',    'Bergman',   'cbergman@company.com',        '555-1010', '1994-08-14', 'F', '2021-07-19', 3, 8, 9,    'full_time', 'active'),
('EMP-011', 'Marcus',   'Webb',      'mwebb@company.com',           '555-1011', '1990-05-03', 'M', '2020-01-06', 3, 8, 9,    'full_time', 'active'),
-- HR (dept_id=4)
('EMP-012', 'Patricia', 'Nguyen',    'pnguyen@company.com',         '555-1012', '1984-10-22', 'F', '2016-08-01', 4, 11, NULL, 'full_time', 'active'),   -- HR Manager
('EMP-013', 'James',    'Okafor',    'jokafor@company.com',         '555-1013', '1993-03-16', 'M', '2022-01-10', 4, 10, 12,  'full_time', 'active'),
-- Finance (dept_id=5)
('EMP-014', 'Sandra',   'Lim',       'slim@company.com',            '555-1014', '1980-07-07', 'F', '2015-04-15', 5, 13, NULL, 'full_time', 'active'),   -- Finance Manager
('EMP-015', 'Oliver',   'Grant',     'ogrant@company.com',          '555-1015', '1996-01-25', 'M', '2022-09-01', 5, 12, 14,  'full_time', 'active'),
-- Marketing (dept_id=6)
('EMP-016', 'Zoe',      'Harper',    'zharper@company.com',         '555-1016', '1989-11-11', 'F', '2018-10-22', 6, 15, NULL, 'full_time', 'active'),   -- Mkt Manager
('EMP-017', 'Ethan',    'Cruz',      'ecruz@company.com',           '555-1017', '1997-07-30', 'M', '2023-03-01', 6, 14, 16,  'full_time', 'active'),
-- Customer Support (dept_id=7)
('EMP-018', 'Tanya',    'Kowalski',  'tkowalski@company.com',       '555-1018', '1991-04-18', 'F', '2019-11-15', 7, 17, NULL, 'full_time', 'active'),   -- CS Lead
('EMP-019', 'David',    'Fernandez', 'dfernandez@company.com',      '555-1019', '1999-09-01', 'M', '2023-08-07', 7, 16, 18,  'full_time', 'active'),
('EMP-020', 'Mei',      'Yoshida',   'myoshida@company.com',        '555-1020', '1996-02-14', 'F', '2022-05-16', 7, 16, 18,  'full_time', 'active');

-- Set department managers now that employees exist
UPDATE departments SET manager_id = 1  WHERE dept_id = 1;
UPDATE departments SET manager_id = 7  WHERE dept_id = 2;
UPDATE departments SET manager_id = 9  WHERE dept_id = 3;
UPDATE departments SET manager_id = 12 WHERE dept_id = 4;
UPDATE departments SET manager_id = 14 WHERE dept_id = 5;
UPDATE departments SET manager_id = 16 WHERE dept_id = 6;
UPDATE departments SET manager_id = 18 WHERE dept_id = 7;

-- =============================================
-- Salary History
-- Starting salaries + some raises over the years
-- =============================================
INSERT INTO salary_history (emp_id, base_salary, effective_date, end_date, change_reason) VALUES
-- Derek Hanson (Eng Manager) - got a raise in 2022
(1,  145000.00, '2018-05-01', '2022-01-01', 'hire'),
(1,  158000.00, '2022-01-01', NULL,          'annual review'),

-- Aisha Mohammed - promoted to Sr in 2022
(2,   88000.00, '2019-09-15', '2022-06-01', 'hire'),
(2,  112000.00, '2022-06-01', NULL,          'promotion'),

-- Kevin Park
(3,   78000.00, '2020-03-01', '2023-03-01', 'hire'),
(3,   85000.00, '2023-03-01', NULL,          'annual review'),

(4,   80000.00, '2021-08-15', NULL,          'hire'),

-- Raj Krishnan - promoted in 2023
(5,   85000.00, '2020-11-01', '2023-11-01', 'hire'),
(5,  108000.00, '2023-11-01', NULL,          'promotion'),

(6,   60000.00, '2023-06-12', NULL,          'hire'),

-- Chris Nakamura (Sr PM)
(7,  125000.00, '2019-02-01', '2021-02-01', 'hire'),
(7,  138000.00, '2021-02-01', NULL,          'annual review'),

(8,   94000.00, '2021-04-05', NULL,          'hire'),

-- Brandon Walsh (Sales Manager)
(9,   88000.00, '2017-03-10', '2020-03-10', 'hire'),
(9,   98000.00, '2020-03-10', NULL,          'annual review'),

(10,  58000.00, '2021-07-19', NULL,          'hire'),
(11,  62000.00, '2020-01-06', NULL,          'hire'),

-- Patricia Nguyen (HR Manager)
(12,  82000.00, '2016-08-01', '2019-08-01', 'hire'),
(12,  92000.00, '2019-08-01', NULL,          'annual review'),

(13,  60000.00, '2022-01-10', NULL,          'hire'),

-- Sandra Lim (Finance Manager)
(14,  96000.00, '2015-04-15', '2020-04-15', 'hire'),
(14, 108000.00, '2020-04-15', NULL,          'market adjustment'),

(15,  68000.00, '2022-09-01', NULL,          'hire'),

-- Zoe Harper (Mkt Manager)
(16,  88000.00, '2018-10-22', '2022-10-22', 'hire'),
(16,  96000.00, '2022-10-22', NULL,          'annual review'),

(17,  58000.00, '2023-03-01', NULL,          'hire'),

-- Tanya Kowalski (CS Lead)
(18,  64000.00, '2019-11-15', '2022-11-15', 'hire'),
(18,  70000.00, '2022-11-15', NULL,          'promotion'),

(19,  44000.00, '2023-08-07', NULL,          'hire'),
(20,  46000.00, '2022-05-16', NULL,          'hire');

-- =============================================
-- Leave Types
-- =============================================
INSERT INTO leave_types (name, days_allowed, is_paid, carry_forward) VALUES
('Annual Leave',     20, 1, 1),
('Sick Leave',       10, 1, 0),
('Maternity Leave',  90, 1, 0),
('Paternity Leave',  10, 1, 0),
('Unpaid Leave',      0, 0, 0),
('Compassionate',     5, 1, 0);

-- =============================================
-- Leave Requests
-- =============================================
INSERT INTO leave_requests (emp_id, leave_type_id, start_date, end_date, num_days, reason, status, approved_by) VALUES
(3,  1, '2024-01-15', '2024-01-19', 5,  'Family vacation',        'approved', 1),
(10, 2, '2024-02-06', '2024-02-07', 2,  'Flu',                    'approved', 9),
(4,  1, '2024-03-18', '2024-03-22', 5,  'Holiday trip',           'approved', 1),
(7,  1, '2024-04-01', '2024-04-05', 5,  'Spring break',           'approved', NULL),  -- self-approved (manager)
(13, 2, '2024-04-10', '2024-04-10', 1,  'Doctor appointment',     'approved', 12),
(6,  2, '2024-05-20', '2024-05-21', 2,  'Sick',                   'approved', 1),
(2,  1, '2024-06-10', '2024-06-21', 10, 'Summer vacation',        'approved', 1),
(19, 2, '2024-07-03', '2024-07-03', 1,  'Not feeling well',       'approved', 18),
(5,  1, '2024-08-19', '2024-08-23', 5,  'Vacation',               'approved', 1),
(15, 2, '2024-09-02', '2024-09-04', 3,  'Sick',                   'approved', 14),
(17, 1, '2024-10-14', '2024-10-18', 5,  'Personal time',          'approved', 16),
(8,  6, '2024-11-04', '2024-11-05', 2,  'Bereavement',            'approved', 7),
(20, 2, '2024-11-18', '2024-11-18', 1,  'Migraine',               'approved', 18),
(11, 1, '2024-12-23', '2024-12-31', 7,  'Christmas holidays',     'approved', 9),
(3,  1, '2025-01-27', '2025-01-31', 5,  'Holiday',                'pending',  NULL);

-- =============================================
-- Attendance (sample - last 2 weeks of Jan 2025)
-- Just a subset, full population would be huge
-- =============================================
INSERT INTO attendance (emp_id, work_date, check_in, check_out, status) VALUES
(1,  '2025-01-13', '08:55', '18:10', 'present'),
(1,  '2025-01-14', '09:02', '17:45', 'present'),
(1,  '2025-01-15', '08:48', '18:00', 'present'),
(1,  '2025-01-16', '09:10', '17:30', 'present'),
(1,  '2025-01-17', '08:59', '17:58', 'present'),
(2,  '2025-01-13', NULL,    NULL,    'remote'),
(2,  '2025-01-14', '09:30', '18:00', 'present'),
(2,  '2025-01-15', NULL,    NULL,    'remote'),
(2,  '2025-01-16', '09:00', '17:30', 'present'),
(2,  '2025-01-17', '09:15', '18:15', 'present'),
(3,  '2025-01-13', '08:30', '17:30', 'present'),
(3,  '2025-01-14', '08:45', '17:45', 'present'),
(3,  '2025-01-15', NULL,    NULL,    'absent'),   -- unexplained absence
(3,  '2025-01-16', '09:00', '17:00', 'present'),
(3,  '2025-01-17', '08:55', '17:55', 'present'),
(6,  '2025-01-13', '09:05', '17:35', 'present'),
(6,  '2025-01-14', '09:00', '17:00', 'present'),
(6,  '2025-01-15', '09:10', '13:00', 'half_day'),
(6,  '2025-01-16', '09:00', '17:30', 'present'),
(6,  '2025-01-17', '09:20', '17:20', 'present'),
(10, '2025-01-13', '08:50', '17:50', 'present'),
(10, '2025-01-14', '09:00', '18:00', 'present'),
(10, '2025-01-15', '08:55', '17:55', 'present'),
(10, '2025-01-16', NULL,    NULL,    'absent'),
(10, '2025-01-17', '09:10', '17:10', 'present'),
(19, '2025-01-13', '09:00', '17:00', 'present'),
(19, '2025-01-14', '09:05', '17:05', 'present'),
(19, '2025-01-15', '09:00', '17:00', 'present'),
(19, '2025-01-16', '08:50', '17:50', 'present'),
(19, '2025-01-17', NULL,    NULL,    'absent');

-- =============================================
-- Payroll (last 3 months)
-- =============================================
-- Nov 2024
INSERT INTO payroll_runs (emp_id, pay_period, base_salary, allowances, overtime_pay, deductions, net_pay, paid_date, status)
SELECT emp_id, '2024-11',
       base_salary,
       ROUND(base_salary * 0.05, 2) AS allowances,
       0.00,
       ROUND(base_salary * 0.25, 2) AS deductions,
       ROUND(base_salary * 0.80, 2) AS net_pay,
       '2024-11-30',
       'paid'
FROM salary_history WHERE end_date IS NULL;

-- Dec 2024 - some people got Christmas bonus in overtime_pay column
INSERT INTO payroll_runs (emp_id, pay_period, base_salary, allowances, overtime_pay, deductions, net_pay, paid_date, status)
SELECT emp_id, '2024-12',
       base_salary,
       ROUND(base_salary * 0.05, 2),
       CASE WHEN emp_id IN (1,2,5,7,9,12,14,16,18) THEN ROUND(base_salary * 0.10, 2) ELSE 0 END,
       ROUND(base_salary * 0.25, 2),
       ROUND(base_salary * 0.80 + CASE WHEN emp_id IN (1,2,5,7,9,12,14,16,18) THEN base_salary*0.10 ELSE 0 END, 2),
       '2024-12-31',
       'paid'
FROM salary_history WHERE end_date IS NULL;

-- Jan 2025 - currently in draft
INSERT INTO payroll_runs (emp_id, pay_period, base_salary, allowances, overtime_pay, deductions, net_pay, status)
SELECT emp_id, '2025-01',
       base_salary,
       ROUND(base_salary * 0.05, 2),
       0.00,
       ROUND(base_salary * 0.25, 2),
       ROUND(base_salary * 0.80, 2),
       'draft'
FROM salary_history WHERE end_date IS NULL;

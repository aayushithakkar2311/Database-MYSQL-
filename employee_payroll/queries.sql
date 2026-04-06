USE payroll_db;

-- ============================================================
-- HR / Payroll Queries
-- ============================================================


-- 1. Department headcount and salary summary
SELECT * FROM v_dept_summary ORDER BY headcount DESC;


-- 2. All employees with current salary and manager name
SELECT
    e.emp_code,
    CONCAT(e.first_name, ' ', e.last_name) AS employee,
    d.dept_name,
    jt.title,
    e.employment_type,
    e.hire_date,
    sh.base_salary,
    CONCAT(m.first_name, ' ', m.last_name) AS reports_to
FROM employees e
JOIN departments d   ON d.dept_id  = e.dept_id
JOIN job_titles jt   ON jt.title_id = e.title_id
JOIN salary_history sh ON sh.emp_id = e.emp_id AND sh.end_date IS NULL
LEFT JOIN employees m ON m.emp_id  = e.manager_id
WHERE e.status = 'active'
ORDER BY d.dept_name, sh.base_salary DESC;


-- 3. Payroll summary for a specific period
SELECT
    d.dept_name,
    COUNT(pr.emp_id) AS emp_count,
    ROUND(SUM(pr.base_salary), 2)   AS total_base,
    ROUND(SUM(pr.allowances), 2)    AS total_allowances,
    ROUND(SUM(pr.overtime_pay), 2)  AS total_overtime,
    ROUND(SUM(pr.deductions), 2)    AS total_deductions,
    ROUND(SUM(pr.net_pay), 2)       AS total_net_pay
FROM payroll_runs pr
JOIN employees e ON e.emp_id = pr.emp_id
JOIN departments d ON d.dept_id = e.dept_id
WHERE pr.pay_period = '2024-12'
GROUP BY d.dept_name
ORDER BY total_net_pay DESC;


-- 4. Individual payroll for a given period (full payslip-style)
SELECT
    e.emp_code,
    CONCAT(e.first_name, ' ', e.last_name) AS employee,
    pr.pay_period,
    pr.base_salary,
    pr.allowances,
    pr.overtime_pay,
    (pr.base_salary + pr.allowances + pr.overtime_pay) AS gross_pay,
    pr.deductions,
    pr.net_pay,
    pr.status
FROM payroll_runs pr
JOIN employees e ON e.emp_id = pr.emp_id
WHERE pr.pay_period = '2024-12'
ORDER BY pr.net_pay DESC;


-- 5. Leave balance summary per employee (used vs allowed)
SELECT
    CONCAT(e.first_name, ' ', e.last_name) AS employee,
    lt.name AS leave_type,
    lt.days_allowed,
    COALESCE(SUM(CASE WHEN lr.status = 'approved' THEN lr.num_days ELSE 0 END), 0) AS days_used,
    lt.days_allowed - COALESCE(SUM(CASE WHEN lr.status = 'approved' THEN lr.num_days ELSE 0 END), 0) AS days_remaining
FROM employees e
CROSS JOIN leave_types lt
LEFT JOIN leave_requests lr ON lr.emp_id = e.emp_id
    AND lr.leave_type_id = lt.leave_type_id
    AND YEAR(lr.start_date) = 2024
WHERE e.status = 'active' AND lt.is_paid = 1
GROUP BY e.emp_id, employee, lt.leave_type_id, lt.name, lt.days_allowed
ORDER BY employee, lt.name;


-- 6. Attendance summary - absences in the last 30 days per employee
SELECT
    CONCAT(e.first_name, ' ', e.last_name) AS employee,
    d.dept_name,
    COUNT(a.attendance_id) AS days_recorded,
    SUM(CASE WHEN a.status = 'present' THEN 1 ELSE 0 END) AS present,
    SUM(CASE WHEN a.status = 'remote'  THEN 1 ELSE 0 END) AS remote,
    SUM(CASE WHEN a.status = 'absent'  THEN 1 ELSE 0 END) AS absent,
    SUM(CASE WHEN a.status = 'half_day' THEN 1 ELSE 0 END) AS half_days,
    ROUND(SUM(CASE WHEN a.hours_worked IS NOT NULL THEN a.hours_worked ELSE 0 END), 1) AS total_hours
FROM employees e
JOIN departments d ON d.dept_id = e.dept_id
LEFT JOIN attendance a ON a.emp_id = e.emp_id
    AND a.work_date >= DATE_SUB(CURDATE(), INTERVAL 30 DAY)
WHERE e.status = 'active'
GROUP BY e.emp_id, employee, d.dept_name
ORDER BY absent DESC, employee;


-- 7. Salary progression for a specific employee (raise history)
SELECT
    CONCAT(e.first_name, ' ', e.last_name) AS employee,
    sh.base_salary,
    sh.effective_date,
    sh.end_date,
    sh.change_reason,
    LAG(sh.base_salary) OVER (PARTITION BY sh.emp_id ORDER BY sh.effective_date) AS prev_salary,
    sh.base_salary - LAG(sh.base_salary) OVER (PARTITION BY sh.emp_id ORDER BY sh.effective_date) AS increase
FROM salary_history sh
JOIN employees e ON e.emp_id = sh.emp_id
WHERE sh.emp_id = 2   -- Aisha Mohammed
ORDER BY sh.effective_date;


-- 8. Pending leave requests (for HR dashboard)
SELECT
    lr.leave_id,
    CONCAT(e.first_name, ' ', e.last_name) AS employee,
    d.dept_name,
    lt.name AS leave_type,
    lr.start_date,
    lr.end_date,
    lr.num_days,
    lr.reason,
    lr.applied_at
FROM leave_requests lr
JOIN employees e  ON e.emp_id = lr.emp_id
JOIN departments d ON d.dept_id = e.dept_id
JOIN leave_types lt ON lt.leave_type_id = lr.leave_type_id
WHERE lr.status = 'pending'
ORDER BY lr.applied_at;


-- 9. Headcount by employment start year (hiring trends)
SELECT
    YEAR(hire_date) AS hire_year,
    COUNT(*) AS hires,
    SUM(CASE WHEN status = 'terminated' THEN 1 ELSE 0 END) AS terminated,
    SUM(CASE WHEN status = 'active'     THEN 1 ELSE 0 END) AS still_active
FROM employees
GROUP BY YEAR(hire_date)
ORDER BY hire_year;


-- 10. Top earners across the company
SELECT
    CONCAT(e.first_name, ' ', e.last_name) AS employee,
    d.dept_name,
    jt.title,
    sh.base_salary,
    DATEDIFF(CURDATE(), e.hire_date) / 365 AS years_tenure
FROM employees e
JOIN salary_history sh ON sh.emp_id = e.emp_id AND sh.end_date IS NULL
JOIN departments d ON d.dept_id = e.dept_id
JOIN job_titles jt ON jt.title_id = e.title_id
WHERE e.status = 'active'
ORDER BY sh.base_salary DESC
LIMIT 10;


-- 11. Employees with salary above the midpoint for their job grade
SELECT
    CONCAT(e.first_name, ' ', e.last_name) AS employee,
    jt.title,
    jt.grade,
    sh.base_salary AS actual_salary,
    (jt.min_salary + jt.max_salary) / 2 AS midpoint,
    jt.max_salary,
    ROUND(((sh.base_salary - jt.min_salary) / (jt.max_salary - jt.min_salary)) * 100, 1) AS position_in_range_pct
FROM employees e
JOIN salary_history sh ON sh.emp_id = e.emp_id AND sh.end_date IS NULL
JOIN job_titles jt ON jt.title_id = e.title_id
WHERE e.status = 'active'
ORDER BY position_in_range_pct DESC;

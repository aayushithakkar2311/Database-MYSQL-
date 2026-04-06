# Employee Payroll & HR Database

MySQL schema for a small-to-mid size company's HR and payroll needs. Covers employee records, org structure, salary history, attendance tracking, leave management, and monthly payroll runs.

## Tables

| Table | Description |
|-------|-------------|
| `departments` | Company departments with budget and manager |
| `job_titles` | Job grades with salary bands |
| `employees` | Employee master data with org hierarchy |
| `salary_history` | Full salary change history (not just current) |
| `attendance` | Daily clock-in/out records |
| `leave_types` | Leave categories (annual, sick, maternity, etc.) |
| `leave_requests` | Leave applications with approval workflow |
| `payroll_runs` | Monthly payroll records per employee |

Views: `v_current_salaries`, `v_dept_summary`

Stored procedure: `sp_run_payroll(period)` — generates draft payroll for all active employees.

## How to Run

```bash
mysql -u root -p < schema.sql
mysql -u root -p < seed_data.sql
mysql -u root -p payroll_db < queries.sql
```

## Sample Data

- 7 departments, 17 job titles
- 20 employees across departments, with manager relationships
- Salary history including raises and promotions (going back to 2015)
- Attendance records for Jan 2025 (sample week)
- Leave requests throughout 2024
- Payroll runs for Nov/Dec 2024 (paid) and Jan 2025 (draft)

## Queries Included

- Department headcount and salary cost summary
- All employees with current salary and reporting line
- Payroll breakdown by department for a given month
- Full payslip view per employee per period
- Leave balance (used vs. remaining) per employee
- Attendance summary with absent/remote/present counts
- Salary progression history with raise amounts
- Pending leave requests queue
- Hiring trends by year
- Salary positioning within job grade bands

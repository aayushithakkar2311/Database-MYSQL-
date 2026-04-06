# MySQL Database Projects

A collection of sample MySQL database projects covering different real-world domains. Each project is self-contained with its own schema, seed data, and query examples.

## Projects

### [library_management/](./library_management/)
A public library system. Tracks books, authors, categories, member accounts, loans, reservations, and overdue fines. Includes stored procedures for book checkout/return and views for availability and overdue tracking.

### [ecommerce_store/](./ecommerce_store/)
An online retail store. Products organized in hierarchical categories, customer accounts with addresses, order management, and product reviews. Includes views for customer lifetime value and product sales summaries.

### [employee_payroll/](./employee_payroll/)
HR and payroll system for a company with multiple departments. Covers employee org structure, job titles with salary bands, full salary history (not just current), daily attendance, leave requests, and monthly payroll runs. Has a stored procedure to generate payroll drafts.

### [hospital_management/](./hospital_management/)
A hospital's patient management system. Doctors with specializations, patient profiles (including allergies and blood type), appointment scheduling with clinical notes, ICD-10 diagnoses, prescriptions, and billing.

---

## How to Use

Each project folder contains:
- `schema.sql` — CREATE TABLE statements, constraints, indexes, views, and stored procedures
- `seed_data.sql` — Realistic sample data (INSERT statements)
- `queries.sql` — 10+ example queries covering common use cases
- `README.md` — Project-specific details

To run a project:

```bash
mysql -u root -p < project_folder/schema.sql
mysql -u root -p < project_folder/seed_data.sql
```

Then open the queries file and run individual queries in your MySQL client of choice.

## Requirements

- MySQL 8.0+ (some features like generated columns and window functions require 8.x)
- Basic MySQL user with CREATE DATABASE privileges

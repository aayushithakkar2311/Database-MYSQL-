# Hospital Management System

A MySQL database for managing hospital operations — patients, doctors, appointments, diagnoses, prescriptions, and billing.

## Tables

| Table | Description |
|-------|-------------|
| `departments` | Hospital departments (Cardiology, Ortho, Emergency, etc.) |
| `doctors` | Doctor profiles with specialization and schedule |
| `patients` | Patient demographics, blood type, allergies |
| `appointments` | Appointment booking with chief complaint and doctor notes |
| `diagnoses` | ICD-10 coded diagnoses linked to appointments |
| `medications` | Medication catalogue |
| `prescriptions` | Prescriptions issued per appointment |
| `billing` | Invoices per visit with payment tracking |

Views: `v_doctor_schedule`, `v_patient_summary`

## How to Run

```bash
mysql -u root -p < schema.sql
mysql -u root -p < seed_data.sql
mysql -u root -p hospital_db < queries.sql
```

## Sample Data

- 8 departments, 12 doctors across specializations
- 20 patients with demographics, allergies, blood types
- 25 appointments (18 completed with notes, 5 scheduled, 2 cancelled/no-show)
- 18 diagnoses with ICD-10 codes
- 14 medications (branded + generic names)
- 14 prescriptions
- 18 billing records (mix of paid, partial, pending)

## Queries Included

- Doctor appointment schedule by date range
- Full patient visit history with diagnoses
- Outstanding billing balances
- Revenue by department and doctor
- Most common diagnoses
- Patients on long-term medications
- Doctor workload analysis
- Upcoming appointments (next 60 days)
- Blood type distribution
- No-show and cancellation rates per doctor

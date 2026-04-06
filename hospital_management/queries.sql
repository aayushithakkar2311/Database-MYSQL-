USE hospital_db;

-- ============================================================
-- Hospital Management Queries
-- ============================================================


-- 1. Doctor appointment schedule for a given date range
SELECT
    CONCAT(d.first_name, ' ', d.last_name) AS doctor,
    d.specialization,
    a.appt_datetime,
    a.type,
    a.status,
    CONCAT(p.first_name, ' ', p.last_name) AS patient,
    a.chief_complaint
FROM appointments a
JOIN doctors d  ON d.doctor_id  = a.doctor_id
JOIN patients p ON p.patient_id = a.patient_id
WHERE a.appt_datetime BETWEEN '2024-11-01' AND '2024-12-31'
ORDER BY a.appt_datetime;


-- 2. Patient visit history with diagnoses
SELECT
    p.patient_code,
    CONCAT(p.first_name, ' ', p.last_name) AS patient,
    a.appt_datetime,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor,
    d.specialization,
    a.type,
    GROUP_CONCAT(diag.description SEPARATOR '; ') AS diagnoses
FROM patients p
JOIN appointments a   ON a.patient_id = p.patient_id AND a.status = 'completed'
JOIN doctors d        ON d.doctor_id  = a.doctor_id
LEFT JOIN diagnoses diag ON diag.appt_id = a.appt_id
GROUP BY p.patient_id, a.appt_id, patient, a.appt_datetime, doctor, d.specialization, a.type
ORDER BY p.last_name, a.appt_datetime;


-- 3. Patients with outstanding billing balances
SELECT
    p.patient_code,
    CONCAT(p.first_name, ' ', p.last_name) AS patient,
    p.phone,
    b.bill_date,
    b.total_amount,
    b.paid_amount,
    (b.total_amount - b.paid_amount) AS amount_due,
    b.payment_status,
    DATEDIFF(CURDATE(), b.bill_date) AS days_outstanding
FROM billing b
JOIN patients p ON p.patient_id = b.patient_id
WHERE b.payment_status IN ('pending', 'partial')
ORDER BY days_outstanding DESC;


-- 4. Revenue summary by department / doctor
SELECT
    dept.name AS department,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor,
    d.specialization,
    COUNT(b.bill_id) AS total_bills,
    ROUND(SUM(b.total_amount), 2) AS gross_revenue,
    ROUND(SUM(b.paid_amount), 2) AS collected,
    ROUND(SUM(b.total_amount - b.paid_amount), 2) AS outstanding
FROM billing b
JOIN appointments a ON a.appt_id = b.appt_id
JOIN doctors d ON d.doctor_id = a.doctor_id
JOIN departments dept ON dept.dept_id = d.dept_id
GROUP BY d.doctor_id, department, doctor, d.specialization
ORDER BY gross_revenue DESC;


-- 5. Most common diagnoses
SELECT
    diag.icd_code,
    diag.description,
    COUNT(*) AS num_cases,
    SUM(CASE WHEN diag.is_chronic = 1 THEN 1 ELSE 0 END) AS chronic_cases,
    diag.severity
FROM diagnoses diag
GROUP BY diag.icd_code, diag.description, diag.severity
ORDER BY num_cases DESC;


-- 6. Patients on long-term / chronic medications
SELECT
    CONCAT(p.first_name, ' ', p.last_name) AS patient,
    p.date_of_birth,
    TIMESTAMPDIFF(YEAR, p.date_of_birth, CURDATE()) AS age,
    m.name AS medication,
    m.category,
    pr.dosage,
    pr.frequency,
    pr.prescribed_at
FROM prescriptions pr
JOIN medications m   ON m.med_id     = pr.med_id
JOIN appointments a  ON a.appt_id    = pr.appt_id
JOIN patients p      ON p.patient_id = a.patient_id
WHERE pr.duration_days >= 90
ORDER BY p.last_name, pr.prescribed_at;


-- 7. Doctor workload - appointments per doctor this year
SELECT
    CONCAT(d.first_name, ' ', d.last_name) AS doctor,
    d.specialization,
    dept.name AS department,
    COUNT(*) AS total_appointments,
    SUM(CASE WHEN a.status = 'completed'  THEN 1 ELSE 0 END) AS completed,
    SUM(CASE WHEN a.status = 'cancelled'  THEN 1 ELSE 0 END) AS cancelled,
    SUM(CASE WHEN a.status = 'no_show'    THEN 1 ELSE 0 END) AS no_shows,
    SUM(CASE WHEN a.status = 'scheduled'  THEN 1 ELSE 0 END) AS upcoming,
    ROUND(SUM(a.duration_mins) / 60, 1) AS total_hours_booked
FROM appointments a
JOIN doctors d ON d.doctor_id = a.doctor_id
JOIN departments dept ON dept.dept_id = d.dept_id
GROUP BY d.doctor_id, doctor, d.specialization, department
ORDER BY completed DESC;


-- 8. Patient full summary (from the view)
SELECT * FROM v_patient_summary
ORDER BY total_visits DESC;


-- 9. Upcoming appointments (next 60 days)
SELECT
    a.appt_datetime,
    CONCAT(p.first_name, ' ', p.last_name) AS patient,
    p.phone AS patient_phone,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor,
    d.specialization,
    a.type,
    a.chief_complaint,
    a.duration_mins
FROM appointments a
JOIN patients p ON p.patient_id = a.patient_id
JOIN doctors d  ON d.doctor_id  = a.doctor_id
WHERE a.status = 'scheduled'
  AND a.appt_datetime BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 60 DAY)
ORDER BY a.appt_datetime;


-- 10. Blood type distribution among patients
SELECT
    blood_type,
    COUNT(*) AS count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM patients), 1) AS percentage
FROM patients
WHERE blood_type IS NOT NULL
GROUP BY blood_type
ORDER BY count DESC;


-- 11. Patients with known allergies (important for prescribing)
SELECT
    p.patient_code,
    CONCAT(p.first_name, ' ', p.last_name) AS patient,
    p.allergies,
    p.blood_type,
    TIMESTAMPDIFF(YEAR, p.date_of_birth, CURDATE()) AS age
FROM patients p
WHERE p.allergies IS NOT NULL
ORDER BY p.last_name;


-- 12. No-show and cancellation rate by doctor
SELECT
    CONCAT(d.first_name, ' ', d.last_name) AS doctor,
    COUNT(*) AS total_scheduled,
    SUM(CASE WHEN a.status = 'no_show'   THEN 1 ELSE 0 END) AS no_shows,
    SUM(CASE WHEN a.status = 'cancelled' THEN 1 ELSE 0 END) AS cancellations,
    ROUND(
        (SUM(CASE WHEN a.status IN ('no_show','cancelled') THEN 1 ELSE 0 END) / COUNT(*)) * 100,
    1) AS miss_rate_pct
FROM appointments a
JOIN doctors d ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, doctor
HAVING total_scheduled >= 3   -- only show doctors with enough data
ORDER BY miss_rate_pct DESC;

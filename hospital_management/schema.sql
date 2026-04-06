-- Hospital Management System
-- patients, doctors, appointments, prescriptions, billing

CREATE DATABASE IF NOT EXISTS hospital_db;
USE hospital_db;

CREATE TABLE departments (
    dept_id     INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(100) NOT NULL,
    description VARCHAR(255),
    floor_no    TINYINT,
    phone_ext   VARCHAR(10)
);

CREATE TABLE doctors (
    doctor_id   INT AUTO_INCREMENT PRIMARY KEY,
    first_name  VARCHAR(60) NOT NULL,
    last_name   VARCHAR(60) NOT NULL,
    specialization VARCHAR(100),
    dept_id     INT,
    license_no  VARCHAR(30) UNIQUE NOT NULL,
    email       VARCHAR(150),
    phone       VARCHAR(20),
    qualification VARCHAR(200),   -- e.g. "MD, PhD"
    experience_years TINYINT,
    consultation_fee DECIMAL(8,2) DEFAULT 100.00,
    available_days VARCHAR(50),   -- 'Mon,Tue,Wed,Thu,Fri' -- could normalize this but keeping it simple
    is_active   TINYINT(1) DEFAULT 1,
    joined_date DATE,

    FOREIGN KEY (dept_id) REFERENCES departments(dept_id),
    INDEX idx_doctor_dept (dept_id)
);

CREATE TABLE patients (
    patient_id  INT AUTO_INCREMENT PRIMARY KEY,
    patient_code VARCHAR(12) UNIQUE NOT NULL,
    first_name  VARCHAR(60) NOT NULL,
    last_name   VARCHAR(60) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender      ENUM('M','F','other') NOT NULL,
    blood_type  ENUM('A+','A-','B+','B-','AB+','AB-','O+','O-'),
    phone       VARCHAR(20),
    email       VARCHAR(150),
    address     TEXT,
    emergency_contact_name  VARCHAR(120),
    emergency_contact_phone VARCHAR(20),
    allergies   TEXT,          -- free text for now
    registered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    INDEX idx_patient_code (patient_code)
);

CREATE TABLE appointments (
    appt_id     INT AUTO_INCREMENT PRIMARY KEY,
    patient_id  INT NOT NULL,
    doctor_id   INT NOT NULL,
    appt_datetime DATETIME NOT NULL,
    duration_mins SMALLINT DEFAULT 30,
    type        ENUM('consultation','follow_up','emergency','procedure','checkup') DEFAULT 'consultation',
    status      ENUM('scheduled','completed','cancelled','no_show') DEFAULT 'scheduled',
    chief_complaint VARCHAR(500),  -- why the patient is coming in
    notes       TEXT,              -- doctor's notes post-visit
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id)  REFERENCES doctors(doctor_id),
    INDEX idx_appt_patient  (patient_id),
    INDEX idx_appt_doctor   (doctor_id),
    INDEX idx_appt_datetime (appt_datetime)
);

CREATE TABLE diagnoses (
    diagnosis_id  INT AUTO_INCREMENT PRIMARY KEY,
    appt_id       INT NOT NULL,
    icd_code      VARCHAR(10),       -- ICD-10 code
    description   VARCHAR(500) NOT NULL,
    severity      ENUM('mild','moderate','severe','critical') DEFAULT 'mild',
    is_chronic    TINYINT(1) DEFAULT 0,
    FOREIGN KEY (appt_id) REFERENCES appointments(appt_id)
);

CREATE TABLE medications (
    med_id      INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(150) NOT NULL,
    generic_name VARCHAR(150),
    category    VARCHAR(100),   -- antibiotic, analgesic, etc
    unit        VARCHAR(20),    -- mg, ml, etc
    description TEXT,
    requires_prescription TINYINT(1) DEFAULT 1
);

CREATE TABLE prescriptions (
    prescription_id INT AUTO_INCREMENT PRIMARY KEY,
    appt_id     INT NOT NULL,
    med_id      INT NOT NULL,
    dosage      VARCHAR(60),     -- e.g. '500mg'
    frequency   VARCHAR(60),     -- e.g. 'twice daily'
    duration_days TINYINT,
    instructions TEXT,           -- 'take with food', etc
    prescribed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (appt_id) REFERENCES appointments(appt_id),
    FOREIGN KEY (med_id)  REFERENCES medications(med_id)
);

-- Billing - one invoice per appointment typically
CREATE TABLE billing (
    bill_id       INT AUTO_INCREMENT PRIMARY KEY,
    patient_id    INT NOT NULL,
    appt_id       INT,
    bill_date     DATE NOT NULL DEFAULT (CURDATE()),
    consultation_fee DECIMAL(8,2) DEFAULT 0.00,
    procedure_fee    DECIMAL(10,2) DEFAULT 0.00,
    medication_fee   DECIMAL(8,2) DEFAULT 0.00,
    room_fee         DECIMAL(8,2) DEFAULT 0.00,
    misc_fee         DECIMAL(8,2) DEFAULT 0.00,
    discount         DECIMAL(8,2) DEFAULT 0.00,
    total_amount     DECIMAL(10,2) NOT NULL,
    paid_amount      DECIMAL(10,2) DEFAULT 0.00,
    payment_status   ENUM('pending','partial','paid','waived') DEFAULT 'pending',
    payment_method   VARCHAR(40),
    insurance_claim  VARCHAR(60),
    notes            TEXT,

    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (appt_id)    REFERENCES appointments(appt_id),
    INDEX idx_billing_patient (patient_id),
    INDEX idx_billing_status  (payment_status)
);

-- --------------------------------------------------------
-- Views
-- --------------------------------------------------------

CREATE OR REPLACE VIEW v_doctor_schedule AS
SELECT
    d.doctor_id,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    d.specialization,
    dp.name AS department,
    a.appt_id,
    a.appt_datetime,
    a.duration_mins,
    a.type AS appointment_type,
    a.status,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name
FROM doctors d
JOIN departments dp ON dp.dept_id = d.dept_id
LEFT JOIN appointments a ON a.doctor_id = d.doctor_id
LEFT JOIN patients p ON p.patient_id = a.patient_id
WHERE d.is_active = 1;


CREATE OR REPLACE VIEW v_patient_summary AS
SELECT
    p.patient_id,
    p.patient_code,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    p.date_of_birth,
    TIMESTAMPDIFF(YEAR, p.date_of_birth, CURDATE()) AS age,
    p.gender,
    p.blood_type,
    COUNT(DISTINCT a.appt_id) AS total_visits,
    MAX(a.appt_datetime) AS last_visit,
    COALESCE(SUM(b.total_amount), 0) AS total_billed,
    COALESCE(SUM(b.paid_amount), 0) AS total_paid,
    COALESCE(SUM(b.total_amount) - SUM(b.paid_amount), 0) AS outstanding_balance
FROM patients p
LEFT JOIN appointments a ON a.patient_id = p.patient_id AND a.status = 'completed'
LEFT JOIN billing b ON b.patient_id = p.patient_id
GROUP BY p.patient_id, p.patient_code, patient_name, p.date_of_birth, age, p.gender, p.blood_type;

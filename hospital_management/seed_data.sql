USE hospital_db;

-- =============================================
-- Departments
-- =============================================
INSERT INTO departments (name, description, floor_no, phone_ext) VALUES
('General Medicine',    'Primary care and general consultations',           1, '101'),
('Cardiology',          'Heart and cardiovascular system',                  2, '201'),
('Orthopedics',         'Bones, joints, muscles and related conditions',    3, '301'),
('Neurology',           'Nervous system disorders',                         3, '302'),
('Pediatrics',          'Medical care for infants, children and teens',     1, '102'),
('Dermatology',         'Skin, hair and nail conditions',                   2, '202'),
('Emergency',           '24/7 emergency care',                              1, '911'),
('Radiology',           'Imaging and diagnostic services',                  2, '203');

-- =============================================
-- Doctors (12 doctors)
-- =============================================
INSERT INTO doctors (first_name, last_name, specialization, dept_id, license_no, email, phone, qualification, experience_years, consultation_fee, available_days, joined_date) VALUES
('Robert',    'Patel',      'General Practitioner',     1, 'MD-1001', 'r.patel@hospital.org',    '555-2001', 'MD',         18, 120.00, 'Mon,Tue,Wed,Thu,Fri', '2006-03-15'),
('Susan',     'Kim',        'Cardiologist',              2, 'MD-1002', 's.kim@hospital.org',      '555-2002', 'MD, FACC',   12, 250.00, 'Mon,Wed,Fri',         '2012-07-01'),
('Ahmed',     'Tariq',      'Orthopedic Surgeon',        3, 'MD-1003', 'a.tariq@hospital.org',    '555-2003', 'MD, FRCS',   15, 220.00, 'Tue,Thu',             '2009-01-20'),
('Laura',     'Bennett',    'Neurologist',               4, 'MD-1004', 'l.bennett@hospital.org',  '555-2004', 'MD, PhD',    10, 230.00, 'Mon,Thu,Fri',         '2014-09-05'),
('David',     'Osei',       'Pediatrician',              5, 'MD-1005', 'd.osei@hospital.org',     '555-2005', 'MD, FRCPCH', 14, 150.00, 'Mon,Tue,Wed,Thu,Fri', '2010-04-10'),
('Michelle',  'Watanabe',   'Dermatologist',             6, 'MD-1006', 'm.watanabe@hospital.org', '555-2006', 'MD, FAAD',    8, 180.00, 'Tue,Wed,Fri',         '2016-08-22'),
('James',     'Owusu',      'Emergency Physician',       7, 'MD-1007', 'j.owusu@hospital.org',    '555-2007', 'MD, FCEM',   11, 300.00, 'Mon,Tue,Wed,Thu,Fri,Sat,Sun', '2013-02-14'),
('Elena',     'Sousa',      'General Practitioner',      1, 'MD-1008', 'e.sousa@hospital.org',    '555-2008', 'MD',          6, 110.00, 'Mon,Wed,Fri',         '2018-11-01'),
('Kevin',     'Adeyemi',    'Radiologist',               8, 'MD-1009', 'k.adeyemi@hospital.org',  '555-2009', 'MD, FRCR',    9, 200.00, 'Mon,Tue,Wed,Thu',     '2015-06-15'),
('Priya',     'Ramachandran','Cardiologist',             2, 'MD-1010', 'p.ramachandran@hospital.org','555-2010','MD, DM',    7, 240.00, 'Tue,Thu,Fri',         '2017-03-01'),
('Mark',      'Johnson',    'Orthopedic Surgeon',        3, 'MD-1011', 'm.johnson@hospital.org',  '555-2011', 'MD, MBA',     5, 200.00, 'Mon,Wed',             '2019-09-10'),
('Amara',     'Diallo',     'Neurologist',               4, 'MD-1012', 'a.diallo@hospital.org',   '555-2012', 'MD, PhD',     3, 210.00, 'Tue,Thu',             '2021-05-20');

-- =============================================
-- Patients (20 patients)
-- =============================================
INSERT INTO patients (patient_code, first_name, last_name, date_of_birth, gender, blood_type, phone, email, address, emergency_contact_name, emergency_contact_phone, allergies) VALUES
('PAT-00001', 'Walter',   'Griffith',  '1958-04-12', 'M', 'O+',  '555-3001', 'wgriffith@email.com',    '45 Elmwood Ave, Riverdale',  'Dorothy Griffith',  '555-3901', 'Penicillin'),
('PAT-00002', 'Nancy',    'Reyes',     '1975-09-23', 'F', 'A+',  '555-3002', 'nreyes@gmail.com',       '12 Sunset Blvd, Westview',   'Carlos Reyes',      '555-3902', NULL),
('PAT-00003', 'Tyler',    'Moreau',    '1992-03-07', 'M', 'B+',  '555-3003', 'tmoreau@yahoo.com',      '88 Oak Street, Springfield',  'Janet Moreau',      '555-3903', 'Sulfa drugs'),
('PAT-00004', 'Grace',    'Achebe',    '2008-11-15', 'F', 'AB-', '555-3004', NULL,                     '3 Church Rd, Milltown',       'Emmanuel Achebe',   '555-3904', NULL),
('PAT-00005', 'Harold',   'Steinberg', '1945-06-30', 'M', 'A-',  '555-3005', 'harold.s@protonmail.com','20 Maple Court, Greenfield',  'Ruth Steinberg',    '555-3905', 'Aspirin, Ibuprofen'),
('PAT-00006', 'Layla',    'Hussain',   '1988-01-14', 'F', 'O-',  '555-3006', 'layla.h@gmail.com',      '67 Birch Drive, Easttown',    'Omar Hussain',      '555-3906', NULL),
('PAT-00007', 'Ethan',    'Brooks',    '2001-07-29', 'M', 'B-',  '555-3007', 'ebrooks@outlook.com',    '210 Riverside Lane, Westview','Karen Brooks',      '555-3907', 'Latex'),
('PAT-00008', 'Maria',    'Castellano','1967-12-05', 'F', 'A+',  '555-3008', 'mcastellano@yahoo.com',  '5 Pine Blvd, Riverdale',      'Tony Castellano',   '555-3908', NULL),
('PAT-00009', 'Samuel',   'Park',      '1983-08-18', 'M', 'O+',  '555-3009', 'spark@gmail.com',        '41 Walnut St, Springfield',   'Ji-Young Park',     '555-3909', NULL),
('PAT-00010', 'Florence', 'Adeyemi',   '1995-05-02', 'F', 'AB+', '555-3010', 'fadeyemi@icloud.com',    '15 Lakeview Dr, Greenfield',  'Tunde Adeyemi',     '555-3910', 'Codeine'),
('PAT-00011', 'Oliver',   'Weiss',     '1952-10-09', 'M', 'O+',  '555-3011', 'oweiss@gmail.com',       '8 Hillside Rd, Easttown',     'Ingrid Weiss',      '555-3911', NULL),
('PAT-00012', 'Sophie',   'Martin',    '2015-02-20', 'F', 'A+',  '555-3012', NULL,                     '33 Greenway, Milltown',       'Pierre Martin',     '555-3912', 'Dairy (intolerance)'),
('PAT-00013', 'Robert',   'Okonkwo',   '1970-07-17', 'M', 'B+',  '555-3013', 'rokonkwo@gmail.com',     '92 Oakdale Ave, Riverdale',   'Ngozi Okonkwo',     '555-3913', NULL),
('PAT-00014', 'Diana',    'Hoffman',   '1980-04-28', 'F', 'O+',  '555-3014', 'dhoffman@yahoo.com',     '7 Fern Way, Westview',        'Klaus Hoffman',     '555-3914', 'Amoxicillin'),
('PAT-00015', 'Anthony',  'Russo',     '1963-12-11', 'M', 'A+',  '555-3015', 'russo.a@hotmail.com',    '24 Victory St, Springfield',  'Rosa Russo',        '555-3915', NULL),
('PAT-00016', 'Yuki',     'Tanaka',    '1999-09-04', 'F', 'B+',  '555-3016', 'ytanaka@gmail.com',      '55 Maple St, Greenfield',     'Hiro Tanaka',       '555-3916', NULL),
('PAT-00017', 'George',   'Mensah',    '1948-03-25', 'M', 'O+',  '555-3017', NULL,                     '16 Rose Ave, Easttown',       'Abena Mensah',      '555-3917', 'Warfarin'),
('PAT-00018', 'Claire',   'Dubois',    '1990-06-30', 'F', 'A-',  '555-3018', 'cdubois@gmail.com',      '44 Chestnut Rd, Milltown',    'Jean-Paul Dubois',  '555-3918', NULL),
('PAT-00019', 'Marcus',   'Lee',       '1977-11-08', 'M', 'AB+', '555-3019', 'mlee@outlook.com',       '78 Willow Ln, Riverdale',     'Susan Lee',         '555-3919', NULL),
('PAT-00020', 'Amelia',   'Foster',    '2010-01-16', 'F', 'B+',  '555-3020', NULL,                     '9 Daisy Court, Westview',     'James Foster',      '555-3920', NULL);

-- =============================================
-- Appointments
-- =============================================
INSERT INTO appointments (patient_id, doctor_id, appt_datetime, duration_mins, type, status, chief_complaint, notes) VALUES
-- completed past appointments
(1,  1,  '2024-09-04 10:00:00', 30, 'consultation', 'completed', 'Persistent cough and fatigue',         'Patient presents with 3-week cough. Chest clear on auscultation. Ordered CBC and chest X-ray. Likely viral URI.'),
(5,  2,  '2024-09-10 14:30:00', 45, 'consultation', 'completed', 'Chest pain and shortness of breath',   'ECG done in office - no acute changes. Troponin normal. Referred for stress echo. Likely musculoskeletal.'),
(3,  3,  '2024-09-15 09:00:00', 60, 'procedure',    'completed', 'Right knee pain after sporting injury', 'MRI review: medial meniscus tear confirmed. Discussed surgical and conservative options. Patient opts for physio first.'),
(8,  1,  '2024-09-22 11:00:00', 30, 'checkup',      'completed', 'Annual physical',                      'BP 128/82, BMI 26.4. All labs within normal limits. Advised on diet. Schedule mammogram.'),
(11, 2,  '2024-10-03 09:30:00', 45, 'follow_up',    'completed', 'Follow-up on hypertension management', 'BP controlled at 132/80 on lisinopril 10mg. Continue current regimen. Repeat bloods in 3 months.'),
(4,  5,  '2024-10-07 10:00:00', 30, 'consultation', 'completed', 'Recurring ear infections',             'Third episode this year. Left ear erythematous TM. Prescribed amoxicillin. Refer ENT if recurs.'),
(7,  6,  '2024-10-14 15:00:00', 30, 'consultation', 'completed', 'Acne breakout on face and back',       'Moderate inflammatory acne. Starting topical clindamycin and adapalene. Review in 8 weeks.'),
(14, 4,  '2024-10-21 13:00:00', 45, 'consultation', 'completed', 'Persistent headaches for 2 months',    'Tension-type headache pattern. No red flags. MRI not indicated. Prescribed sumatriptan PRN. Lifestyle advice given.'),
(2,  8,  '2024-10-28 09:00:00', 30, 'checkup',      'completed', 'Routine health check',                 'Healthy 49yo female. BP and cholesterol normal. Pap smear done. Low Vitamin D - advised supplementation.'),
(17, 1,  '2024-11-04 11:30:00', 30, 'follow_up',    'completed', 'Diabetes management review',           'HbA1c 7.2% - slight improvement. Metformin 1000mg BD continues. Weight down 2kg. Good progress.'),
(6,  4,  '2024-11-11 14:00:00', 45, 'consultation', 'completed', 'Numbness and tingling in hands',       'Bilateral carpal tunnel suspected. Nerve conduction study ordered. Splints advised for night.'),
(9,  3,  '2024-11-18 10:00:00', 60, 'consultation', 'completed', 'Lower back pain radiating to left leg', 'Likely L4/L5 disc herniation based on exam. MRI ordered. NSAIDs and physio for now.'),
(15, 2,  '2024-11-25 09:00:00', 45, 'follow_up',    'completed', 'Cardiac follow-up post-angiogram',     'Stress test results reviewed - negative for ischemia. Continue statin and low-dose aspirin. Annual review booked.'),
(10, 6,  '2024-12-02 11:00:00', 30, 'consultation', 'completed', 'Skin rash on forearms',                'Eczema flare. Prescribed triamcinolone cream. Avoid triggers. Emollients twice daily.'),
(13, 1,  '2024-12-09 10:30:00', 30, 'consultation', 'completed', 'Fatigue and weight gain',              'TSH elevated at 6.8. Hypothyroidism. Starting levothyroxine 50mcg. Recheck TFTs in 6 weeks.'),
(19, 3,  '2024-12-16 14:00:00', 45, 'procedure',    'completed', 'Hip replacement surgery follow-up',    'Wound healing well. Good ROM. PT progressing. X-ray - prosthesis well positioned. Review in 3 months.'),
(1,  7,  '2024-12-20 08:00:00', 30, 'emergency',    'completed', 'Severe chest pain',                    'Ruled out ACS - ECG normal, trops negative x2. Likely GERD/esophageal spasm. Referred to gastro.'),
(20, 5,  '2025-01-06 10:00:00', 30, 'consultation', 'completed', 'Recurring stomach aches',              'Diffuse abdominal pain, mild. No organomegaly. Stool sample sent. Likely functional abdominal pain.'),
-- upcoming/scheduled
(3,  11, '2025-02-10 09:00:00', 60, 'procedure',    'scheduled', 'Knee arthroscopy consultation',        NULL),
(5,  2,  '2025-02-14 14:30:00', 45, 'follow_up',    'scheduled', 'Stress echo results review',           NULL),
(8,  1,  '2025-03-22 11:00:00', 30, 'checkup',      'scheduled', 'Annual follow-up',                     NULL),
(12, 5,  '2025-02-05 09:30:00', 30, 'consultation', 'scheduled', 'Growth and development check',         NULL),
(16, 6,  '2025-02-11 15:00:00', 30, 'consultation', 'scheduled', 'Mole check - skin surveillance',       NULL),
-- cancelled / no-show
(7,  3,  '2024-11-05 10:00:00', 30, 'consultation', 'cancelled', 'Knee follow-up',                       NULL),
(18, 8,  '2024-12-12 09:00:00', 30, 'checkup',      'no_show',   'Annual physical',                      NULL);

-- =============================================
-- Diagnoses (for completed appointments)
-- =============================================
INSERT INTO diagnoses (appt_id, icd_code, description, severity, is_chronic) VALUES
(1,  'J06.9',  'Acute upper respiratory infection, unspecified', 'mild', 0),
(2,  'M54.51', 'Vertebrogenic chest pain - musculoskeletal',     'mild', 0),
(3,  'S83.20', 'Medial meniscus tear, right knee',               'moderate', 0),
(4,  'Z00.00', 'General adult medical examination - normal',     'mild', 0),
(5,  'I10',    'Essential hypertension',                         'moderate', 1),
(6,  'H66.90', 'Otitis media, unspecified',                      'mild', 0),
(7,  'L70.0',  'Acne vulgaris',                                  'moderate', 0),
(8,  'G44.20', 'Tension-type headache, unspecified',             'mild', 1),
(9,  'Z00.00', 'Routine general examination - healthy',          'mild', 0),
(10, 'E11.9',  'Type 2 diabetes mellitus, without complications','moderate', 1),
(11, 'G56.00', 'Carpal tunnel syndrome, unspecified',            'moderate', 0),
(12, 'M51.16', 'Intervertebral disc degeneration, lumbar',       'moderate', 0),
(13, 'Z09',    'Cardiac follow-up - no acute pathology',         'mild', 0),
(14, 'L30.9',  'Dermatitis, unspecified - eczema flare',         'mild', 1),
(15, 'E03.9',  'Hypothyroidism, unspecified',                    'moderate', 1),
(16, 'Z96.64', 'Hip joint implant - post-op follow-up',         'mild', 0),
(17, 'K21.0',  'Gastroesophageal reflux disease (GERD)',         'mild', 1),
(18, 'R10.9',  'Unspecified abdominal pain',                     'mild', 0);

-- =============================================
-- Medications
-- =============================================
INSERT INTO medications (name, generic_name, category, unit, requires_prescription) VALUES
('Amoxil',          'Amoxicillin',           'Antibiotic',           'mg', 1),
('Lisinopril',      'Lisinopril',            'ACE Inhibitor',        'mg', 1),
('Metformin',       'Metformin',             'Antidiabetic',         'mg', 1),
('Levothyroxine',   'Levothyroxine Sodium',  'Thyroid hormone',      'mcg', 1),
('Sumatriptan',     'Sumatriptan',           'Triptan/Antimigraine', 'mg', 1),
('Clindamycin',     'Clindamycin',           'Antibiotic',           'mg', 1),
('Triamcinolone',   'Triamcinolone acetonide','Corticosteroid',      'mg', 1),
('Ibuprofen',       'Ibuprofen',             'NSAID',                'mg', 0),
('Pantoprazole',    'Pantoprazole Sodium',   'Proton pump inhibitor','mg', 1),
('Atorvastatin',    'Atorvastatin Calcium',  'Statin',               'mg', 1),
('Adapalene',       'Adapalene',             'Retinoid',             '%',  1),
('Vitamin D3',      'Cholecalciferol',       'Vitamin supplement',   'IU', 0),
('Aspirin 75mg',    'Acetylsalicylic acid',  'Antiplatelet',         'mg', 0),
('Cetirizine',      'Cetirizine HCl',        'Antihistamine',        'mg', 0);

-- =============================================
-- Prescriptions
-- =============================================
INSERT INTO prescriptions (appt_id, med_id, dosage, frequency, duration_days, instructions) VALUES
(1,  8,  '400mg', 'three times daily', 7,   'Take with or after food'),
(2,  8,  '400mg', 'twice daily',       10,  'Take with food. Stop if stomach pain.'),
(5,  2,  '10mg',  'once daily',        90,  'Take in the morning'),
(6,  1,  '500mg', 'three times daily', 7,   'Complete full course'),
(7,  6,  NULL,    'once daily at night', 56, 'Apply thin layer to affected areas'),
(7,  11, NULL,    'once daily at night', 56, 'Apply to clean dry skin, wait 30 min after clindamycin'),
(8,  5,  '50mg',  'as needed',         30,  'Take at onset of headache. Max 2 doses per 24 hours.'),
(10, 3,  '1000mg','twice daily',       90,  'Take with meals to reduce GI side effects'),
(13, 10, '40mg',  'once daily',        365, 'Take at same time each day'),
(13, 13, '75mg',  'once daily',        365, 'Take with food'),
(14, 7,  NULL,    'twice daily',       14,  'Apply to affected area, avoid face and skin folds'),
(15, 4,  '50mcg', 'once daily',        90,  'Take on empty stomach, 30 mins before breakfast'),
(17, 9,  '40mg',  'once daily',        30,  'Take before breakfast'),
(9,  12, '2000IU','once daily',        90,  'Take with a meal containing fat');

-- =============================================
-- Billing
-- =============================================
INSERT INTO billing (patient_id, appt_id, bill_date, consultation_fee, procedure_fee, medication_fee, misc_fee, discount, total_amount, paid_amount, payment_status, payment_method) VALUES
(1,  1,  '2024-09-04', 120.00, 0.00,   15.00, 0.00, 0.00,  135.00, 135.00, 'paid',    'credit_card'),
(5,  2,  '2024-09-10', 250.00, 0.00,   0.00,  30.00, 0.00, 280.00, 280.00, 'paid',    'insurance'),
(3,  3,  '2024-09-15', 220.00, 350.00, 0.00,  0.00,  0.00, 570.00, 570.00, 'paid',    'insurance'),
(8,  4,  '2024-09-22', 120.00, 0.00,   0.00,  0.00,  0.00, 120.00, 120.00, 'paid',    'cash'),
(11, 5,  '2024-10-03', 250.00, 0.00,   0.00,  0.00,  0.00, 250.00, 250.00, 'paid',    'insurance'),
(4,  6,  '2024-10-07', 150.00, 0.00,   12.00, 0.00,  0.00, 162.00, 162.00, 'paid',    'cash'),
(7,  7,  '2024-10-14', 180.00, 0.00,   25.00, 0.00,  0.00, 205.00, 100.00, 'partial', 'credit_card'),  -- partial payment
(14, 8,  '2024-10-21', 230.00, 0.00,   0.00,  0.00,  0.00, 230.00, 230.00, 'paid',    'insurance'),
(2,  9,  '2024-10-28', 110.00, 0.00,   18.00, 0.00,  0.00, 128.00, 128.00, 'paid',    'credit_card'),
(17, 10, '2024-11-04', 120.00, 0.00,   0.00,  0.00,  0.00, 120.00,   0.00, 'pending', NULL),           -- hasn't paid yet
(6,  11, '2024-11-11', 230.00, 120.00, 0.00,  0.00,  0.00, 350.00, 350.00, 'paid',    'insurance'),
(9,  12, '2024-11-18', 220.00, 0.00,   18.00, 0.00,  0.00, 238.00, 238.00, 'paid',    'credit_card'),
(15, 13, '2024-11-25', 250.00, 0.00,   0.00,  0.00,  0.00, 250.00, 250.00, 'paid',    'insurance'),
(10, 14, '2024-12-02', 180.00, 0.00,   22.00, 0.00,  0.00, 202.00, 202.00, 'paid',    'cash'),
(13, 15, '2024-12-09', 120.00, 0.00,   0.00,  0.00,  0.00, 120.00, 120.00, 'paid',    'credit_card'),
(19, 16, '2024-12-16', 220.00, 0.00,   0.00,  40.00, 0.00, 260.00, 260.00, 'paid',    'insurance'),
(1,  17, '2024-12-20', 300.00, 0.00,   0.00,  50.00, 0.00, 350.00, 350.00, 'paid',    'insurance'),
(20, 18, '2025-01-06', 150.00, 0.00,   0.00,  0.00,  0.00, 150.00,  75.00, 'partial', 'cash');

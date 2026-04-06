-- Seed data for banking_system
-- Run schema.sql first

USE banking_system;

INSERT INTO currency VALUES
('USD', 'US Dollar',        '$',  1),
('EUR', 'Euro',             '€',  1),
('GBP', 'British Pound',    '£',  1),
('INR', 'Indian Rupee',     '₹',  1),
('AUD', 'Australian Dollar','A$', 1),
('CAD', 'Canadian Dollar',  'C$', 1);

INSERT INTO country VALUES
('US', 'United States',  '+1'),
('GB', 'United Kingdom', '+44'),
('IN', 'India',          '+91'),
('AU', 'Australia',      '+61'),
('CA', 'Canada',         '+1');

INSERT INTO branch VALUES
(1, 'BR001', 'Manhattan Main Branch',    '100 Wall Street',          'New York',    'NY', 'US', 'James Harrington', '+1-212-555-0101', 1, '2005-03-15'),
(2, 'BR002', 'Brooklyn Downtown',        '450 Flatbush Ave',         'Brooklyn',    'NY', 'US', 'Sandra Owusu',     '+1-718-555-0202', 1, '2008-07-22'),
(3, 'BR003', 'Los Angeles Central',      '1200 Wilshire Blvd',       'Los Angeles', 'CA', 'US', 'Marco Delgado',    '+1-310-555-0303', 1, '2010-01-10'),
(4, 'BR004', 'Chicago Loop',             '55 E Monroe St',           'Chicago',     'IL', 'US', 'Patricia Yuen',    '+1-312-555-0404', 1, '2011-05-30'),
(5, 'BR005', 'Houston Galleria',         '5085 Westheimer Rd',       'Houston',     'TX', 'US', 'David Okonkwo',    '+1-713-555-0505', 1, '2013-09-14');

INSERT INTO account_type VALUES
(1, 'SAVINGS',   'Savings Account',         0.0350, 500.00,   0.00),
(2, 'CHECKING',  'Checking Account',        0.0025, 0.00,    12.00),
(3, 'BUSINESS',  'Business Account',        0.0150, 2000.00, 25.00),
(4, 'FIXED_DEP', 'Fixed Deposit',           0.0650, 1000.00,  0.00),
(5, 'PREMIUM',   'Premium Savings',         0.0450, 10000.00, 0.00);

INSERT INTO transaction_type VALUES
('DEPOSIT',    'Cash or cheque deposit'),
('WITHDRAWAL', 'ATM or branch withdrawal'),
('TRANSFER',   'Account to account transfer'),
('PAYMENT',    'Bill / merchant payment'),
('FEE',        'Bank charges and fees'),
('INTEREST',   'Interest credit'),
('LOAN_EMI',   'Loan EMI deduction'),
('REFUND',     'Merchant refund');

-- Customers
INSERT INTO customer (customer_id, first_name, last_name, date_of_birth, national_id, email, phone, address_line1, city, state, postal_code, country_code, kyc_status, kyc_verified_at, risk_rating, is_active) VALUES
(1,  'Michael',  'Thornton',  '1982-06-14', 'SSN-784-21-9034', 'michael.thornton@email.com',  '+1-917-555-1001', '12 Lexington Ave',      'New York',    'NY', '10001', 'US', 'verified', '2022-01-10 09:00:00', 'low',    1),
(2,  'Priya',    'Nair',      '1990-11-28', 'SSN-456-78-2310', 'priya.nair@webmail.com',       '+1-310-555-1002', '87 Sunset Blvd Apt 4B', 'Los Angeles', 'CA', '90028', 'US', 'verified', '2021-07-15 11:30:00', 'low',    1),
(3,  'Robert',   'Kaminski',  '1975-03-05', 'SSN-123-45-6789', 'rob.kaminski@bizmail.net',     '+1-312-555-1003', '220 N Michigan Ave',    'Chicago',     'IL', '60601', 'US', 'verified', '2020-03-22 14:00:00', 'medium', 1),
(4,  'Aisha',    'Mohammed',  '1988-08-19', 'SSN-321-09-8765', 'aisha.m@fastmail.com',         '+1-713-555-1004', '3301 Kirby Dr',         'Houston',     'TX', '77098', 'US', 'verified', '2022-05-01 10:15:00', 'low',    1),
(5,  'Lucas',    'Ferreira',  '1995-12-02', 'SSN-654-32-1098', 'lucas.f@mailbox.com',          '+1-718-555-1005', '556 Ocean Ave',         'Brooklyn',    'NY', '11226', 'US', 'verified', '2023-01-18 09:45:00', 'low',    1),
(6,  'Jennifer', 'Walsh',     '1979-04-30', 'SSN-789-01-2345', 'jen.walsh@corporate.com',      '+1-212-555-1006', '45 Park Ave',           'New York',    'NY', '10016', 'US', 'verified', '2019-11-05 13:00:00', 'low',    1),
(7,  'David',    'Osei',      '1986-09-17', 'SSN-234-56-7890', 'david.osei@myemail.com',       '+1-310-555-1007', '1100 4th St',           'Los Angeles', 'CA', '90291', 'US', 'verified', '2021-02-28 10:00:00', 'low',    1),
(8,  'Maria',    'Gonzalez',  '1993-01-25', 'SSN-567-89-0123', 'maria.gonzalez@mail.com',      '+1-713-555-1008', '789 Richmond Ave',      'Houston',     'TX', '77007', 'US', 'verified', '2022-08-12 15:30:00', 'low',    1),
(9,  'Kevin',    'Zhao',      '1971-07-08', 'SSN-890-12-3456', 'kevin.zhao@techcorp.com',      '+1-312-555-1009', '400 N Wabash Ave',      'Chicago',     'IL', '60611', 'US', 'verified', '2018-06-20 09:00:00', 'high',   1),
(10, 'Sarah',    'Bennett',   '1997-05-15', 'SSN-111-22-3333', 'sarah.bennett@student.edu',    '+1-917-555-1010', '88 Sullivan St',        'New York',    'NY', '10012', 'US', 'verified', '2023-09-01 11:00:00', 'low',    1),
(11, 'Raj',      'Patel',     '1983-02-14', 'SSN-444-55-6666', 'raj.patel@infotech.in',        '+1-408-555-1011', '2200 El Camino Real',   'San Jose',    'CA', '95130', 'US', 'verified', '2021-04-10 14:45:00', 'low',    1),
(12, 'Natalie',  'Dupont',    '1991-10-03', 'SSN-777-88-9999', 'natalie.dupont@gmail.com',     '+1-718-555-1012', '300 Atlantic Ave',      'Brooklyn',    'NY', '11201', 'US', 'verified', '2022-12-01 10:30:00', 'low',    1);

-- Accounts
INSERT INTO account (account_id, account_number, customer_id, branch_id, type_id, currency_code, balance, available_balance, status, opened_date, last_transaction_at) VALUES
(1,  'ACC0000000001', 1,  1, 1, 'USD', 24500.00, 24500.00, 'active', '2022-01-12', '2026-03-28 14:22:00'),
(2,  'ACC0000000002', 1,  1, 2, 'USD', 8200.00,  8200.00,  'active', '2022-01-12', '2026-03-25 09:10:00'),
(3,  'ACC0000000003', 2,  3, 1, 'USD', 15350.75, 15350.75, 'active', '2021-07-20', '2026-04-01 16:45:00'),
(4,  'ACC0000000004', 3,  4, 3, 'USD', 85000.00, 80000.00, 'active', '2020-03-25', '2026-03-30 11:00:00'),
(5,  'ACC0000000005', 4,  5, 1, 'USD', 6800.50,  6800.50,  'active', '2022-05-05', '2026-04-02 08:30:00'),
(6,  'ACC0000000006', 5,  2, 2, 'USD', 3200.00,  3200.00,  'active', '2023-01-20', '2026-03-29 20:15:00'),
(7,  'ACC0000000007', 6,  1, 5, 'USD', 210000.00,210000.00,'active', '2019-11-10', '2026-04-01 13:00:00'),
(8,  'ACC0000000008', 7,  3, 1, 'USD', 12700.00, 12700.00, 'active', '2021-03-02', '2026-03-27 17:20:00'),
(9,  'ACC0000000009', 8,  5, 1, 'USD', 9100.25,  9100.25,  'active', '2022-08-15', '2026-04-03 10:05:00'),
(10, 'ACC0000000010', 9,  4, 3, 'USD', 320000.00,315000.00,'active', '2018-06-25', '2026-04-04 09:50:00'),
(11, 'ACC0000000011', 10, 1, 1, 'USD', 1850.00,  1850.00,  'active', '2023-09-05', '2026-04-02 21:00:00'),
(12, 'ACC0000000012', 11, 3, 3, 'USD', 55000.00, 55000.00, 'active', '2021-04-15', '2026-03-31 12:30:00'),
(13, 'ACC0000000013', 12, 2, 1, 'USD', 4400.00,  4400.00,  'active', '2022-12-05', '2026-04-01 07:45:00');

-- Sample transactions
INSERT INTO transaction (reference_number, account_id, transaction_type, amount, direction, balance_after, description, channel, status, initiated_at, completed_at) VALUES
('TXN20260101001', 1, 'DEPOSIT',    5000.00, 'credit', 24500.00, 'Salary credit - March 2026',   'online',  'completed', '2026-03-01 09:00:00', '2026-03-01 09:00:05'),
('TXN20260102001', 1, 'WITHDRAWAL', 800.00,  'debit',  23700.00, 'ATM withdrawal Manhattan',      'atm',     'completed', '2026-03-05 14:30:00', '2026-03-05 14:30:02'),
('TXN20260103001', 3, 'PAYMENT',    250.75,  'debit',  15100.00, 'Electricity bill payment',      'mobile',  'completed', '2026-03-10 11:15:00', '2026-03-10 11:15:03'),
('TXN20260104001', 7, 'DEPOSIT',   50000.00, 'credit',210000.00, 'Business revenue deposit',      'branch',  'completed', '2026-03-15 10:00:00', '2026-03-15 10:02:00'),
('TXN20260105001', 4, 'TRANSFER',  10000.00, 'debit',  75000.00, 'Transfer to business partner',  'online',  'completed', '2026-03-18 15:45:00', '2026-03-18 15:45:10'),
('TXN20260106001', 10,'INTEREST',   1066.67, 'credit',321066.67,'Monthly interest credit',        'api',     'completed', '2026-03-31 23:59:00', '2026-03-31 23:59:05'),
('TXN20260107001', 11,'DEPOSIT',    1500.00, 'credit',  1850.00, 'Freelance payment received',    'mobile',  'completed', '2026-04-02 20:55:00', '2026-04-02 20:55:02'),
('TXN20260108001', 5, 'PAYMENT',     120.50, 'debit',   6680.00, 'Netflix subscription auto-pay', 'api',     'completed', '2026-04-01 08:00:00', '2026-04-01 08:00:01'),
('TXN20260109001', 6, 'DEPOSIT',    2000.00, 'credit',  3200.00, 'Cash deposit at branch',        'branch',  'completed', '2026-03-29 15:00:00', '2026-03-29 15:05:00'),
('TXN20260110001', 9, 'WITHDRAWAL',  500.00, 'debit',   8600.25, 'ATM withdrawal Houston',        'atm',     'completed', '2026-04-03 10:00:00', '2026-04-03 10:00:03');

-- Loan products
INSERT INTO loan_product VALUES
(1, 'Personal Quick Loan',     'personal',  5000.00,  50000.00,  12,  60, 0.1099, 0.0150, 1),
(2, 'Home Mortgage',           'home',     100000.00,2000000.00, 120, 360, 0.0685, 0.0050, 1),
(3, 'Auto Finance',            'auto',      10000.00,  100000.00, 24,  84, 0.0799, 0.0100, 1),
(4, 'SME Business Loan',       'business',  25000.00,  500000.00, 12,  60, 0.1150, 0.0200, 1),
(5, 'Education Loan',          'education',  5000.00,  100000.00, 24, 120, 0.0750, 0.0000, 1);

-- Loans
INSERT INTO loan (loan_id, loan_number, customer_id, product_id, branch_id, principal_amount, interest_rate, tenure_months, emi_amount, disbursed_amount, outstanding_balance, status, application_date, approval_date, disbursement_date, maturity_date, next_due_date, days_past_due) VALUES
(1, 'LN2024010001', 1, 1, 1, 20000.00, 0.1099, 36, 653.13, 20000.00, 14250.00, 'active',    '2024-01-05', '2024-01-08', '2024-01-10', '2027-01-10', '2026-04-10', 0),
(2, 'LN2023050002', 3, 2, 4, 450000.00, 0.0685, 240, 3440.50, 450000.00, 412000.00, 'active', '2023-04-20', '2023-05-02', '2023-05-15', '2043-05-15', '2026-04-15', 0),
(3, 'LN2024060003', 7, 3, 3, 35000.00, 0.0799, 60, 709.92, 35000.00, 28800.00, 'active',    '2024-05-28', '2024-06-01', '2024-06-05', '2029-06-05', '2026-04-05', 12),
(4, 'LN2025030004', 5, 1, 2, 15000.00, 0.1099, 24, 699.17, 15000.00, 12600.00, 'active',    '2025-02-18', '2025-02-25', '2025-03-01', '2027-03-01', '2026-04-01', 5),
(5, 'LN2022080005', 9, 4, 4, 200000.00, 0.1150, 60, 4347.08, 200000.00, 89000.00, 'active',  '2022-07-15', '2022-07-28', '2022-08-01', '2027-08-01', '2026-04-01', 0);

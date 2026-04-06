-- ERP System - Seed Data
USE erp_system;

INSERT INTO company VALUES (1, 'Nexus Manufacturing Inc.', 'EIN-45-6789012', '500 Industrial Pkwy, Detroit, MI 48201', 'USD', 1);

INSERT INTO unit_of_measure VALUES
('EA',  'Each'),
('KG',  'Kilogram'),
('LTR', 'Litre'),
('MTR', 'Metre'),
('BOX', 'Box'),
('PCS', 'Pieces'),
('SET', 'Set');

INSERT INTO department VALUES
(1, 1, 'EXEC',  'Executive',            NULL, 'CC-001', 1),
(2, 1, 'FIN',   'Finance',              1,    'CC-002', 1),
(3, 1, 'HR',    'Human Resources',      1,    'CC-003', 1),
(4, 1, 'OPS',   'Operations',           1,    'CC-004', 1),
(5, 1, 'SALES', 'Sales & Marketing',    1,    'CC-005', 1),
(6, 1, 'IT',    'Information Technology',1,   'CC-006', 1),
(7, 1, 'PROC',  'Procurement',          4,    'CC-007', 1),
(8, 1, 'WH',    'Warehouse & Logistics',4,    'CC-008', 1);

INSERT INTO employee (emp_id, emp_code, company_id, dept_id, first_name, last_name, job_title, employment_type, manager_id, hire_date, base_salary, email, is_active) VALUES
(1,  'EMP001', 1, 1, 'Richard',  'Holbrook',  'CEO',                    'full_time', NULL, '2010-01-15', 250000.00, 'r.holbrook@nexusmfg.com',   1),
(2,  'EMP002', 1, 2, 'Linda',    'Yamamoto',  'CFO',                    'full_time', 1,    '2012-03-20', 185000.00, 'l.yamamoto@nexusmfg.com',   1),
(3,  'EMP003', 1, 3, 'James',    'Okafor',    'HR Director',            'full_time', 1,    '2013-07-01', 130000.00, 'j.okafor@nexusmfg.com',     1),
(4,  'EMP004', 1, 4, 'Susan',    'Mehta',     'VP Operations',          'full_time', 1,    '2014-05-15', 165000.00, 's.mehta@nexusmfg.com',      1),
(5,  'EMP005', 1, 5, 'Carlos',   'Rivera',    'Sales Director',         'full_time', 1,    '2015-02-28', 140000.00, 'c.rivera@nexusmfg.com',     1),
(6,  'EMP006', 1, 6, 'Amy',      'Chen',      'IT Manager',             'full_time', 1,    '2016-11-01', 125000.00, 'a.chen@nexusmfg.com',       1),
(7,  'EMP007', 1, 7, 'Marcus',   'Johnson',   'Procurement Manager',    'full_time', 4,    '2017-04-10', 95000.00,  'm.johnson@nexusmfg.com',    1),
(8,  'EMP008', 1, 8, 'Priya',    'Shah',      'Warehouse Manager',      'full_time', 4,    '2017-09-05', 88000.00,  'p.shah@nexusmfg.com',       1),
(9,  'EMP009', 1, 5, 'Tom',      'Bradley',   'Senior Sales Rep',       'full_time', 5,    '2018-06-15', 72000.00,  't.bradley@nexusmfg.com',    1),
(10, 'EMP010', 1, 5, 'Fatima',   'Al-Hassan', 'Sales Rep',              'full_time', 5,    '2020-01-06', 62000.00,  'f.alhassan@nexusmfg.com',   1),
(11, 'EMP011', 1, 2, 'Nathan',   'Pierce',    'Senior Accountant',      'full_time', 2,    '2019-03-18', 78000.00,  'n.pierce@nexusmfg.com',     1),
(12, 'EMP012', 1, 7, 'Grace',    'Kim',       'Procurement Specialist', 'full_time', 7,    '2021-08-23', 65000.00,  'g.kim@nexusmfg.com',        1);

INSERT INTO warehouse VALUES
(1, 'WH-DET', 'Detroit Main Warehouse', 1, '500 Industrial Pkwy', 'Detroit',     'USA', 1),
(2, 'WH-CHI', 'Chicago Distribution',  1, '200 Logistics Ave',   'Chicago',     'USA', 1),
(3, 'WH-LA',  'Los Angeles West',       1, '1400 Harbor Blvd',   'Long Beach',  'USA', 1);

INSERT INTO product_category VALUES
(1, 'Raw Materials',     NULL),
(2, 'Components',        NULL),
(3, 'Finished Goods',    NULL),
(4, 'Metals',            1),
(5, 'Chemicals',         1),
(6, 'Electronic Parts',  2),
(7, 'Mechanical Parts',  2),
(8, 'Consumer Products', 3),
(9, 'Industrial Products',3);

INSERT INTO product (product_id, sku, product_name, category_id, uom_code, standard_cost, list_price, is_purchasable, is_sellable) VALUES
(1,  'RM-STL-001', 'Steel Sheet 2mm',          4, 'KG',  0.85,   0.00,  1, 0),
(2,  'RM-ALU-001', 'Aluminum Rod 10mm',         4, 'MTR', 3.20,   0.00,  1, 0),
(3,  'RM-PVC-001', 'PVC Granules',              5, 'KG',  1.50,   0.00,  1, 0),
(4,  'CP-MCU-001', 'Microcontroller ATmega328', 6, 'EA',  4.75,   0.00,  1, 0),
(5,  'CP-CAP-001', 'Capacitor 100uF 50V',       6, 'PCS', 0.15,   0.00,  1, 0),
(6,  'CP-BRG-001', 'Ball Bearing 6205',         7, 'EA',  8.40,   0.00,  1, 0),
(7,  'CP-MTR-001', 'DC Motor 12V 100W',         7, 'EA',  45.00,  0.00,  1, 0),
(8,  'FG-RBT-001', 'Industrial Robot Arm R100', 9, 'EA',  12500.00,18999.00, 0, 1),
(9,  'FG-CNV-001', 'Conveyor Unit 3m',          9, 'EA',  4200.00, 6499.00,  0, 1),
(10, 'FG-PMP-001', 'Industrial Pump P200',      9, 'EA',  1800.00, 2799.00,  0, 1),
(11, 'FG-SEN-001', 'Temperature Sensor Kit',    8, 'SET', 125.00,  189.00,   0, 1),
(12, 'FG-CTR-001', 'PLC Controller Unit',       9, 'EA',  3200.00, 4899.00,  0, 1);

INSERT INTO inventory (product_id, warehouse_id, qty_on_hand, qty_reserved, reorder_point, reorder_qty) VALUES
(1,  1, 15000.000, 2000.000, 5000.000, 10000.000),
(2,  1, 8500.000,  500.000,  2000.000, 5000.000),
(3,  1, 22000.000, 1000.000, 8000.000, 15000.000),
(4,  1, 3200.000,  400.000,  1000.000, 2000.000),
(5,  1, 85000.000, 5000.000, 20000.000,50000.000),
(6,  1, 1200.000,  150.000,  500.000,  1000.000),
(7,  1, 320.000,   45.000,   100.000,  200.000),
(8,  1, 18.000,    5.000,    5.000,    10.000),
(8,  2, 12.000,    3.000,    3.000,    8.000),
(9,  1, 25.000,    8.000,    5.000,    15.000),
(10, 1, 42.000,    10.000,   10.000,   20.000),
(10, 3, 18.000,    4.000,    5.000,    10.000),
(11, 1, 156.000,   20.000,   50.000,   100.000),
(12, 1, 31.000,    7.000,    10.000,   15.000);

INSERT INTO vendor VALUES
(1, 'VND001', 'SteelCore Supply Co.',      'Rick Adams',      'r.adams@steelcore.com',    '+1-313-555-2001', '100 Steel Way, Pittsburgh, PA', 'USA', 30,  'USD', 'EIN-12-3456789', 5, 1),
(2, 'VND002', 'AlphaElectronics Ltd.',     'Mei Tanaka',       'mei@alphaelec.com',        '+81-3-555-2002',  '5-1 Akihabara, Tokyo', 'Japan',          45,  'USD', 'JP-88765432', 4, 1),
(3, 'VND003', 'Global Polymers GmbH',      'Klaus Weber',      'k.weber@globalpolymers.de','+49-89-555-2003', 'Industriestr. 12, Munich', 'Germany',       60,  'EUR', 'DE-123456789', 4, 1),
(4, 'VND004', 'PrecisionParts Inc.',       'Sandra Lee',       's.lee@precisionparts.com', '+1-734-555-2004', '88 Auto Blvd, Dearborn, MI', 'USA',          30,  'USD', 'EIN-98-7654321', 5, 1),
(5, 'VND005', 'Midwest Metal Works',       'Bob Kowalski',     'b.kowalski@mmw.com',       '+1-616-555-2005', '44 Factory Rd, Grand Rapids, MI', 'USA',     30,  'USD', 'EIN-55-1234567', 3, 1);

INSERT INTO customer (customer_id, customer_code, company_name, contact_name, email, phone, billing_address, country, credit_limit, payment_terms) VALUES
(1, 'CUS001', 'AutoDrive Manufacturing',    'Paul Stanton',   'p.stanton@autodrive.com',   '+1-248-555-3001', '200 Assembly Dr, Warren, MI',      'USA', 500000.00, 30),
(2, 'CUS002', 'RoboTech Solutions',         'Yuki Nakamura',  'y.nakamura@robotech.jp',    '+81-6-555-3002',  '3-5 Namba, Osaka',                 'JPN', 250000.00, 60),
(3, 'CUS003', 'Atlas Logistics Group',      'Emma Fischer',   'e.fischer@atlaslogistics.de','+49-30-555-3003','Berliner Str. 77, Berlin',         'DEU', 180000.00, 45),
(4, 'CUS004', 'Pacific Industrial Corp.',   'Chen Wei',       'c.wei@pacificindustrial.cn','+86-21-555-3004', 'Pudong District, Shanghai',        'CHN', 320000.00, 30),
(5, 'CUS005', 'Great Lakes Automation',     'Mike Daniels',   'm.daniels@gla.com',         '+1-440-555-3005', '900 Industrial Way, Cleveland, OH','USA', 150000.00, 30);

INSERT INTO purchase_order (po_id, po_number, vendor_id, company_id, warehouse_id, ordered_by, status, order_date, expected_date, received_date, currency_code, subtotal, tax_amount, total_amount) VALUES
(1, 'PO-2026-0001', 1, 1, 1, 7, 'received', '2026-01-05', '2026-01-20', '2026-01-19', 'USD', 42500.00, 3400.00, 45900.00),
(2, 'PO-2026-0002', 2, 1, 1, 7, 'received', '2026-01-12', '2026-02-05', '2026-02-04', 'USD', 19200.00, 1536.00, 20736.00),
(3, 'PO-2026-0003', 4, 1, 1, 7, 'approved', '2026-02-20', '2026-03-15', NULL,         'USD', 33600.00, 2688.00, 36288.00),
(4, 'PO-2026-0004', 1, 1, 1, 12,'submitted','2026-03-10', '2026-03-30', NULL,         'USD', 17000.00, 1360.00, 18360.00),
(5, 'PO-2026-0005', 5, 1, 2, 7, 'sent',     '2026-03-22', '2026-04-15', NULL,         'USD', 8500.00,  680.00,  9180.00);

INSERT INTO po_line_item (po_id, product_id, qty_ordered, qty_received, unit_price, tax_rate, line_total) VALUES
(1, 1, 50000.000, 50000.000, 0.8500, 0.08, 42500.00),
(2, 4,  4000.000,  4000.000, 4.8000, 0.08, 19200.00),
(3, 6,  2000.000,     0.000, 8.4000, 0.08, 16800.00),
(3, 7,   400.000,     0.000,42.0000, 0.08, 16800.00),
(4, 1, 20000.000,     0.000, 0.8500, 0.08, 17000.00),
(5, 5, 50000.000,     0.000, 0.1700, 0.08,  8500.00);

INSERT INTO sales_order (so_id, so_number, customer_id, company_id, warehouse_id, sales_rep_id, status, order_date, promised_date, shipped_date, currency_code, subtotal, discount_amount, tax_amount, shipping_cost, total_amount) VALUES
(1, 'SO-2026-0001', 1, 1, 1, 9,  'delivered', '2026-01-10', '2026-01-25', '2026-01-24', 'USD', 94995.00, 5000.00, 7199.60, 1500.00,  98694.60),
(2, 'SO-2026-0002', 2, 1, 1, 10, 'shipped',   '2026-02-01', '2026-02-28', '2026-02-27', 'USD', 37998.00, 2000.00, 2879.84, 800.00,   39677.84),
(3, 'SO-2026-0003', 3, 1, 2, 9,  'confirmed', '2026-03-05', '2026-03-30', NULL,         'EUR', 32490.00, 0.00,    2599.20, 1200.00,  36289.20),
(4, 'SO-2026-0004', 5, 1, 1, 10, 'picking',   '2026-03-18', '2026-04-05', NULL,         'USD', 56889.00, 3000.00, 4311.12, 0.00,     58200.12),
(5, 'SO-2026-0005', 4, 1, 3, 9,  'draft',     '2026-04-01', '2026-04-30', NULL,         'USD', 131993.00,10000.00,9759.44, 2000.00, 133752.44);

INSERT INTO so_line_item (so_id, product_id, qty_ordered, qty_shipped, unit_price, discount_pct, tax_rate, line_total) VALUES
(1, 8, 5.000, 5.000, 18999.00, 0.05, 0.08, 90245.25),
(1, 11, 25.000, 25.000, 189.00, 0.00, 0.08, 4725.00),
(2, 9, 5.000, 5.000, 6499.00, 0.05, 0.08, 30870.25),
(2, 11, 40.000, 40.000, 189.00, 0.00, 0.08, 7560.00),
(3, 10, 10.000, 0.000, 2799.00, 0.00, 0.08, 27990.00),
(3, 12, 1.000, 0.000, 4899.00, 0.00, 0.08, 4899.00),
(4, 8, 3.000, 0.000, 18999.00, 0.05, 0.08, 54147.15),
(4, 11, 15.000, 0.000, 189.00, 0.00, 0.08, 2835.00),
(5, 8, 7.000, 0.000, 18999.00, 0.05, 0.08, 126343.65),
(5, 10, 2.000, 0.000, 2799.00, 0.00, 0.08, 5598.00);

INSERT INTO gl_account (account_id, account_code, account_name, account_type, parent_id) VALUES
(1,  '1000', 'Assets',               'asset',     NULL),
(2,  '1100', 'Current Assets',       'asset',     1),
(3,  '1110', 'Cash & Bank',          'asset',     2),
(4,  '1120', 'Accounts Receivable',  'asset',     2),
(5,  '1130', 'Inventory',            'asset',     2),
(6,  '2000', 'Liabilities',          'liability', NULL),
(7,  '2100', 'Current Liabilities',  'liability', 6),
(8,  '2110', 'Accounts Payable',     'liability', 7),
(9,  '3000', 'Equity',               'equity',    NULL),
(10, '3100', 'Retained Earnings',    'equity',    9),
(11, '4000', 'Revenue',              'revenue',   NULL),
(12, '4100', 'Sales Revenue',        'revenue',   11),
(13, '5000', 'Cost of Goods Sold',   'expense',   NULL),
(14, '6000', 'Operating Expenses',   'expense',   NULL),
(15, '6100', 'Salaries & Wages',     'expense',   14),
(16, '6200', 'Rent & Utilities',     'expense',   14),
(17, '6300', 'Depreciation',         'expense',   14);

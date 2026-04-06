-- Logistics & SCM Seed Data
USE logistics_scm;

INSERT INTO country VALUES
('US','United States','North America'),
('CN','China','Asia'),
('DE','Germany','Europe'),
('SG','Singapore','Asia'),
('GB','United Kingdom','Europe'),
('JP','Japan','Asia'),
('IN','India','Asia'),
('NL','Netherlands','Europe'),
('AU','Australia','Oceania'),
('AE','United Arab Emirates','Middle East');

INSERT INTO carrier VALUES
(1, 'FEDEX',  'FedEx',              'courier',    'FDXE', NULL,  'fedex.com',   4.60, 1),
(2, 'UPS',    'UPS',                'courier',    'UPSN', NULL,  'ups.com',     4.50, 1),
(3, 'MAERSK', 'Maersk Line',        'ocean',      'MAEU', NULL,  'maersk.com',  4.20, 1),
(4, 'DHL',    'DHL Express',        'courier',    'DHLX', NULL,  'dhl.com',     4.55, 1),
(5, 'EMIRAT', 'Emirates SkyCargo',  'air',        NULL,   'EK',  'emirates.com',4.30, 1),
(6, 'DBSCHR', 'DB Schenker',        'multimodal', 'DBSC', NULL,  'dbschenker.com',4.10,1),
(7, 'PANASN', 'Panasonic Logistics','road',       'PNLG', NULL,  NULL,          3.80, 1),
(8, 'CMASGM', 'CMA CGM',            'ocean',      'CMDU', NULL,  'cmacgm.com',  4.00, 1);

INSERT INTO location VALUES
(1,  'WH-US-NJ',  'Newark NJ Warehouse',        'warehouse',          '100 Port Ave',              'Newark',       'NJ', 'US', 40.735657, -74.172367, 'Tom Bradley',     '+1-973-555-0101', 1),
(2,  'WH-US-CA',  'Los Angeles DC',             'distribution_center', '2200 Alameda St',           'Los Angeles',  'CA', 'US', 33.943,    -118.248,   'Maria Reyes',     '+1-323-555-0102', 1),
(3,  'PORT-CN-SH','Port of Shanghai',            'port',               'Pudong New Area',            'Shanghai',     NULL, 'CN', 31.372,    121.497,    NULL,              NULL,              1),
(4,  'PORT-SG',   'Port of Singapore',           'port',               '1 Maritime Square',          'Singapore',    NULL, 'SG', 1.264,     103.820,    NULL,              NULL,              1),
(5,  'WH-DE-FRA', 'Frankfurt Warehouse',         'warehouse',          'Industriepark Hoechst',      'Frankfurt',    NULL, 'DE', 50.070,    8.653,      'Hans Mueller',    '+49-69-555-0105', 1),
(6,  'APT-US-JFK','JFK International Airport',   'airport',            'Queens NY',                  'New York',     'NY', 'US', 40.641,    -73.778,    NULL,              NULL,              1),
(7,  'APT-AE-DXB','Dubai International Airport', 'airport',            'Airport Road',               'Dubai',        NULL, 'AE', 25.252,    55.364,     NULL,              NULL,              1),
(8,  'WH-SG-JTBS','Singapore Jurong DC',         'distribution_center','18 Jurong Gateway Rd',       'Singapore',    NULL, 'SG', 1.333,     103.743,    'Li Xiao',         '+65-6555-0108',   1),
(9,  'PORT-NL-RT', 'Port of Rotterdam',           'port',               'Maasvlakte 2',               'Rotterdam',    NULL, 'NL', 51.950,    4.050,      NULL,              NULL,              1),
(10, 'WH-IN-MUM', 'Mumbai Warehouse',            'warehouse',          'JNPT Road, Nhava Sheva',     'Mumbai',       NULL, 'IN', 18.950,    72.950,     'Suresh Patel',    '+91-22-555-0110', 1),
(11, 'CUST-AUTO1','AutoDrive Manufacturing',      'customer',           '200 Assembly Dr, Warren',    'Warren',       'MI', 'US', 42.511,    -83.028,    'Paul Stanton',    '+1-586-555-0111', 1),
(12, 'CUST-ROBO1','RoboTech Solutions Osaka',     'customer',           '3-5 Namba, Osaka',           'Osaka',        NULL, 'JP', 34.666,    135.500,    'Yuki Nakamura',   '+81-6-555-0112',  1);

INSERT INTO product_category VALUES
(1, 'Electronics',        NULL),
(2, 'Automotive Parts',   NULL),
(3, 'Industrial Machinery',NULL),
(4, 'Consumer Goods',     NULL),
(5, 'Chemicals',          'Class 3'),
(6, 'Pharmaceuticals',    NULL),
(7, 'Food & Beverage',    NULL),
(8, 'Textiles',           NULL);

INSERT INTO product (product_id, sku, product_name, category_id, weight_kg, length_cm, width_cm, height_cm, is_hazmat, requires_cold_chain, unit_value, hs_code) VALUES
(1,  'EL-MCB-4G',    '4G LTE Module Board',          1,  0.120, 8.0,  6.0,  2.0,  0, 0, 45.00,   '8517.62'),
(2,  'AU-BRG-6205',  'Ball Bearing 6205',             2,  0.095, 5.0,  5.0,  2.0,  0, 0, 8.40,    '8482.10'),
(3,  'IM-ROBOT-R100','Industrial Robot Arm R100',     3,  285.0, 180.0,90.0, 120.0,0, 0, 12500.00,'8428.33'),
(4,  'CG-HEADPH-BT', 'Wireless Headphones BT5',       4,  0.280, 22.0, 18.0, 8.0,  0, 0, 89.00,   '8518.30'),
(5,  'EL-PCBA-V2',   'PCBA Control Board V2',         1,  0.095, 15.0, 12.0, 2.0,  0, 0, 120.00,  '8534.00'),
(6,  'PH-VIAL-50ML', 'Pharmaceutical Vial 50ml',      6,  0.065, 4.0,  4.0,  10.0, 0, 1, 35.00,   '3004.90'),
(7,  'AU-ECU-V3',    'Engine Control Unit V3',        2,  0.450, 20.0, 15.0, 6.0,  0, 0, 380.00,  '8537.10'),
(8,  'CG-SNEAKR-UK8','Running Shoes UK8',             4,  0.700, 32.0, 20.0, 14.0, 0, 0, 55.00,   '6404.11'),
(9,  'EL-SRV-2U',    'Server Rack Unit 2U',           1,  12.500,44.0, 48.0, 8.8,  0, 0, 2200.00, '8471.50'),
(10, 'IM-PUMP-P200', 'Industrial Pump P200',          3,  48.000,60.0, 40.0, 50.0, 0, 0, 1800.00, '8413.70');

INSERT INTO warehouse_inventory (product_id, location_id, zone, qty_on_hand, qty_allocated, unit_cost) VALUES
(1,  1, 'A1', 8500,  200,  40.00),
(2,  1, 'B3', 12000, 500,   7.50),
(4,  1, 'A2', 3200,  150,  75.00),
(5,  1, 'A1', 4500,  800, 100.00),
(7,  1, 'B1', 620,   45,  330.00),
(8,  1, 'C2', 9800,  0,    45.00),
(9,  1, 'A3', 85,    12, 1900.00),
(3,  5, 'D1', 8,     2, 11000.00),
(10, 5, 'D2', 24,    5,  1600.00),
(6,  8, 'E1', 15000, 200,  28.00),
(1,  8, 'A1', 5200,  100,  40.00),
(4,  8, 'A2', 1800,  80,   75.00);

INSERT INTO shipment (shipment_id, shipment_number, shipment_type, carrier_id, vehicle_id, origin_location_id, dest_location_id, status, priority, tracking_number, total_weight_kg, total_pieces, incoterm, declared_value, freight_cost, scheduled_pickup, actual_pickup, estimated_delivery, actual_delivery) VALUES
(1,  'SHP-2026-0001', 'outbound', 4, NULL, 1, 5,  'delivered',  'standard', 'DHLX5830291847US', 420.500, 500,  'DAP', 42000.00, 3200.00, '2026-02-10 08:00:00', '2026-02-10 09:15:00', '2026-02-17 17:00:00', '2026-02-17 14:30:00'),
(2,  'SHP-2026-0002', 'inbound',  3, NULL, 3, 1,  'delivered',  'economy',  'MAEU4829301029',   18500.000, 2,  'FOB', 25000.00, 4800.00, '2026-01-20 00:00:00', '2026-01-22 06:00:00', '2026-02-20 12:00:00', '2026-02-19 10:00:00'),
(3,  'SHP-2026-0003', 'outbound', 5, NULL, 6, 7,  'delivered',  'express',  'EK9820374651',     1250.000, 8,   'CIF', 100000.00,12500.00,'2026-02-25 12:00:00', '2026-02-25 14:00:00', '2026-02-27 08:00:00', '2026-02-27 07:45:00'),
(4,  'SHP-2026-0004', 'outbound', 1, NULL, 1, 11, 'delivered',  'overnight','FDXE7293048561',   95.200, 120,  'DAP', 15240.00, 890.00,  '2026-03-05 10:00:00', '2026-03-05 11:00:00', '2026-03-06 12:00:00', '2026-03-06 10:30:00'),
(5,  'SHP-2026-0005', 'inbound',  8, NULL, 4, 1,  'in_transit', 'economy',  'CMDU3840192837',   32000.000, 1,  'FOB', 18000.00, 3100.00, '2026-03-15 00:00:00', '2026-03-18 08:00:00', '2026-04-18 12:00:00', NULL),
(6,  'SHP-2026-0006', 'outbound', 4, NULL, 5, 7,  'in_transit', 'standard', 'DHLX6740293018DE', 3800.000, 24, 'DAP', 88800.00, 4200.00, '2026-04-01 08:00:00', '2026-04-01 09:30:00', '2026-04-10 17:00:00', NULL),
(7,  'SHP-2026-0007', 'transfer', 2, NULL, 1, 2,  'delivered',  'standard', 'UPSN1029384756US', 1240.000, 80, 'DAP', 93600.00, 1100.00, '2026-03-20 06:00:00', '2026-03-20 07:00:00', '2026-03-22 17:00:00', '2026-03-22 15:45:00'),
(8,  'SHP-2026-0008', 'outbound', 6, NULL, 8, 9,  'delivered',  'standard', 'DBSC8273645019',   5600.000, 3,  'CIF', 54000.00, 6800.00, '2026-02-28 00:00:00', '2026-03-01 06:00:00', '2026-03-12 12:00:00', '2026-03-12 09:00:00'),
(9,  'SHP-2026-0009', 'inbound',  4, NULL, 10,1,  'pending',    'standard', 'DHLX7849201938IN', 680.000, 200, 'FOB', 23800.00, 1800.00, '2026-04-10 08:00:00', NULL, '2026-04-22 17:00:00', NULL),
(10, 'SHP-2026-0010', 'outbound', 1, NULL, 6, 12, 'picked_up',  'express',  'FDXE8394028561',   285.000, 1,   'DAP', 12500.00, 2400.00, '2026-04-05 08:00:00', '2026-04-05 09:45:00', '2026-04-08 14:00:00', NULL);

INSERT INTO shipment_item (shipment_id, product_id, qty, weight_kg, unit_value, hs_code) VALUES
(1,  5, 500, 47.500,  120.00, '8534.00'),
(2,  2, 15000, 1425.000, 8.40, '8482.10'),
(2,  1, 8000, 960.000,  45.00, '8517.62'),
(3,  3, 8, 2280.000, 12500.00, '8428.33'),
(4,  7, 120, 54.000,  380.00, '8537.10'),
(4,  1, 120, 14.400,   45.00, '8517.62'),
(5,  8, 12000, 8400.000, 55.00, '6404.11'),
(6,  3, 24, 6840.000, 12500.00, '8428.33'),
(7,  4, 500, 140.000,  89.00, '8518.30'),
(7,  9, 85, 1062.500, 2200.00, '8471.50'),
(8,  10, 3, 144.000, 1800.00, '8413.70'),
(9,  5, 2000, 190.000, 120.00, '8534.00'),
(10, 3, 1, 285.000, 12500.00, '8428.33');

INSERT INTO shipment_event (shipment_id, event_type, event_status, location_id, event_time, source) VALUES
(1, 'pickup',          'Shipment picked up',               1,    '2026-02-10 09:15:00', 'carrier_api'),
(1, 'departure',       'Departed origin facility',         1,    '2026-02-10 18:00:00', 'carrier_api'),
(1, 'in_transit',      'In transit to destination',        NULL, '2026-02-12 10:00:00', 'carrier_api'),
(1, 'arrival',         'Arrived at destination hub',       5,    '2026-02-16 08:00:00', 'carrier_api'),
(1, 'delivered',       'Delivered - signed by H.Mueller',  5,    '2026-02-17 14:30:00', 'carrier_api'),
(3, 'pickup',          'Shipment picked up at JFK',        6,    '2026-02-25 14:00:00', 'carrier_api'),
(3, 'departure',       'Flight EK201 departed JFK',        6,    '2026-02-25 23:55:00', 'carrier_api'),
(3, 'transit_hub',     'Transit through Dubai DXB',        7,    '2026-02-26 18:30:00', 'carrier_api'),
(3, 'arrival',         'Arrived Singapore Changi',         NULL, '2026-02-27 05:00:00', 'carrier_api'),
(3, 'delivered',       'Delivered to RoboTech Osaka',      12,   '2026-02-27 07:45:00', 'carrier_api'),
(10,'pickup',          'Picked up at Newark WH',           1,    '2026-04-05 09:45:00', 'carrier_api'),
(10,'departure',       'Departed Newark facility',         1,    '2026-04-05 16:00:00', 'carrier_api'),
(10,'in_transit',      'In transit to Frankfurt hub',      NULL, '2026-04-06 08:00:00', 'carrier_api');

INSERT INTO customs_declaration (shipment_id, declaration_number, declaration_type, country_code, status, submitted_at, cleared_at, total_declared_value, duty_amount, tax_amount) VALUES
(1, 'DE-EXP-2026-00847', 'import',  'DE', 'cleared', '2026-02-14 10:00:00', '2026-02-16 07:00:00', 42000.00, 1680.00, 7980.00),
(3, 'SG-IMP-2026-01203', 'import',  'SG', 'cleared', '2026-02-26 10:00:00', '2026-02-27 04:30:00', 100000.00, 0.00,   9000.00),
(6, 'AE-IMP-2026-00392', 'import',  'AE', 'submitted','2026-04-02 08:00:00', NULL,                  88800.00, 4440.00, 0.00),
(8, 'NL-IMP-2026-00561', 'import',  'NL', 'cleared', '2026-03-05 09:00:00', '2026-03-08 14:00:00', 54000.00, 2700.00, 10260.00);

INSERT INTO trade_lane (origin_country, dest_country, carrier_id, transit_time_days, frequency) VALUES
('US','DE', 4, 5,  'daily'),
('CN','US', 3, 28, 'weekly'),
('US','AE', 5, 2,  'daily'),
('SG','JP', 5, 1,  'daily'),
('DE','NL', 6, 1,  'Mon-Fri'),
('IN','US', 4, 4,  'daily'),
('US','US', 1, 1,  'daily'),
('CN','SG', 8, 14, 'twice weekly');

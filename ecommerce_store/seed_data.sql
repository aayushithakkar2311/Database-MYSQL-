USE ecommerce_db;

-- Categories (with a couple sub-categories)
INSERT INTO categories (name, slug, parent_id, description) VALUES
('Electronics',       'electronics',        NULL, 'Gadgets, devices, and accessories'),
('Clothing',          'clothing',           NULL, 'Apparel for men, women, and children'),
('Books',             'books',              NULL, 'Physical and related media'),
('Home & Kitchen',    'home-kitchen',       NULL, 'Furniture, appliances, cookware'),
('Sports & Outdoors', 'sports-outdoors',    NULL, 'Fitness equipment and outdoor gear'),
('Laptops',           'laptops',            1,    'Notebook computers'),
('Smartphones',       'smartphones',        1,    'Mobile phones'),
('Audio',             'audio',              1,    'Headphones, speakers, earbuds'),
("Men's Clothing",    'mens-clothing',      2,    NULL),
("Women's Clothing",  'womens-clothing',    2,    NULL);

-- Products
INSERT INTO products (sku, name, category_id, description, price, cost_price, stock_qty, weight_kg) VALUES
('SKU-LPT-001', 'Lenovo ThinkPad E15',            6, '15.6" Full HD laptop, Intel Core i5, 8GB RAM, 256GB SSD', 749.99,  520.00, 23, 1.86),
('SKU-LPT-002', 'Apple MacBook Air M2',            6, '13.6" Liquid Retina display, M2 chip, 8GB RAM, 256GB', 1099.00, 750.00,  15, 1.24),
('SKU-LPT-003', 'Dell Inspiron 15',                6, '15.6" FHD, AMD Ryzen 5, 16GB RAM, 512GB SSD', 649.00,  430.00,  18, 1.75),
('SKU-SPH-001', 'Samsung Galaxy A54',              7, '6.4" Super AMOLED, 128GB storage, 5G capable', 449.00,  290.00,  40, 0.20),
('SKU-SPH-002', 'Apple iPhone 15',                 7, '6.1" Super Retina XDR, 128GB, USB-C connector', 799.00,  560.00,  28, 0.17),
('SKU-SPH-003', 'Google Pixel 8a',                 7, '6.1" OLED display, 128GB, Google Tensor G3 chip', 499.00,  320.00,  35, 0.19),
('SKU-AUD-001', 'Sony WH-1000XM5 Headphones',      8, 'Industry-leading noise cancellation, 30hr battery', 349.00,  210.00,  50, 0.25),
('SKU-AUD-002', 'Anker Soundcore Q45',             8, 'Wireless headphones, 40hr playtime, foldable', 79.99,   38.00,   80, 0.23),
('SKU-AUD-003', 'Apple AirPods Pro (2nd Gen)',      8, 'Active noise cancellation, MagSafe charging case', 249.00,  155.00,  45, 0.06),
('SKU-CLM-001', 'Levi\'s 501 Original Jeans',      9, 'Classic straight fit, 100% cotton denim, indigo blue', 59.99,  28.00,  120, 0.65),
('SKU-CLM-002', 'Hanes ComfortSoft T-Shirt 5-Pack',9, '100% cotton crew neck tee, assorted colors', 24.99,   10.00,  200, 0.45),
('SKU-CLM-003', 'Nike Dri-FIT Running Shorts',     9, 'Lightweight 7" shorts with liner, moisture wicking', 34.99,  16.00,  90, 0.18),
('SKU-CLF-001', 'Zara Linen Blazer',              10, 'Tailored blazer in linen blend, summer weight', 89.99,  42.00,   60, 0.55),
('SKU-CLF-002', 'H&M Ribbed Knit Sweater',        10, 'Fine-knit turtleneck sweater, slim fit', 29.99,   14.00,   75, 0.40),
('SKU-CLF-003', 'Adidas Ultraboost 22',           10, 'Running shoes with BOOST midsole, Primeknit upper', 139.99, 75.00,  55, 0.72),
('SKU-HK-001',  'Instant Pot Duo 7-in-1',          4, '6 Quart pressure cooker, slow cooker, rice cooker and more', 89.99, 52.00, 65, 5.44),
('SKU-HK-002',  'Cuisinart 12-Cup Coffee Maker',   4, 'Programmable coffee maker with thermal carafe', 79.99,  44.00,   40, 2.60),
('SKU-HK-003',  'Lodge Cast Iron Skillet 12"',     4, 'Pre-seasoned cast iron, oven safe, made in USA', 44.99,  22.00,  110, 3.17),
('SKU-HK-004',  'iRobot Roomba i3',                4, 'Robot vacuum with smart mapping, auto dirt disposal', 299.99, 180.00, 30, 3.18),
('SKU-SP-001',  'Bowflex SelectTech 552 Dumbbells', 5,'Adjustable dumbbells 5-52.5 lbs, replaces 15 sets', 399.00, 240.00, 12, 20.41),
('SKU-SP-002',  'Manduka PRO Yoga Mat',            5, '6mm thick, lifetime guarantee, extra long 85"', 120.00,  65.00,  48, 3.18),
('SKU-SP-003',  'Hydro Flask 32oz Water Bottle',   5, 'Vacuum insulated, TempShield technology, wide mouth', 44.95,  22.00,  95, 0.36),
('SKU-BK-001',  'Atomic Habits - James Clear',     3, 'Tiny changes, remarkable results. Paperback.', 16.99,   7.00,  150, 0.31),
('SKU-BK-002',  'The Pragmatic Programmer',        3, '20th Anniversary Edition, your journey to mastery', 49.95,  25.00,  45, 0.66),
('SKU-BK-003',  'Thinking, Fast and Slow',         3, 'Daniel Kahneman. Paperback edition.', 17.99,   8.00,  120, 0.45);

-- Customers
INSERT INTO customers (email, first_name, last_name, phone, date_of_birth, gender, created_at, last_login) VALUES
('jessica.lane@gmail.com',      'Jessica',  'Lane',      '617-555-0201', '1992-04-10', 'F', '2022-03-15 10:00:00', '2025-01-10 08:23:00'),
('mike.torres@outlook.com',     'Michael',  'Torres',    '312-555-0202', '1987-09-22', 'M', '2021-11-01 14:30:00', '2025-01-09 20:15:00'),
('priya.sharma@yahoo.com',      'Priya',    'Sharma',    '408-555-0203', '1995-07-14', 'F', '2022-07-20 09:15:00', '2025-01-11 12:00:00'),
('daniel.wu@gmail.com',         'Daniel',   'Wu',        '206-555-0204', '1990-01-30', 'M', '2023-01-05 16:00:00', '2024-12-28 19:45:00'),
('sarah.okeke@protonmail.com',  'Sarah',    'Okeke',     '404-555-0205', '1988-11-05', 'F', '2021-06-12 11:20:00', '2025-01-08 10:30:00'),
('ryan.mitchell@gmail.com',     'Ryan',     'Mitchell',  '720-555-0206', '1993-03-17', 'M', '2022-09-30 15:45:00', '2025-01-12 07:00:00'),
('amy.chen@icloud.com',         'Amy',      'Chen',      '626-555-0207', '1991-08-23', 'F', '2023-04-18 10:30:00', '2025-01-07 21:10:00'),
('marcus.bell@gmail.com',       'Marcus',   'Bell',      '214-555-0208', '1985-06-29', 'M', '2020-10-15 09:00:00', '2024-11-30 14:20:00'),
('linda.horvath@hotmail.com',   'Linda',    'Horvath',   '503-555-0209', '1979-02-14', 'F', '2021-02-28 13:30:00', '2024-12-15 16:00:00'),
('carlos.mendez@gmail.com',     'Carlos',   'Mendez',    '713-555-0210', '1996-10-07', 'M', '2023-08-01 11:00:00', '2025-01-10 09:30:00'),
('nina.patel@yahoo.com',        'Nina',     'Patel',     '480-555-0211', '1994-05-19', 'F', '2022-05-10 14:00:00', '2025-01-11 18:45:00'),
('tom.obrien@gmail.com',        'Thomas',   'O\'Brien',  '617-555-0212', '1982-12-03', 'M', '2020-07-22 10:15:00', '2024-12-20 11:00:00');

-- Addresses
INSERT INTO addresses (customer_id, label, address_line1, city, state, postal_code, country, is_default) VALUES
(1,  'home',   '14 Greenway Blvd',       'Boston',       'MA', '02108', 'US', 1),
(2,  'home',   '3201 N Lake Shore Dr',   'Chicago',      'IL', '60657', 'US', 1),
(3,  'home',   '892 Castro St Apt 4',    'San Jose',     'CA', '95112', 'US', 1),
(4,  'home',   '445 Pike St',            'Seattle',      'WA', '98101', 'US', 1),
(5,  'home',   '78 Peachtree Rd NE',     'Atlanta',      'GA', '30309', 'US', 1),
(6,  'home',   '2050 Colfax Ave',        'Denver',       'CO', '80206', 'US', 1),
(7,  'home',   '1120 S Figueroa St',     'Los Angeles',  'CA', '90015', 'US', 1),
(8,  'home',   '9900 Preston Rd',        'Dallas',       'TX', '75230', 'US', 1),
(9,  'home',   '1842 NW 23rd Ave',       'Portland',     'OR', '97210', 'US', 1),
(10, 'home',   '5511 Westheimer Rd',     'Houston',      'TX', '77056', 'US', 1),
(11, 'home',   '321 E Camelback Rd',     'Phoenix',      'AZ', '85016', 'US', 1),
(12, 'home',   '200 Clarendon St',       'Boston',       'MA', '02116', 'US', 1);

-- Orders
INSERT INTO orders (customer_id, order_date, status, shipping_address_id, subtotal, discount_amt, tax_amt, shipping_cost, total_amount, payment_method, shipped_at, delivered_at) VALUES
(1,  '2024-03-10 09:15:00', 'delivered',  1,  1099.00, 0.00,   87.92, 0.00,  1186.92, 'credit_card', '2024-03-11 14:00:00', '2024-03-13 11:30:00'),
(1,  '2024-07-22 14:30:00', 'delivered',  1,   249.00, 24.90,  17.93, 0.00,   242.03, 'credit_card', '2024-07-23 10:00:00', '2024-07-25 15:00:00'),
(2,  '2024-04-05 11:00:00', 'delivered',  2,   449.00, 0.00,   35.92, 9.99,   494.91, 'paypal',      '2024-04-06 09:00:00', '2024-04-08 16:00:00'),
(2,  '2024-11-28 08:45:00', 'delivered',  2,   799.00, 79.90,  57.53, 0.00,   776.63, 'credit_card', '2024-11-29 12:00:00', '2024-12-01 10:00:00'), -- black friday
(3,  '2024-02-14 20:00:00', 'delivered',  3,    89.99, 0.00,    7.20,  5.99,  103.18, 'paypal',      '2024-02-15 10:00:00', '2024-02-17 14:00:00'),
(3,  '2024-09-01 10:30:00', 'delivered',  3,   349.00, 0.00,   27.92,  0.00,  376.92, 'credit_card', '2024-09-02 11:00:00', '2024-09-04 09:30:00'),
(4,  '2024-06-15 13:00:00', 'delivered',  4,   120.00, 12.00,   8.64,  5.99,  122.63, 'credit_card', '2024-06-16 15:00:00', '2024-06-18 11:00:00'),
(4,  '2024-12-02 09:00:00', 'shipped',    4,   649.00, 0.00,   51.92,  0.00,  700.92, 'credit_card', '2024-12-03 14:00:00', NULL),
(5,  '2024-05-20 15:45:00', 'delivered',  5,    59.99, 0.00,    4.80,  5.99,   70.78, 'paypal',      '2024-05-21 10:00:00', '2024-05-23 14:30:00'),
(5,  '2024-10-10 11:00:00', 'delivered',  5,   174.97, 0.00,   13.99,  0.00,  188.96, 'credit_card', '2024-10-11 09:00:00', '2024-10-13 16:00:00'), -- 2 items
(6,  '2024-08-07 08:30:00', 'delivered',  6,   399.00, 0.00,   31.92,  0.00,  430.92, 'credit_card', '2024-08-08 11:00:00', '2024-08-10 13:00:00'),
(7,  '2024-01-20 16:00:00', 'delivered',  7,    44.99, 0.00,    3.60,  5.99,   54.58, 'paypal',      '2024-01-21 09:00:00', '2024-01-23 12:00:00'),
(7,  '2024-11-15 12:30:00', 'delivered',  7,   299.99, 30.00,  21.60,  0.00,  291.59, 'credit_card', '2024-11-16 10:00:00', '2024-11-18 15:00:00'),
(8,  '2024-03-25 10:00:00', 'delivered',  8,    79.99, 0.00,    6.40,  9.99,   96.38, 'credit_card', '2024-03-26 14:00:00', '2024-03-28 11:00:00'),
(9,  '2024-07-04 14:00:00', 'cancelled',  9,   139.99, 0.00,    0.00,  0.00,    0.00, 'paypal',      NULL, NULL),   -- cancelled before ship
(10, '2024-09-18 09:30:00', 'delivered', 10,    44.95, 0.00,    3.60,  5.99,   54.54, 'credit_card', '2024-09-19 10:00:00', '2024-09-21 13:00:00'),
(10, '2024-12-20 11:00:00', 'processing',10,   749.99, 0.00,   60.00,  0.00,  809.99, 'credit_card', NULL, NULL),
(11, '2024-04-30 15:00:00', 'delivered', 11,    24.99, 0.00,    2.00,  5.99,   32.98, 'paypal',      '2024-05-01 09:00:00', '2024-05-03 14:00:00'),
(11, '2024-10-25 13:30:00', 'delivered', 11,   249.00, 0.00,   19.92,  0.00,  268.92, 'credit_card', '2024-10-26 10:00:00', '2024-10-28 16:00:00'),
(12, '2024-02-28 10:00:00', 'delivered', 12,    49.95, 0.00,    4.00,  5.99,   59.94, 'credit_card', '2024-02-29 14:00:00', '2024-03-02 11:00:00'),
(12, '2024-11-29 07:30:00', 'delivered', 12,   449.00, 44.90,  32.34,  0.00,  436.44, 'credit_card', '2024-11-30 10:00:00', '2024-12-02 14:00:00'),
(1,  '2025-01-05 10:00:00', 'processing', 1,   399.00, 0.00,   31.92,  0.00,  430.92, 'credit_card', NULL, NULL);

-- Order items
INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_pct) VALUES
(1,  2,  1, 1099.00, 0.00),   -- Jessica: MacBook Air
(2,  9,  1,  249.00, 10.00),  -- Jessica: AirPods Pro with 10% off
(3,  4,  1,  449.00, 0.00),   -- Mike: Galaxy A54
(4,  5,  1,  799.00, 10.00),  -- Mike: iPhone 15 (BF sale)
(5,  16, 1,   89.99, 0.00),   -- Priya: Instant Pot
(6,  7,  1,  349.00, 0.00),   -- Priya: Sony headphones
(7,  22, 1,  120.00, 10.00),  -- Daniel: yoga mat
(8,  3,  1,  649.00, 0.00),   -- Daniel: Dell Inspiron
(9,  10, 1,   59.99, 0.00),   -- Sarah: Levi's jeans
(10, 12, 2,   34.99, 0.00),   -- Sarah: Nike shorts x2
(10, 23, 3,   16.99, 0.00),   -- Sarah: Atomic Habits x3 (gifts?)
(11, 20, 1,  399.00, 0.00),   -- Ryan: Bowflex dumbbells
(12, 18, 1,   44.99, 0.00),   -- Amy: cast iron skillet
(13, 19, 1,  299.99, 10.00),  -- Amy: Roomba
(14, 17, 1,   79.99, 0.00),   -- Marcus: coffee maker
(15, 15, 1,  139.99, 0.00),   -- Linda: Adidas Ultraboost (cancelled)
(16, 23, 1,   44.95, 0.00),   -- Carlos: Hydro Flask
(17, 1,  1,  749.99, 0.00),   -- Carlos: ThinkPad
(18, 11, 1,   24.99, 0.00),   -- Nina: Hanes t-shirts
(19, 9,  1,  249.00, 0.00),   -- Nina: AirPods Pro
(20, 24, 1,   49.95, 0.00),   -- Tom: Pragmatic Programmer
(21, 4,  1,  449.00, 10.00),  -- Tom: Galaxy A54 (BF)
(22, 20, 1,  399.00, 0.00);   -- Jessica: Bowflex (new order)

-- Reviews
INSERT INTO reviews (product_id, customer_id, rating, title, body, is_verified_purchase, helpful_count) VALUES
(2,  1, 5, 'Worth every penny',         'Absolutely love this machine. Battery life is insane and it runs everything I need for work.', 1, 24),
(9,  1, 5, 'Best earbuds I\'ve owned',  'The noise cancellation is genuinely impressive. Bought as a gift first then got myself a pair.', 1, 11),
(4,  2, 4, 'Great phone, solid camera', 'Really happy with this phone. Camera is excellent. Only reason I\'m not giving 5 stars is battery drains a bit fast.', 1, 8),
(5,  2, 5, 'Upgrade from android',      'Switched from Android after years. Not looking back. The camera system is phenomenal.', 1, 31),
(16, 3, 4, 'Great cooker but learning curve', 'Had to watch some youtube videos to get started. Now I use it 3-4 times a week.', 1, 6),
(7,  3, 5, 'Best headphones period',    'Tried Bose first and returned them for these. The sound quality and ANC are both superior.', 1, 19),
(22, 4, 5, 'Amazing mat, no regrets',   'Heavy, thick, and grippy. After 2 years my previous mat fell apart - this one feels like it\'ll outlast me.', 1, 7),
(10, 5, 3, 'Good jeans but sizing off', 'Nice denim quality, runs a little small. Size up.', 1, 15),
(7,  6, 5, 'Traveller\'s best friend',  'Use these on every flight now. Complete game changer for long haul.', 1, 9),
(19, 7, 4, 'Does what it says',         'Cleans well and the maps are accurate. One gripe: the app is a bit clunky.', 1, 4),
(17, 8, 3, 'Decent coffee maker',       'Makes a good cup but the carafe seal isn\'t great and coffee gets cold fast.', 1, 12),
(23, 5, 5, 'Changed how I think',       'Read this in 3 days. Already implementing the habit stacking stuff. Genuinely practical.', 1, 33),
(24, 12,4, 'Classic reference',         'Still relevant 20 years later. Some examples feel dated but the core ideas are timeless.', 1, 18);

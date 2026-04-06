USE library_db;

-- =============================================
-- Authors
-- =============================================
INSERT INTO authors (first_name, last_name, birth_year, nationality, bio) VALUES
('George',    'Orwell',       1903, 'British',    'Eric Arthur Blair, known by his pen name George Orwell, was an English novelist and essayist.'),
('J.K.',      'Rowling',      1965, 'British',    'Author of the Harry Potter fantasy series.'),
('Stephen',   'King',         1947, 'American',   'Prolific author of horror, suspense, and fantasy novels.'),
('Toni',      'Morrison',     1931, 'American',   'Nobel Prize-winning author known for Beloved and Song of Solomon.'),
('Haruki',    'Murakami',     1949, 'Japanese',   'Known for works that blend the mundane with the surreal.'),
('Gabriel',   'Garcia Marquez', 1927, 'Colombian','Pioneer of magical realism, author of One Hundred Years of Solitude.'),
('Agatha',    'Christie',     1890, 'British',    'Best-selling fiction writer of all time after Shakespeare.'),
('Ernest',    'Hemingway',    1899, 'American',   'Nobel Prize winner known for his economical prose style.'),
('Jane',      'Austen',       1775, 'British',    'Known for her six major novels including Pride and Prejudice.'),
('Mark',      'Twain',        1835, 'American',   'Author of Adventures of Tom Sawyer and Huckleberry Finn.'),
('F. Scott',  'Fitzgerald',   1896, 'American',   'Author of The Great Gatsby, the defining novel of the Jazz Age.'),
('Leo',       'Tolstoy',      1828, 'Russian',    'One of the greatest authors of all time, War and Peace.'),
('Fyodor',    'Dostoevsky',   1821, 'Russian',    'Author of Crime and Punishment and The Brothers Karamazov.'),
('Virginia',  'Woolf',        1882, 'British',    'Modernist author and essayist, Mrs Dalloway.'),
('Chimamanda','Adichie',      1977, 'Nigerian',   'Author of Purple Hibiscus and Americanah.');

-- =============================================
-- Categories
-- =============================================
INSERT INTO categories (name, description) VALUES
('Fiction',           'General fiction novels and short stories'),
('Science Fiction',   'Speculative fiction dealing with science and technology'),
('Mystery',           'Detective stories and whodunits'),
('Horror',            'Fiction designed to frighten or unsettle'),
('Romance',           'Stories centered around love and relationships'),
('Historical Fiction','Fiction set in a specific historical period'),
('Biography',         'Non-fiction accounts of real peoples lives'),
('Self-Help',         'Personal development and improvement books'),
('Fantasy',           'Fiction involving magical or supernatural elements'),
('Classic Literature','Widely recognized literary works of enduring quality');

-- =============================================
-- Books (25+ books)
-- =============================================
INSERT INTO books (isbn, title, author_id, category_id, publisher, publish_year, total_copies, available_copies, pages) VALUES
('978-0451524935', '1984',                              1,  2,  'Signet Classic',         1949, 4, 2, 328),
('978-0451526342', 'Animal Farm',                       1,  1,  'Signet Classic',         1945, 3, 3, 144),
('978-0439708180', 'Harry Potter and the Sorcerers Stone', 2, 9, 'Scholastic',           1997, 5, 3, 309),
('978-0439064873', 'Harry Potter and the Chamber of Secrets', 2, 9, 'Scholastic',        1998, 3, 1, 341),
('978-0307743657', 'The Shining',                       3,  4,  'Anchor Books',           1977, 2, 2, 688),
('978-1501156700', 'IT',                                3,  4,  'Scribner',               1986, 2, 0, 1138),
('978-1400033416', 'Beloved',                           4,  1,  'Vintage Books',          1987, 2, 2, 321),
('978-0679745402', 'Song of Solomon',                   4,  1,  'Vintage Books',          1977, 2, 1, 341),
('978-0375704024', 'Norwegian Wood',                    5,  1,  'Vintage International',  1987, 3, 2, 296),
('978-0679723202', 'The Wind-Up Bird Chronicle',        5,  1,  'Vintage Books',          1994, 2, 2, 611),
('978-0060883287', 'One Hundred Years of Solitude',     6,  1,  'Harper Perennial',       1967, 3, 1, 417),
('978-0062490414', 'Love in the Time of Cholera',       6,  1,  'Vintage Books',          1985, 2, 2, 368),
('978-0062073488', 'Murder on the Orient Express',      7,  3,  'William Morrow',         1934, 4, 3, 256),
('978-0425200438', 'And Then There Were None',          7,  3,  'Berkley Books',          1939, 3, 2, 264),
('978-0684801469', 'The Old Man and the Sea',           8,  10, 'Scribner',               1952, 3, 3, 127),
('978-0743273565', 'The Great Gatsby',                  11, 10, 'Scribner',               1925, 4, 4, 180),
('978-0141439518', 'Pride and Prejudice',               9,  10, 'Penguin Classics',       1813, 3, 2, 432),
('978-0141439723', 'Sense and Sensibility',             9,  10, 'Penguin Classics',       1811, 2, 2, 384),
('978-0486400778', 'Adventures of Huckleberry Finn',   10, 10, 'Dover Publications',     1884, 2, 2, 366),
('978-1400079988', 'War and Peace',                    12,  6,  'Vintage Classics',       1869, 2, 1, 1296),
('978-0486415871', 'Crime and Punishment',             13,  1,  'Dover Publications',     1866, 3, 2, 430),
('978-0156628709', 'Mrs Dalloway',                     14, 10, 'Harcourt',               1925, 2, 2, 216),
('978-1400078776', 'To the Lighthouse',                14,  1,  'Harcourt',               1927, 2, 1, 209),
('978-1616953904', 'Purple Hibiscus',                  15,  1,  'Algonquin Books',        2003, 3, 3, 321),
('978-0307455925', 'Americanah',                       15,  1,  'Anchor Books',           2013, 3, 2, 477),
('978-0062316097', 'A Farewell to Arms',                8,  6,  'Scribner',               1929, 2, 2, 332),
('978-0140431728', 'Anna Karenina',                    12,  10, 'Penguin Classics',       1877, 2, 0, 964);

-- =============================================
-- Members (18 members)
-- =============================================
INSERT INTO members (member_code, first_name, last_name, email, phone, address, date_of_birth, membership_type, joined_date, expiry_date) VALUES
('LIB-00001', 'Alice',    'Thompson',  'alice.thompson@gmail.com',    '555-0101', '12 Oak Street, Springfield',     '1990-03-15', 'premium',  '2023-01-10', '2025-01-10'),
('LIB-00002', 'Brian',    'Martinez',  'b.martinez@yahoo.com',        '555-0102', '45 Elm Avenue, Shelbyville',      '1985-07-22', 'standard', '2023-02-14', '2024-02-14'),
('LIB-00003', 'Caroline', 'Walsh',     'caroline.w@hotmail.com',      '555-0103', '8 Maple Drive, Capital City',     '1998-11-30', 'student',  '2023-03-01', '2024-09-01'),
('LIB-00004', 'David',    'Kim',       'dkim@outlook.com',            '555-0104', '200 Pine Lane, Shelbyville',      '1972-06-05', 'premium',  '2022-06-20', '2024-06-20'),
('LIB-00005', 'Emma',     'Johnson',   'emmaj@gmail.com',             '555-0105', '3 Birch Court, Springfield',      '1994-09-18', 'standard', '2023-05-07', '2024-05-07'),
('LIB-00006', 'Frank',    'Okafor',    'frank.okafor@gmail.com',      '555-0106', '91 Cedar Road, Ogdenville',       '1980-12-01', 'standard', '2022-11-30', '2023-11-30'),
('LIB-00007', 'Grace',    'Liu',       'gliu@university.edu',         '555-0107', 'Dorm 4, University Campus',       '2001-04-12', 'student',  '2023-09-01', '2024-05-30'),
('LIB-00008', 'Henry',    'Patel',     'hpatel@icloud.com',           '555-0108', '7 Willow Way, North Haverbrook', '1968-01-25', 'senior',   '2021-07-15', '2024-07-15'),
('LIB-00009', 'Irene',    'Vasquez',   'irene.v@gmail.com',           '555-0109', '55 Rosewood Blvd, Springfield',   '1992-08-08', 'standard', '2023-04-11', '2024-04-11'),
('LIB-00010', 'James',    'O\'Brien',  'jobrien@protonmail.com',      '555-0110', '18 Sycamore Ln, Shelbyville',     '1975-02-28', 'premium',  '2023-01-05', '2025-01-05'),
('LIB-00011', 'Karen',    'Nguyen',    'karen.nguyen@gmail.com',      '555-0111', '302 Chestnut Ave, Capital City',  '1988-10-14', 'standard', '2022-08-22', '2023-08-22'),
('LIB-00012', 'Liam',     'Foster',    'lfoster@university.edu',      '555-0112', 'Dorm 2, University Campus',       '2002-05-19', 'student',  '2023-09-01', '2024-05-30'),
('LIB-00013', 'Maria',    'Gonzalez',  'mariag@yahoo.com',            '555-0113', '67 Poplar St, Ogdenville',        '1963-07-07', 'senior',   '2020-03-10', '2023-03-10'),
('LIB-00014', 'Nathan',   'Brooks',    'nbrooks@gmail.com',           '555-0114', '14 Aspen Circle, Springfield',    '1996-03-30', 'standard', '2023-06-18', '2024-06-18'),
('LIB-00015', 'Olivia',   'Chen',      'ochen@icloud.com',            '555-0115', '29 Magnolia Dr, North Haverbrook','1991-12-22', 'premium',  '2023-07-01', '2025-07-01'),
('LIB-00016', 'Paul',     'Anderson',  'panderson@outlook.com',       '555-0116', '5 Hickory Lane, Shelbyville',     '1957-09-09', 'senior',   '2019-12-01', '2022-12-01'),
('LIB-00017', 'Rachel',   'Scott',     'rscott@gmail.com',            '555-0117', '80 Walnut Street, Springfield',   '1999-01-17', 'standard', '2024-01-15', '2025-01-15'),
('LIB-00018', 'Samuel',   'Wright',    'swright@yahoo.com',           '555-0118', '43 Beech Ave, Capital City',      '1983-06-11', 'standard', '2023-10-20', '2024-10-20');

-- =============================================
-- Loans (35 loans, mix of returned and active)
-- =============================================
INSERT INTO loans (book_id, member_id, loan_date, due_date, return_date, fine_amount, fine_paid) VALUES
-- returned loans
(1,  1,  '2024-01-05', '2024-01-19', '2024-01-17', 0.00, 0),
(3,  2,  '2024-01-10', '2024-01-24', '2024-01-30', 1.50, 1),   -- returned late, fine paid
(5,  3,  '2024-01-15', '2024-01-29', '2024-01-28', 0.00, 0),
(7,  4,  '2024-02-01', '2024-02-15', '2024-02-14', 0.00, 0),
(11, 5,  '2024-02-05', '2024-02-19', '2024-02-20', 0.25, 1),   -- one day late
(13, 6,  '2024-02-10', '2024-02-24', '2024-02-22', 0.00, 0),
(16, 7,  '2024-02-14', '2024-02-28', '2024-03-05', 1.75, 0),   -- 7 days late, fine not paid
(9,  8,  '2024-02-20', '2024-03-05', '2024-03-04', 0.00, 0),
(2,  9,  '2024-03-01', '2024-03-15', '2024-03-15', 0.00, 0),
(17, 10, '2024-03-05', '2024-03-19', '2024-03-18', 0.00, 0),
(4,  11, '2024-03-10', '2024-03-24', '2024-04-02', 2.25, 1),   -- returned late
(19, 12, '2024-03-15', '2024-03-29', '2024-03-27', 0.00, 0),
(20, 1,  '2024-03-20', '2024-04-03', '2024-04-01', 0.00, 0),
(1,  3,  '2024-04-01', '2024-04-15', '2024-04-14', 0.00, 0),
(14, 4,  '2024-04-05', '2024-04-19', '2024-04-19', 0.00, 0),
(8,  5,  '2024-04-10', '2024-04-24', '2024-04-23', 0.00, 0),
(22, 6,  '2024-04-15', '2024-04-29', '2024-04-28', 0.00, 0),
(25, 15, '2024-04-20', '2024-05-04', '2024-05-03', 0.00, 0),
(10, 14, '2024-05-01', '2024-05-15', '2024-05-13', 0.00, 0),
(3,  10, '2024-05-10', '2024-05-24', '2024-05-24', 0.00, 0),
-- currently active loans (no return_date)
(6,  1,  '2024-11-01', '2024-11-15', NULL, 0.00, 0),  -- overdue! (IT by Stephen King)
(27, 2,  '2024-11-05', '2024-11-19', NULL, 0.00, 0),  -- overdue!
(1,  7,  '2024-11-10', '2024-11-24', NULL, 0.00, 0),  -- overdue!
(24, 8,  '2024-11-15', '2024-11-29', NULL, 0.00, 0),  -- overdue
(11, 9,  '2024-11-20', '2024-12-04', NULL, 0.00, 0),  -- overdue
(3,  12, '2024-12-01', '2024-12-15', NULL, 0.00, 0),
(15, 13, '2024-12-05', '2024-12-19', NULL, 0.00, 0),
(17, 14, '2024-12-10', '2024-12-24', NULL, 0.00, 0),
(9,  15, '2024-12-15', '2024-12-29', NULL, 0.00, 0),
(21, 16, '2024-12-20', '2025-01-03', NULL, 0.00, 0),
(13, 17, '2025-01-02', '2025-01-16', NULL, 0.00, 0),
(16, 18, '2025-01-05', '2025-01-19', NULL, 0.00, 0),
(25, 10, '2025-01-08', '2025-01-22', NULL, 0.00, 0),
(2,  4,  '2025-01-10', '2025-01-24', NULL, 0.00, 0),
(23, 5,  '2025-01-12', '2025-01-26', NULL, 0.00, 0);

-- Library Management System - Schema
-- Created for tracking books, members, loans, etc.

CREATE DATABASE IF NOT EXISTS library_db;
USE library_db;

CREATE TABLE authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name  VARCHAR(50) NOT NULL,
    birth_year YEAR,
    nationality VARCHAR(60),
    bio TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(80) NOT NULL UNIQUE,
    description VARCHAR(255)
);

CREATE TABLE books (
    book_id     INT AUTO_INCREMENT PRIMARY KEY,
    isbn        VARCHAR(20) UNIQUE NOT NULL,
    title       VARCHAR(255) NOT NULL,
    author_id   INT NOT NULL,
    category_id INT,
    publisher   VARCHAR(120),
    publish_year YEAR,
    total_copies  TINYINT UNSIGNED DEFAULT 1,
    available_copies TINYINT UNSIGNED DEFAULT 1,
    language    VARCHAR(30) DEFAULT 'English',
    pages       SMALLINT UNSIGNED,
    description TEXT,
    added_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_book_author   FOREIGN KEY (author_id)   REFERENCES authors(author_id),
    CONSTRAINT fk_book_category FOREIGN KEY (category_id) REFERENCES categories(category_id),
    INDEX idx_books_author   (author_id),
    INDEX idx_books_category (category_id),
    INDEX idx_books_title    (title)
);

-- Members who can borrow books
CREATE TABLE members (
    member_id   INT AUTO_INCREMENT PRIMARY KEY,
    member_code VARCHAR(12) UNIQUE NOT NULL,  -- e.g. LIB-00042
    first_name  VARCHAR(50) NOT NULL,
    last_name   VARCHAR(50) NOT NULL,
    email       VARCHAR(120) UNIQUE NOT NULL,
    phone       VARCHAR(20),
    address     TEXT,
    date_of_birth DATE,
    membership_type ENUM('standard', 'student', 'senior', 'premium') DEFAULT 'standard',
    joined_date DATE NOT NULL DEFAULT (CURDATE()),
    expiry_date DATE,
    is_active   TINYINT(1) DEFAULT 1,
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_members_email (email),
    INDEX idx_members_code  (member_code)
);

CREATE TABLE loans (
    loan_id     INT AUTO_INCREMENT PRIMARY KEY,
    book_id     INT NOT NULL,
    member_id   INT NOT NULL,
    loan_date   DATE NOT NULL DEFAULT (CURDATE()),
    due_date    DATE NOT NULL,
    return_date DATE NULL,   -- null means still out
    fine_amount DECIMAL(6,2) DEFAULT 0.00,
    fine_paid   TINYINT(1) DEFAULT 0,
    notes       VARCHAR(255),

    CONSTRAINT fk_loan_book   FOREIGN KEY (book_id)   REFERENCES books(book_id),
    CONSTRAINT fk_loan_member FOREIGN KEY (member_id) REFERENCES members(member_id),
    INDEX idx_loans_book    (book_id),
    INDEX idx_loans_member  (member_id),
    INDEX idx_loans_duedate (due_date)
);

-- simple reservations table in case member wants a book that's checked out
CREATE TABLE reservations (
    reservation_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id    INT NOT NULL,
    member_id  INT NOT NULL,
    reserved_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status     ENUM('pending', 'fulfilled', 'cancelled') DEFAULT 'pending',
    FOREIGN KEY (book_id)   REFERENCES books(book_id),
    FOREIGN KEY (member_id) REFERENCES members(member_id)
);

-- --------------------------------------------------------
-- Views
-- --------------------------------------------------------

CREATE OR REPLACE VIEW v_overdue_loans AS
SELECT
    l.loan_id,
    CONCAT(m.first_name, ' ', m.last_name) AS member_name,
    m.email,
    m.phone,
    b.title AS book_title,
    b.isbn,
    l.loan_date,
    l.due_date,
    DATEDIFF(CURDATE(), l.due_date) AS days_overdue,
    -- 25 cents per day fine
    ROUND(DATEDIFF(CURDATE(), l.due_date) * 0.25, 2) AS calculated_fine
FROM loans l
JOIN members m ON m.member_id = l.member_id
JOIN books   b ON b.book_id   = l.book_id
WHERE l.return_date IS NULL
  AND l.due_date < CURDATE();

CREATE OR REPLACE VIEW v_book_availability AS
SELECT
    b.book_id,
    b.isbn,
    b.title,
    CONCAT(a.first_name, ' ', a.last_name) AS author,
    c.name AS category,
    b.total_copies,
    b.available_copies,
    (b.total_copies - b.available_copies) AS copies_on_loan
FROM books b
JOIN authors a    ON a.author_id   = b.author_id
LEFT JOIN categories c ON c.category_id = b.category_id;

-- --------------------------------------------------------
-- Stored Procedures
-- --------------------------------------------------------

DELIMITER $$

-- Checkout a book - decrements available_copies and creates a loan record
CREATE PROCEDURE sp_checkout_book(
    IN p_book_id   INT,
    IN p_member_id INT,
    IN p_days      INT  -- how many days loan period
)
BEGIN
    DECLARE v_available INT DEFAULT 0;
    DECLARE v_active    INT DEFAULT 0;

    -- check member is active
    SELECT is_active INTO v_active FROM members WHERE member_id = p_member_id;
    IF v_active = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Member account is inactive';
    END IF;

    SELECT available_copies INTO v_available FROM books WHERE book_id = p_book_id FOR UPDATE;

    IF v_available <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No copies available for checkout';
    END IF;

    INSERT INTO loans (book_id, member_id, loan_date, due_date)
    VALUES (p_book_id, p_member_id, CURDATE(), DATE_ADD(CURDATE(), INTERVAL p_days DAY));

    UPDATE books SET available_copies = available_copies - 1 WHERE book_id = p_book_id;

    SELECT 'Book checked out successfully' AS result, LAST_INSERT_ID() AS loan_id;
END$$

-- Return a book
CREATE PROCEDURE sp_return_book(IN p_loan_id INT)
BEGIN
    DECLARE v_book_id    INT;
    DECLARE v_due_date   DATE;
    DECLARE v_fine       DECIMAL(6,2) DEFAULT 0.00;

    SELECT book_id, due_date INTO v_book_id, v_due_date
    FROM loans WHERE loan_id = p_loan_id AND return_date IS NULL;

    IF v_book_id IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Loan not found or already returned';
    END IF;

    -- calculate fine if overdue
    IF CURDATE() > v_due_date THEN
        SET v_fine = ROUND(DATEDIFF(CURDATE(), v_due_date) * 0.25, 2);
    END IF;

    UPDATE loans
    SET return_date = CURDATE(), fine_amount = v_fine
    WHERE loan_id = p_loan_id;

    UPDATE books SET available_copies = available_copies + 1 WHERE book_id = v_book_id;

    SELECT 'Book returned' AS result, v_fine AS fine_due;
END$$

DELIMITER ;

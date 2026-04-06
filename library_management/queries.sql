USE library_db;

-- ============================================================
-- Library Management - Useful Queries
-- ============================================================

-- 1. All currently overdue loans with days overdue
--    (can also just SELECT * FROM v_overdue_loans but this shows the raw query)
SELECT
    l.loan_id,
    CONCAT(m.first_name, ' ', m.last_name) AS member_name,
    m.email,
    b.title,
    l.loan_date,
    l.due_date,
    DATEDIFF(CURDATE(), l.due_date) AS days_overdue,
    ROUND(DATEDIFF(CURDATE(), l.due_date) * 0.25, 2) AS fine_owed
FROM loans l
JOIN members m ON m.member_id = l.member_id
JOIN books b   ON b.book_id = l.book_id
WHERE l.return_date IS NULL AND l.due_date < CURDATE()
ORDER BY days_overdue DESC;


-- 2. Most popular books (by total number of times borrowed)
SELECT
    b.title,
    CONCAT(a.first_name, ' ', a.last_name) AS author,
    COUNT(l.loan_id) AS times_borrowed,
    b.total_copies
FROM books b
JOIN authors a ON a.author_id = b.author_id
LEFT JOIN loans l ON l.book_id = b.book_id
GROUP BY b.book_id, b.title, author, b.total_copies
ORDER BY times_borrowed DESC
LIMIT 10;


-- 3. Member activity summary - how many books each member has borrowed
SELECT
    m.member_code,
    CONCAT(m.first_name, ' ', m.last_name) AS member_name,
    m.membership_type,
    COUNT(l.loan_id) AS total_loans,
    SUM(CASE WHEN l.return_date IS NULL THEN 1 ELSE 0 END) AS currently_borrowed,
    SUM(CASE WHEN l.return_date IS NOT NULL AND l.return_date > l.due_date THEN 1 ELSE 0 END) AS times_returned_late,
    COALESCE(SUM(l.fine_amount), 0) AS total_fines
FROM members m
LEFT JOIN loans l ON l.member_id = m.member_id
GROUP BY m.member_id, m.member_code, member_name, m.membership_type
ORDER BY total_loans DESC;


-- 4. Books currently available for borrowing
SELECT
    b.isbn,
    b.title,
    CONCAT(a.first_name, ' ', a.last_name) AS author,
    c.name AS category,
    b.available_copies,
    b.total_copies
FROM books b
JOIN authors a ON a.author_id = b.author_id
LEFT JOIN categories c ON c.category_id = b.category_id
WHERE b.available_copies > 0
ORDER BY c.name, b.title;


-- 5. Books that are completely checked out (0 available)
SELECT b.title, CONCAT(a.first_name, ' ', a.last_name) AS author,
       b.total_copies, b.available_copies
FROM books b
JOIN authors a ON a.author_id = b.author_id
WHERE b.available_copies = 0;


-- 6. Loan history for a specific member (change the member_id as needed)
SELECT
    b.title,
    l.loan_date,
    l.due_date,
    l.return_date,
    CASE WHEN l.return_date IS NULL THEN 'Still Out'
         WHEN l.return_date > l.due_date THEN 'Returned Late'
         ELSE 'Returned On Time' END AS status,
    l.fine_amount
FROM loans l
JOIN books b ON b.book_id = l.book_id
WHERE l.member_id = 1   -- Alice Thompson
ORDER BY l.loan_date DESC;


-- 7. Books by category with availability stats
SELECT
    c.name AS category,
    COUNT(DISTINCT b.book_id) AS num_titles,
    SUM(b.total_copies) AS total_copies,
    SUM(b.available_copies) AS available_copies,
    SUM(b.total_copies - b.available_copies) AS on_loan
FROM categories c
LEFT JOIN books b ON b.category_id = c.category_id
GROUP BY c.category_id, c.name
ORDER BY num_titles DESC;


-- 8. Members with unpaid fines
SELECT
    CONCAT(m.first_name, ' ', m.last_name) AS member_name,
    m.email,
    m.phone,
    SUM(l.fine_amount) AS total_fines_owed
FROM members m
JOIN loans l ON l.member_id = m.member_id
WHERE l.fine_paid = 0 AND l.fine_amount > 0
GROUP BY m.member_id, member_name, m.email, m.phone
ORDER BY total_fines_owed DESC;


-- 9. Average loan duration by membership type (for returned books only)
SELECT
    m.membership_type,
    COUNT(l.loan_id) AS num_loans,
    ROUND(AVG(DATEDIFF(l.return_date, l.loan_date)), 1) AS avg_loan_days,
    ROUND(AVG(l.fine_amount), 2) AS avg_fine
FROM loans l
JOIN members m ON m.member_id = l.member_id
WHERE l.return_date IS NOT NULL
GROUP BY m.membership_type;


-- 10. Monthly loan activity (loans checked out per month)
SELECT
    DATE_FORMAT(loan_date, '%Y-%m') AS month,
    COUNT(*) AS loans_issued,
    COUNT(DISTINCT member_id) AS unique_borrowers
FROM loans
GROUP BY DATE_FORMAT(loan_date, '%Y-%m')
ORDER BY month DESC;


-- 11. Authors whose books are most in demand
SELECT
    CONCAT(a.first_name, ' ', a.last_name) AS author,
    a.nationality,
    COUNT(DISTINCT b.book_id) AS books_in_collection,
    COUNT(l.loan_id) AS total_checkouts
FROM authors a
JOIN books b ON b.author_id = a.author_id
LEFT JOIN loans l ON l.book_id = b.book_id
GROUP BY a.author_id, author, a.nationality
ORDER BY total_checkouts DESC;


-- 12. Members who have never borrowed a book (potential outreach candidates)
SELECT
    m.member_code,
    CONCAT(m.first_name, ' ', m.last_name) AS member_name,
    m.email,
    m.joined_date,
    m.membership_type
FROM members m
LEFT JOIN loans l ON l.member_id = m.member_id
WHERE l.loan_id IS NULL;


-- 13. Books with reservations (demand vs supply check)
SELECT
    b.title,
    b.available_copies,
    COUNT(r.reservation_id) AS pending_reservations
FROM books b
JOIN reservations r ON r.book_id = b.book_id
WHERE r.status = 'pending'
GROUP BY b.book_id, b.title, b.available_copies
ORDER BY pending_reservations DESC;

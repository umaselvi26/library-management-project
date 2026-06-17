CREATE DATABASE IF NOT EXISTS library_management;
USE library_management;
CREATE TABLE books (
    book_id INT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    author VARCHAR(100),
    category VARCHAR(50),
    status VARCHAR(20),
    isbn VARCHAR(20) UNIQUE,
    total_copies INT,
    available_copies INT,
    shelf_location VARCHAR(20),
    added_date DATE
);
CREATE TABLE members (
    member_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(15),
    address VARCHAR(255),
    gender VARCHAR(10),
    membership_type VARCHAR(20),
    join_date DATE,
    expiry_date DATE
);
CREATE TABLE issue_return (
    issue_id INT PRIMARY KEY,
    book_id INT,
    member_id INT,
    issue_date DATE,
    due_date DATE,
    return_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    FOREIGN KEY (member_id) REFERENCES members(member_id)
);
CREATE TABLE fines (
    fine_id INT PRIMARY KEY,
    issue_id INT,
    member_id INT,
    days_late INT,
    fine_amount INT,
    paid_status VARCHAR(20),
    FOREIGN KEY (issue_id) REFERENCES issue_return(issue_id),
    FOREIGN KEY (member_id) REFERENCES members(member_id)
);
SELECT COUNT(*) FROM books;
SELECT COUNT(*) FROM members;
SELECT COUNT(*) FROM issue_return;
SELECT COUNT(*) FROM fines;
USE library_management;
SELECT * FROM books;
SELECT title, author, category 
FROM books 
WHERE status = 'available';
SELECT title, author, category 
FROM books 
WHERE status = 'issued';
SELECT category, COUNT(*) AS total_books
FROM books
GROUP BY category
ORDER BY total_books DESC;
SELECT member_id, name, email, membership_type 
FROM members;
SELECT name, email, phone
FROM members
WHERE membership_type = 'Student';
SELECT 
    m.name AS member_name,
    b.title AS book_title,
    b.category,
    i.issue_date,
    i.due_date,
    i.status
FROM issue_return i
JOIN members m ON i.member_id = m.member_id
JOIN books b ON i.book_id = b.book_id;

SELECT 
    m.name AS member_name,
    m.phone,
    b.title AS book_title,
    i.issue_date,
    i.due_date
FROM issue_return i
JOIN members m ON i.member_id = m.member_id
JOIN books b ON i.book_id = b.book_id
WHERE i.status = 'Issued';

SELECT 
    m.name AS member_name,
    m.phone,
    f.days_late,
    f.fine_amount,
    f.paid_status
FROM fines f
JOIN members m ON f.member_id = m.member_id
WHERE f.paid_status = 'Pending';

SELECT 
    b.title,
    b.author,
    COUNT(i.book_id) AS borrow_count
FROM issue_return i
JOIN books b ON i.book_id = b.book_id
GROUP BY b.title, b.author
ORDER BY borrow_count DESC
LIMIT 5;

-- 1. Total fine collection
SELECT 
    SUM(fine_amount) AS total_fine_collected,
    COUNT(*) AS total_fines
FROM fines
WHERE paid_status = 'Paid';

-- 2. Membership type wise member count
SELECT 
    membership_type,
    COUNT(*) AS total_members
FROM members
GROUP BY membership_type
ORDER BY total_members DESC;

-- 3. Category wise issued books count
SELECT 
    b.category,
    COUNT(*) AS total_issued
FROM issue_return i
JOIN books b ON i.book_id = b.book_id
GROUP BY b.category
ORDER BY total_issued DESC;

-- 4. Members who borrowed more than 2 books
SELECT 
    m.name,
    m.membership_type,
    COUNT(*) AS books_borrowed
FROM issue_return i
JOIN members m ON i.member_id = m.member_id
GROUP BY m.name, m.membership_type
HAVING books_borrowed > 2
ORDER BY books_borrowed DESC;

-- 5. Overdue books (return panangatanga)
SELECT 
    m.name,
    m.phone,
    b.title,
    i.due_date,
    DATEDIFF(CURDATE(), i.due_date) AS days_overdue
FROM issue_return i
JOIN members m ON i.member_id = m.member_id
JOIN books b ON i.book_id = b.book_id
WHERE i.status = 'Issued'
AND i.due_date < CURDATE()
ORDER BY days_overdue DESC;

-- 6. Most active member
SELECT 
    m.name,
    m.email,
    COUNT(*) AS total_borrows,
    SUM(COALESCE(f.fine_amount, 0)) AS total_fine_paid
FROM members m
LEFT JOIN issue_return i ON m.member_id = i.member_id
LEFT JOIN fines f ON i.issue_id = f.issue_id
GROUP BY m.name, m.email
ORDER BY total_borrows DESC
LIMIT 5;




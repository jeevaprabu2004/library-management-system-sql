-- Library Management System
-- Database: MySQL 8.0+

CREATE DATABASE IF NOT EXISTS library_management;
USE library_management;

CREATE TABLE IF NOT EXISTS members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20),
    joined_on DATE NOT NULL,
    membership_status ENUM('ACTIVE', 'INACTIVE') NOT NULL DEFAULT 'ACTIVE'
);

CREATE TABLE IF NOT EXISTS books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    author VARCHAR(120) NOT NULL,
    category VARCHAR(80) NOT NULL,
    isbn VARCHAR(20) UNIQUE,
    published_year YEAR,
    total_copies INT NOT NULL DEFAULT 1,
    available_copies INT NOT NULL DEFAULT 1,
    CONSTRAINT chk_total_copies CHECK (total_copies >= 0),
    CONSTRAINT chk_available_copies CHECK (
        available_copies >= 0 AND available_copies <= total_copies
    )
);

CREATE TABLE IF NOT EXISTS loans (
    loan_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    book_id INT NOT NULL,
    borrowed_on DATE NOT NULL,
    due_date DATE NOT NULL,
    returned_on DATE NULL,
    CONSTRAINT fk_loans_member FOREIGN KEY (member_id)
        REFERENCES members(member_id),
    CONSTRAINT fk_loans_book FOREIGN KEY (book_id)
        REFERENCES books(book_id),
    CONSTRAINT chk_loan_dates CHECK (due_date >= borrowed_on),
    CONSTRAINT chk_return_date CHECK (
        returned_on IS NULL OR returned_on >= borrowed_on
    ),
    INDEX idx_loans_member (member_id),
    INDEX idx_loans_book (book_id),
    INDEX idx_loans_due_return (due_date, returned_on)
);

-- View: currently borrowed books and member details.
CREATE OR REPLACE VIEW current_loans AS
SELECT
    l.loan_id,
    m.member_id,
    m.full_name,
    b.book_id,
    b.title,
    l.borrowed_on,
    l.due_date,
    CASE
        WHEN l.due_date < CURRENT_DATE THEN 'OVERDUE'
        ELSE 'ON TIME'
    END AS loan_status
FROM loans l
JOIN members m ON m.member_id = l.member_id
JOIN books b ON b.book_id = l.book_id
WHERE l.returned_on IS NULL;

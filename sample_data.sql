-- Sample data for library_management
USE library_management;

INSERT INTO members (member_id, full_name, email, phone, joined_on, membership_status) VALUES
(1, 'Arun Kumar', 'arun@example.com', '9876500001', '2025-01-10', 'ACTIVE'),
(2, 'Priya Devi', 'priya@example.com', '9876500002', '2025-02-15', 'ACTIVE'),
(3, 'Rahul S', 'rahul@example.com', '9876500003', '2025-03-05', 'ACTIVE'),
(4, 'Meena R', 'meena@example.com', '9876500004', '2025-04-20', 'ACTIVE'),
(5, 'Karthik M', 'karthik@example.com', '9876500005', '2025-05-12', 'INACTIVE'),
(6, 'Divya P', 'divya@example.com', '9876500006', '2025-06-08', 'ACTIVE');

INSERT INTO books (book_id, title, author, category, isbn, published_year, total_copies, available_copies) VALUES
(1, 'Python Basics', 'John Smith', 'Programming', '9780000000001', 2021, 5, 4),
(2, 'SQL for Beginners', 'Jane Wilson', 'Programming', '9780000000002', 2022, 4, 3),
(3, 'Database Design', 'Mark Lee', 'Technology', '9780000000003', 2020, 3, 3),
(4, 'The Alchemist', 'Paulo Coelho', 'Fiction', '9780000000004', 1988, 6, 5),
(5, 'Wings of Fire', 'A. P. J. Abdul Kalam', 'Biography', '9780000000005', 1999, 4, 4),
(6, 'Data Analytics', 'Sarah Brown', 'Technology', '9780000000006', 2023, 3, 2),
(7, 'Clean Code', 'Robert C. Martin', 'Programming', '9780000000007', 2008, 2, 2),
(8, 'Atomic Habits', 'James Clear', 'Self Help', '9780000000008', 2018, 5, 5);

INSERT INTO loans (loan_id, member_id, book_id, borrowed_on, due_date, returned_on) VALUES
(1, 1, 1, '2026-01-02', '2026-01-16', '2026-01-12'),
(2, 2, 2, '2026-01-05', '2026-01-19', NULL),
(3, 1, 4, '2026-02-01', '2026-02-15', '2026-02-14'),
(4, 3, 6, '2026-02-10', '2026-02-24', NULL),
(5, 4, 1, '2026-03-01', '2026-03-15', '2026-03-13'),
(6, 2, 6, '2026-03-05', '2026-03-19', '2026-03-18'),
(7, 5, 5, '2026-03-10', '2026-03-24', '2026-03-22'),
(8, 6, 2, '2026-04-01', '2026-04-15', NULL),
(9, 3, 4, '2026-04-03', '2026-04-17', '2026-04-16'),
(10, 1, 2, '2026-04-05', '2026-04-19', NULL),
(11, 4, 7, '2026-04-07', '2026-04-21', '2026-04-20'),
(12, 6, 1, '2026-05-01', '2026-05-15', NULL);

-- Note: available_copies is sample snapshot data, not automatically maintained
-- by these INSERT statements. Use the transaction examples in README.md
-- when implementing borrow/return operations.

USE library_management;

-- 1. Display all books.
SELECT * FROM books;

-- 2. Find books in the Programming category.
SELECT title, author
FROM books
WHERE category = 'Programming';

-- 3. List books alphabetically.
SELECT title, author
FROM books
ORDER BY title;

-- 4. Count books in each category.
SELECT category, COUNT(*) AS title_count
FROM books
GROUP BY category
ORDER BY title_count DESC;

-- 5. Find books with at least three available copies.
SELECT title, available_copies
FROM books
WHERE available_copies >= 3;

-- 6. Show every loan with the member and book names.
SELECT l.loan_id, m.full_name, b.title, l.borrowed_on, l.due_date, l.returned_on
FROM loans l
INNER JOIN members m ON m.member_id = l.member_id
INNER JOIN books b ON b.book_id = l.book_id
ORDER BY l.borrowed_on;

-- 7. Find members who have never borrowed a book.
SELECT m.member_id, m.full_name
FROM members m
LEFT JOIN loans l ON l.member_id = m.member_id
WHERE l.loan_id IS NULL;

-- 8. Count loans made by each member (including members with zero loans).
SELECT m.member_id, m.full_name, COUNT(l.loan_id) AS total_loans
FROM members m
LEFT JOIN loans l ON l.member_id = m.member_id
GROUP BY m.member_id, m.full_name
ORDER BY total_loans DESC;

-- 9. Find currently borrowed books.
SELECT l.loan_id, m.full_name, b.title, l.due_date
FROM loans l
JOIN members m ON m.member_id = l.member_id
JOIN books b ON b.book_id = l.book_id
WHERE l.returned_on IS NULL;

-- 10. Find overdue books that have not been returned (relative to today).
SELECT l.loan_id, m.full_name, b.title, l.due_date,
       DATEDIFF(CURRENT_DATE, l.due_date) AS days_overdue
FROM loans l
JOIN members m ON m.member_id = l.member_id
JOIN books b ON b.book_id = l.book_id
WHERE l.returned_on IS NULL
  AND l.due_date < CURRENT_DATE
ORDER BY days_overdue DESC;

-- 11. Find the most borrowed books.
SELECT b.book_id, b.title, COUNT(l.loan_id) AS times_borrowed
FROM books b
LEFT JOIN loans l ON l.book_id = b.book_id
GROUP BY b.book_id, b.title
ORDER BY times_borrowed DESC, b.title;

-- 12. Find members who borrowed more than one book.
SELECT m.member_id, m.full_name, COUNT(l.loan_id) AS total_loans
FROM members m
JOIN loans l ON l.member_id = m.member_id
GROUP BY m.member_id, m.full_name
HAVING COUNT(l.loan_id) > 1;

-- 13. Find books borrowed more often than the average number of loans per title.
SELECT b.title, COUNT(l.loan_id) AS total_loans
FROM books b
LEFT JOIN loans l ON l.book_id = b.book_id
GROUP BY b.book_id, b.title
HAVING COUNT(l.loan_id) > (
    SELECT AVG(book_loan_count)
    FROM (
        SELECT COUNT(*) AS book_loan_count
        FROM loans
        GROUP BY book_id
    ) AS loan_counts
);

-- 14. Monthly borrowing report.
SELECT DATE_FORMAT(borrowed_on, '%Y-%m') AS borrow_month,
       COUNT(*) AS total_loans
FROM loans
GROUP BY DATE_FORMAT(borrowed_on, '%Y-%m')
ORDER BY borrow_month;

-- 15. Show the number of active and inactive members.
SELECT membership_status, COUNT(*) AS member_count
FROM members
GROUP BY membership_status;

-- 16. Use a CTE to rank books by popularity.
WITH book_popularity AS (
    SELECT b.book_id, b.title, COUNT(l.loan_id) AS total_loans
    FROM books b
    LEFT JOIN loans l ON l.book_id = b.book_id
    GROUP BY b.book_id, b.title
)
SELECT book_id, title, total_loans,
       DENSE_RANK() OVER (ORDER BY total_loans DESC) AS popularity_rank
FROM book_popularity
ORDER BY popularity_rank, title;

-- 17. Calculate average days taken to return books.
SELECT ROUND(AVG(DATEDIFF(returned_on, borrowed_on)), 1) AS avg_days_to_return
FROM loans
WHERE returned_on IS NOT NULL;

-- 18. Show the current-loan view.
SELECT * FROM current_loans;

-- 19. Find books that have never been borrowed.
SELECT b.book_id, b.title
FROM books b
LEFT JOIN loans l ON l.book_id = b.book_id
WHERE l.loan_id IS NULL;

-- 20. Find the latest loan date for each member.
SELECT m.full_name, MAX(l.borrowed_on) AS latest_borrow_date
FROM members m
LEFT JOIN loans l ON l.member_id = m.member_id
GROUP BY m.member_id, m.full_name
ORDER BY latest_borrow_date DESC;

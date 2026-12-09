# Library Management System using MySQL

A beginner-friendly SQL project that models a library's books, members, and borrowing/return records. It includes sample data and business-focused SQL queries for reporting.

## Project objective

Use a relational database to track library members, book availability, and borrowing activity, then answer common questions with SQL.

## Features

- Store and manage book details.
- Store member information and membership status.
- Record book loans and returns.
- Find currently borrowed and overdue books.
- Identify popular books and frequent borrowers.
- Generate category-wise and monthly reports.

## Database structure

The database contains three main tables:

| Table | Purpose |
|---|---|
| `books` | Book title, author, category, ISBN, and copy counts |
| `members` | Member contact details and membership status |
| `loans` | Borrowing date, due date, and return date |

A loan connects one member to one book. The `current_loans` view lists loans that have not yet been returned.

## Tools and concepts

- MySQL 8.0+
- CREATE DATABASE and CREATE TABLE
- Primary keys, foreign keys, UNIQUE and CHECK constraints
- INSERT, SELECT, UPDATE, DELETE
- WHERE, ORDER BY, GROUP BY and HAVING
- COUNT, AVG and other aggregate functions
- INNER JOIN and LEFT JOIN
- Subqueries and Common Table Expressions (CTEs)
- Views, indexes, date functions, and window functions

## How to run

1. Install MySQL 8.0+ and open MySQL Workbench or the MySQL command-line client.
2. Run `database.sql` to create the database, tables, indexes, and view.
3. Run `sample_data.sql` to insert the fictional sample records.
4. Run `analysis_queries.sql` to explore the questions and reports.

Example using the MySQL command line:

```bash
mysql -u root -p < database.sql
mysql -u root -p < sample_data.sql
mysql -u root -p < analysis_queries.sql
```

## Example business questions

1. Which books belong to the Programming category?
2. How many loans has each member made?
3. Which books are currently borrowed?
4. Which unreturned loans are overdue?
5. Which books are borrowed most often?
6. How many loans were created each month?
7. Which members have never borrowed a book?

## Borrow and return workflow

The SQL files demonstrate database analysis. In a real application, borrowing and returning should update the copy count in a transaction. For example, after validating that a copy is available, an application can create a loan and decrement `available_copies` in the same transaction. On return, it should set `returned_on` and increment the count in one transaction. Prevent duplicate returns and ensure the count never exceeds `total_copies`.

## Repository files

- `database.sql` – database schema, constraints, indexes, and view.
- `sample_data.sql` – fictional sample members, books, and loans.
- `analysis_queries.sql` – 20 SQL practice and reporting queries.
- `INSIGHTS.md` – example observations and dataset limitations.

## Data note

All sample records are fictional and provided for learning purposes.

## Author

Jeeva Prabu

GitHub: [jeevaprabu2004](https://github.com/jeevaprabu2004)

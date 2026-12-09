<div align="center">

# Library Management System

### SQL · MySQL 8.0+ · Relational Database Project

A database project for organizing library books, members, and borrowing records, with SQL queries for circulation and reporting.

<img src="https://img.shields.io/badge/Database-MySQL%208.0%2B-4479A1?style=flat-square&logo=mysql&logoColor=white" alt="MySQL"/>
<img src="https://img.shields.io/badge/Language-SQL-336791?style=flat-square" alt="SQL"/>
<img src="https://img.shields.io/badge/Data-Fictional-lightgrey?style=flat-square" alt="Fictional sample data"/>

[Repository](https://github.com/jeevaprabu2004/library-management-system-sql) · [Author](https://github.com/jeevaprabu2004)

</div>

---

## Project Overview

This project models a small library database. It stores book and member information, records book loans and returns, and uses SQL queries to answer common library-management questions.

**Objective:** Practice relational database design and SQL reporting with a clear, realistic learning scenario.

## Main Features

- Store book details, authors, categories, and copy counts
- Maintain library member records and membership status
- Record borrowing dates, due dates, and returns
- Identify currently borrowed and overdue books
- Compare borrowing activity across books and members
- Generate category-wise and monthly summaries

## Database Design

The database contains three main tables:

| Table | Purpose |
|---|---|
| `books` | Book details and copy availability |
| `members` | Member contact details and membership status |
| `loans` | Book borrowing, due dates, and return records |

The `loans` table connects members and books through foreign keys. The `current_loans` view displays records that have not yet been returned.

## SQL Concepts Practiced

- CREATE DATABASE and CREATE TABLE
- Primary keys, foreign keys, UNIQUE and CHECK constraints
- INSERT, SELECT, UPDATE, and DELETE
- WHERE, ORDER BY, GROUP BY, and HAVING
- Aggregate functions such as COUNT and AVG
- INNER JOIN and LEFT JOIN
- Subqueries and Common Table Expressions (CTEs)
- Views, indexes, and date functions
- Window functions and ranking

## Example Questions

1. Which books are in the Programming category?
2. How many books has each member borrowed?
3. Which books are currently on loan?
4. Which unreturned books are overdue?
5. Which titles are borrowed most often?
6. How many loans are created each month?
7. Which members have never borrowed a book?
8. Which books have never been borrowed?

## Repository Structure

```text
library-management-system-sql/
├── database.sql
├── sample_data.sql
├── analysis_queries.sql
├── INSIGHTS.md
└── README.md
```

| File | Description |
|---|---|
| `database.sql` | Creates the database, tables, indexes, and current-loans view |
| `sample_data.sql` | Inserts fictional books, members, and loan records |
| `analysis_queries.sql` | Includes 20 SQL practice and reporting queries |
| `INSIGHTS.md` | Example observations and dataset limitations |

## Getting Started

### Requirements

- MySQL 8.0 or later
- MySQL Workbench or MySQL command-line client

### Clone the repository

```bash
git clone https://github.com/jeevaprabu2004/library-management-system-sql.git
cd library-management-system-sql
```

### Run the SQL files

Execute these files in order:

1. `database.sql`
2. `sample_data.sql`
3. `analysis_queries.sql`

Using the MySQL command line:

```bash
mysql -u root -p < database.sql
mysql -u root -p < sample_data.sql
mysql -u root -p < analysis_queries.sql
```

## Important Notes

- All sample records are fictional and provided for learning.
- The overdue-books query uses `CURRENT_DATE`, so its results change depending on the day it is run.
- The sample `available_copies` values are a static snapshot. The SQL scripts do not automatically change copy counts when a loan is created or returned.
- In a production application, borrowing and return operations should update loan records and copy counts together in a database transaction.

## Skills Demonstrated

MySQL · SQL querying · Relational database design · Joins · Data aggregation · Reporting

## Author

**Jeeva Prabu** · ECE Graduate, 2026

[GitHub Profile](https://github.com/jeevaprabu2004) · [LinkedIn](https://www.linkedin.com/in/jeeva-prabu-b79a17353) · [Email](mailto:jeevaprabu2004@gmail.com)

---

<div align="center">

Built as a hands-on SQL learning and portfolio project.

</div>

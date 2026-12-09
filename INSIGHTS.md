# Sample Data Insights

These observations are based on the small fictional dataset included in this repository. They are examples for practicing SQL, not claims about a real library.

1. **Programming is a represented category:** the sample catalog includes several programming titles, making it useful to practice category-level grouping.
2. **Borrowing activity varies by member:** the loan history can be grouped by member to compare borrowing frequency.
3. **Some loans are still open:** records with a NULL `returned_on` value represent books that have not yet been returned.
4. **Popular titles can be identified:** counting loans by `book_id` provides a simple popularity measure.
5. **Monthly activity can be tracked:** grouping `borrowed_on` by year and month creates a basic circulation report.

## How to reproduce

Run `database.sql`, then `sample_data.sql`, and execute the statements in `analysis_queries.sql` using MySQL 8.0+. The overdue query uses `CURRENT_DATE`, so its output changes over time.

## Limitations

- The dataset is fictional and intentionally small.
- The sample `available_copies` values are a snapshot; the sample INSERT statements do not automatically update stock when a loan is created or returned.
- This project does not implement an application, authentication, fines, or automated notifications.

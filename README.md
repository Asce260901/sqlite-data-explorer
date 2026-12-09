# SQLite Data Explorer

A SQL analytics project that answers four business questions against a small relational database (departments, employees, customers, products, orders, and order items) and writes up what the results mean.

## Business Questions Answered

1. Who are the top 5 customers by total spend?
2. How much revenue does each product category bring in?
3. Which employees earn more than their department's average salary?
4. Which cities have the most Gold-level customers?

## Skills Used

- **SQL / SQLite** - `SELECT`, `WHERE`, `ORDER BY`, `LIMIT`
- **Aggregation** - `COUNT`, `SUM`, `AVG`, `ROUND`, `GROUP BY`, conditional `CASE WHEN` counts
- **Multi-table joins** across the customers, orders, order items, and products tables
- **Subquery as a derived table** - joining each employee to their department's average salary
- **Data analysis and reporting** - turning query output into plain-language findings in `INSIGHTS.md`

## Files

- `bais_sqlite_lab.db` - SQLite database
- `challenge.sql` - the four queries
- `SQLite_Coding_Challenge_Instructions.txt` - the assignment brief
- `INSIGHTS.md` - findings for each question (for example, Electronics is about two-thirds of revenue, and every Gold customer is in Tampa)

## How to Run

```bash
git clone https://github.com/Asce260901/sqlite-data-explorer.git
cd sqlite-data-explorer
sqlite3 bais_sqlite_lab.db < challenge.sql
```

You can also open `bais_sqlite_lab.db` in VS Code with a SQLite extension and run the queries from `challenge.sql`.

## Author

Alejandro Martinez  
Business Analytics & Information Systems | University of South Florida  
GitHub: [Asce260901](https://github.com/Asce260901)

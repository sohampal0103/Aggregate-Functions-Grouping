# Task 4: Aggregate Functions and Grouping

This folder contains a tiny dataset (`sales`) and example SQL queries demonstrating:
- Aggregate functions: `SUM`, `COUNT`, `AVG`
- Grouping with `GROUP BY`
- Group filters with `HAVING`

Two variants are provided: SQLite and MySQL.

## Files
- `sql/schema_sqlite.sql` — SQLite schema for the `sales` table.
- `sql/schema_mysql.sql` — MySQL schema for the `sales` table.
- `sql/seed.sql` — Sample data valid for both engines.
- `sql/queries_sqlite.sql` — Example aggregate queries for SQLite.
- `sql/queries_mysql.sql` — Example aggregate queries for MySQL.

## Run with DB Browser for SQLite
1. Open DB Browser for SQLite.
2. Create New Database or open an in-memory DB.
3. Execute SQL and run `sql/schema_sqlite.sql`.
4. Execute SQL and run `sql/seed.sql`.
5. Execute SQL and run queries from `sql/queries_sqlite.sql`.

Notes for SQLite:
- Dates are stored as text `YYYY-MM-DD`, so month grouping uses `substr(order_date, 1, 7)`.

## Run with MySQL Workbench
1. Open MySQL Workbench and connect to your server.
2. Create a schema (database), e.g., `CREATE DATABASE task4; USE task4;`.
3. Run `sql/schema_mysql.sql`.
4. Run `sql/seed.sql`.
5. Run queries from `sql/queries_mysql.sql`.

Notes for MySQL:
- Month grouping uses `DATE_FORMAT(order_date, '%Y-%m')`.

## Learning Checklist
- [x] Apply aggregate functions on numeric columns (`SUM(quantity * unit_price)`, `AVG(unit_price)`).
- [x] Use `GROUP BY` to categorize (by `region`, `product`, month).
- [x] Filter groups using `HAVING` (`HAVING SUM(...) > ...`).

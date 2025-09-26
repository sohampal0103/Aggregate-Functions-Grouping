-- SQLite schema for Task 4: Aggregate Functions and Grouping
DROP TABLE IF EXISTS sales;
CREATE TABLE sales (
  id INTEGER PRIMARY KEY,
  order_date TEXT NOT NULL, -- ISO date string 'YYYY-MM-DD'
  region TEXT NOT NULL,
  product TEXT NOT NULL,
  quantity INTEGER NOT NULL,
  unit_price REAL NOT NULL
);

-- MySQL schema for Task 4: Aggregate Functions and Grouping
DROP TABLE IF EXISTS sales;
CREATE TABLE sales (
  id INT PRIMARY KEY,
  order_date DATE NOT NULL,
  region VARCHAR(50) NOT NULL,
  product VARCHAR(100) NOT NULL,
  quantity INT NOT NULL,
  unit_price DECIMAL(10,2) NOT NULL
);

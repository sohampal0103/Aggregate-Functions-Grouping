-- Aggregate queries (SQLite)

-- 1) Total revenue overall
-- revenue = quantity * unit_price
SELECT ROUND(SUM(quantity * unit_price), 2) AS total_revenue
FROM sales;

-- 2) Orders count per region
SELECT region, COUNT(*) AS orders_count
FROM sales
GROUP BY region
ORDER BY orders_count DESC;

-- 3) Average unit price per product
SELECT product, ROUND(AVG(unit_price), 2) AS avg_unit_price
FROM sales
GROUP BY product
ORDER BY avg_unit_price DESC;

-- 4) Monthly revenue (group by month)
-- SQLite stores dates as TEXT; substr to YYYY-MM
SELECT substr(order_date, 1, 7) AS month, ROUND(SUM(quantity * unit_price), 2) AS revenue
FROM sales
GROUP BY substr(order_date, 1, 7)
ORDER BY month;

-- 5) Regions with revenue over 300 (HAVING)
SELECT region, ROUND(SUM(quantity * unit_price), 2) AS revenue
FROM sales
GROUP BY region
HAVING SUM(quantity * unit_price) > 300
ORDER BY revenue DESC;

-- 6) Top product by quantity per region (GROUP BY + aggregate)
SELECT region, product, SUM(quantity) AS total_qty
FROM sales
GROUP BY region, product
ORDER BY region, total_qty DESC;

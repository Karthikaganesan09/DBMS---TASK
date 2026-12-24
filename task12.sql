USE shopease;
-- Q1 Products costing more than 500, costliest first
SELECT product_name, price FROM product WHERE price > 500 ORDER BY price DESC;
-- Q2 Number of orders in each status
SELECT status, COUNT(*) AS total FROM orders GROUP BY status;
-- Q3 Categories with more than 2 products
SELECT category_id, COUNT(*) AS products FROM product GROUP BY category_id HAVING COUNT(*) > 2;
-- Q4 Price statistics
SELECT COUNT(*) AS n, MIN(price) AS lowest, MAX(price) AS highest, ROUND(AVG(price),2) AS average, SUM(stock) AS total_stock FROM product;

USE shopease;
-- Q1 Join: sales by category (cancelled orders excluded)
SELECT c.category_name, SUM(i.quantity*i.unit_price) AS sales FROM order_item i JOIN orders o USING(order_id) JOIN product p USING(product_id) JOIN category c USING(category_id) WHERE o.status <> 'CANCELLED' GROUP BY c.category_name ORDER BY sales DESC;
-- Q2 Left join: products never ordered
SELECT p.product_name FROM product p LEFT JOIN order_item i USING(product_id) WHERE i.order_id IS NULL;
-- Q3 Set operation: products in a cart or ordered in quantity 3
SELECT product_id FROM cart_item UNION SELECT product_id FROM order_item WHERE quantity = 3 ORDER BY product_id;
-- Q4 Nested query: products priced above average
SELECT product_name, price FROM product WHERE price > (SELECT AVG(price) FROM product);
-- Q5 View: order totals
CREATE OR REPLACE VIEW order_total AS SELECT order_id, SUM(quantity*unit_price) AS total FROM order_item GROUP BY order_id;
SELECT * FROM order_total ORDER BY total DESC LIMIT 5;

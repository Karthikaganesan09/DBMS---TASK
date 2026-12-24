-- Demonstration of 2NF in a separate practice database
CREATE DATABASE IF NOT EXISTS shopease_practice; USE shopease_practice;
CREATE TABLE orders_2nf (order_id INT PRIMARY KEY, customer_name VARCHAR(60), email VARCHAR(80));
CREATE TABLE product_2nf (product_name VARCHAR(80) PRIMARY KEY, category VARCHAR(40), price DECIMAL(10,2));
CREATE TABLE order_item_2nf (order_id INT, product_name VARCHAR(80), qty INT, PRIMARY KEY (order_id, product_name));

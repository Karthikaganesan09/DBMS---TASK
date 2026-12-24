-- Relational schema (tables are built in Week 9, constraints in Week 10)
CREATE DATABASE shopease;
USE shopease;
CREATE TABLE customer (customer_id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(60) NOT NULL, email VARCHAR(80) NOT NULL, phone CHAR(10) NOT NULL);
CREATE TABLE pincode (pincode CHAR(6) PRIMARY KEY, city VARCHAR(40) NOT NULL, state VARCHAR(40) NOT NULL);
CREATE TABLE address (address_id INT AUTO_INCREMENT PRIMARY KEY, customer_id INT NOT NULL, street VARCHAR(100) NOT NULL, pincode CHAR(6) NOT NULL);
CREATE TABLE category (category_id INT AUTO_INCREMENT PRIMARY KEY, category_name VARCHAR(40) NOT NULL);
CREATE TABLE product (product_id INT AUTO_INCREMENT PRIMARY KEY, category_id INT NOT NULL, product_name VARCHAR(80) NOT NULL, price DECIMAL(10,2) NOT NULL, stock INT NOT NULL);
CREATE TABLE cart_item (customer_id INT NOT NULL, product_id INT NOT NULL, quantity INT NOT NULL, PRIMARY KEY (customer_id, product_id));
CREATE TABLE orders (order_id INT AUTO_INCREMENT PRIMARY KEY, address_id INT NOT NULL, order_date DATE NOT NULL, status VARCHAR(12) NOT NULL);
CREATE TABLE order_item (order_id INT NOT NULL, product_id INT NOT NULL, quantity INT NOT NULL, unit_price DECIMAL(10,2) NOT NULL, PRIMARY KEY (order_id, product_id));
CREATE TABLE payment (payment_id INT AUTO_INCREMENT PRIMARY KEY, order_id INT NOT NULL, method VARCHAR(10) NOT NULL, amount DECIMAL(10,2) NOT NULL, status VARCHAR(10) NOT NULL);
CREATE TABLE delivery (delivery_id INT AUTO_INCREMENT PRIMARY KEY, order_id INT NOT NULL, partner VARCHAR(40) NOT NULL, delivered_on DATE NULL);

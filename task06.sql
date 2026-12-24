-- 3NF: remove transitive dependencies (practice database from Week 5)
USE shopease_practice;
CREATE TABLE customer_3nf (email VARCHAR(80) PRIMARY KEY, customer_name VARCHAR(60));
CREATE TABLE pincode_3nf (pincode CHAR(6) PRIMARY KEY, city VARCHAR(40), state VARCHAR(40));
ALTER TABLE orders_2nf DROP COLUMN customer_name, ADD FOREIGN KEY (email) REFERENCES customer_3nf(email);

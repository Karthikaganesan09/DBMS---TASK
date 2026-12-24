-- Run one at a time after Weeks 9-15. All except TC05 should fail.
USE shopease;
-- TC01: Duplicate email is rejected
INSERT INTO customer(name,email,phone) VALUES ('X','arun@example.com','9111111111');
-- TC02: Negative price is rejected
INSERT INTO product(category_id,product_name,price) VALUES (1,'X',-5);
-- TC03: Unknown category is rejected
INSERT INTO product(category_id,product_name,price) VALUES (99,'X',5);
-- TC04: Order above stock is rejected
CALL place_order(1,5,500,@x);
-- TC05: Valid order is accepted
CALL place_order(2,3,1,@x);
-- TC06: Delivered order cannot be cancelled
UPDATE orders SET status='CANCELLED' WHERE order_id=1;
-- TC07: Invalid payment method is rejected
UPDATE payment SET method='CASHX' WHERE order_id=1;

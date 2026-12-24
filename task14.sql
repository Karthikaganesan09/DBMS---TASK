USE shopease;
DELIMITER //
-- Order processing and inventory: place a one-product order safely
CREATE PROCEDURE place_order(IN p_address INT, IN p_product INT, IN p_qty INT, OUT p_order INT)
BEGIN
  DECLARE v_price DECIMAL(10,2); DECLARE v_stock INT;
  DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
  START TRANSACTION;
  SELECT price, stock INTO v_price, v_stock FROM product WHERE product_id = p_product FOR UPDATE;
  IF v_price IS NULL THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Product not found'; END IF;
  IF p_qty <= 0 OR v_stock < p_qty THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid quantity or not enough stock'; END IF;
  INSERT INTO orders(address_id, order_date) VALUES (p_address, CURDATE());
  SET p_order = LAST_INSERT_ID();
  INSERT INTO order_item VALUES (p_order, p_product, p_qty, v_price);
  UPDATE product SET stock = stock - p_qty WHERE product_id = p_product;
  COMMIT;
END //
CREATE FUNCTION order_value(p_order INT) RETURNS DECIMAL(10,2) READS SQL DATA
BEGIN
  RETURN (SELECT COALESCE(SUM(quantity*unit_price),0) FROM order_item WHERE order_id = p_order);
END //
DELIMITER ;
CALL place_order(1, 1, 2, @id);
SELECT @id AS new_order, order_value(@id) AS value;
SELECT product_name, stock FROM product WHERE product_id = 1;

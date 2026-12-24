USE shopease;
CREATE TABLE order_audit (audit_id INT AUTO_INCREMENT PRIMARY KEY, order_id INT, old_status VARCHAR(12), new_status VARCHAR(12), changed_at DATETIME DEFAULT CURRENT_TIMESTAMP);
DELIMITER //
CREATE TRIGGER order_status_log AFTER UPDATE ON orders FOR EACH ROW
BEGIN
  IF OLD.status <> NEW.status THEN
    INSERT INTO order_audit(order_id, old_status, new_status) VALUES (OLD.order_id, OLD.status, NEW.status);
  END IF;
END //
CREATE TRIGGER block_cancel_delivered BEFORE UPDATE ON orders FOR EACH ROW
BEGIN
  IF OLD.status = 'DELIVERED' AND NEW.status = 'CANCELLED' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Delivered order cannot be cancelled';
  END IF;
END //
CREATE PROCEDURE low_stock_report()
BEGIN
  DECLARE done INT DEFAULT 0; DECLARE v_name VARCHAR(80); DECLARE v_stock INT; DECLARE v_text TEXT DEFAULT '';
  DECLARE cur CURSOR FOR SELECT product_name, stock FROM product WHERE stock < 10 ORDER BY product_id;
  DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;
  OPEN cur;
  read_loop: LOOP
    FETCH cur INTO v_name, v_stock;
    IF done THEN LEAVE read_loop; END IF;
    SET v_text = CONCAT(v_text, v_name, ' (', v_stock, '); ');
  END LOOP;
  CLOSE cur;
  SELECT v_text AS low_stock_products;
END //
DELIMITER ;
UPDATE orders SET status = 'SHIPPED' WHERE order_id = 4;
SELECT order_id, old_status, new_status FROM order_audit;
CALL low_stock_report();

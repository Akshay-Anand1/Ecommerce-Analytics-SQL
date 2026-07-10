
DELIMITER //
CREATE TRIGGER reduce_stock
AFTER INSERT ON OrderItems
FOR EACH ROW
BEGIN
UPDATE Products
SET stock=stock-NEW.quantity
WHERE product_id=NEW.product_id;
END//
DELIMITER ;

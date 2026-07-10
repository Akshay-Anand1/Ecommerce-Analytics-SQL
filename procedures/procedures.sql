
DELIMITER //
CREATE PROCEDURE GetTopCustomers()
BEGIN
SELECT full_name,total_spent
FROM CustomerOrderSummary
ORDER BY total_spent DESC;
END//
DELIMITER ;

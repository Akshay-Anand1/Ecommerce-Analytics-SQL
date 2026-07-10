
CREATE VIEW CustomerOrderSummary AS
SELECT u.user_id,u.full_name,COUNT(o.order_id) total_orders,
COALESCE(SUM(o.total_amount),0) total_spent
FROM Users u
LEFT JOIN Orders o ON u.user_id=o.user_id
GROUP BY u.user_id;

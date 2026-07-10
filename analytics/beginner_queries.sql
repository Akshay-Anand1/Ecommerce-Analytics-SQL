
-- Basic customer summary
SELECT u.user_id,
       u.full_name,
       u.email,
       COUNT(o.order_id) AS total_orders,
       COALESCE(SUM(o.total_amount), 0) AS total_spent
FROM Users u
LEFT JOIN Orders o ON u.user_id = o.user_id
GROUP BY u.user_id, u.full_name, u.email;

-- Products by category with available stock
SELECT c.category_name,
       p.product_name,
       p.price,
       p.stock
FROM Products p
JOIN Categories c ON p.category_id = c.category_id
ORDER BY c.category_name, p.product_name;

-- Recent orders with customer and order status
SELECT o.order_id,
       u.full_name,
       o.order_date,
       o.total_amount,
       o.status
FROM Orders o
JOIN Users u ON o.user_id = u.user_id
ORDER BY o.order_date DESC;

-- Average product price by category
SELECT c.category_name,
       ROUND(AVG(p.price), 2) AS avg_price,
       COUNT(p.product_id) AS product_count
FROM Products p
JOIN Categories c ON p.category_id = c.category_id
GROUP BY c.category_name;

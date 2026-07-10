
-- Top customers by revenue and order count
SELECT u.user_id,
       u.full_name,
       COUNT(o.order_id) AS order_count,
       ROUND(SUM(o.total_amount), 2) AS total_revenue
FROM Users u
JOIN Orders o ON u.user_id = o.user_id
GROUP BY u.user_id, u.full_name
ORDER BY total_revenue DESC;

-- Product sales performance with CTE
WITH ProductSales AS (
    SELECT product_id,
           SUM(quantity) AS total_quantity_sold,
           SUM(quantity * unit_price) AS total_revenue
    FROM OrderItems
    GROUP BY product_id
)
SELECT p.product_name,
       COALESCE(ps.total_quantity_sold, 0) AS total_quantity_sold,
       COALESCE(ps.total_revenue, 0) AS total_revenue,
       p.stock
FROM Products p
LEFT JOIN ProductSales ps ON p.product_id = ps.product_id
ORDER BY total_quantity_sold DESC;

-- Category performance and average product price
SELECT c.category_name,
       COUNT(DISTINCT p.product_id) AS products_in_category,
       ROUND(AVG(p.price), 2) AS avg_price,
       ROUND(COALESCE(SUM(oi.quantity * oi.unit_price), 0), 2) AS category_revenue
FROM Categories c
LEFT JOIN Products p ON c.category_id = p.category_id
LEFT JOIN OrderItems oi ON p.product_id = oi.product_id
GROUP BY c.category_name
ORDER BY category_revenue DESC;

-- Low stock alert with window rank for the most expensive products
SELECT p.product_name,
       c.category_name,
       p.price,
       p.stock,
       RANK() OVER (PARTITION BY c.category_name ORDER BY p.price DESC) AS price_rank_in_category
FROM Products p
JOIN Categories c ON p.category_id = c.category_id
WHERE p.stock < 20
ORDER BY c.category_name, price_rank_in_category;

-- Monthly revenue trend
SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS month,
       ROUND(SUM(o.total_amount), 2) AS total_revenue,
       COUNT(DISTINCT o.order_id) AS total_orders
FROM Orders o
GROUP BY month
ORDER BY month;

-- Best-selling categories by units sold
SELECT c.category_name,
       COALESCE(SUM(oi.quantity), 0) AS total_units_sold,
       ROUND(COALESCE(SUM(oi.quantity * oi.unit_price), 0), 2) AS total_category_revenue
FROM Categories c
LEFT JOIN Products p ON c.category_id = p.category_id
LEFT JOIN OrderItems oi ON p.product_id = oi.product_id
GROUP BY c.category_name
ORDER BY total_units_sold DESC;

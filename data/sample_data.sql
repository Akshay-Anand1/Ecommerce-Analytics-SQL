
INSERT INTO Categories(category_name) VALUES
('Electronics'),('Fashion'),('Books');

INSERT INTO Sellers(seller_name,city,rating) VALUES
('TechWorld','Delhi',4.8),
('Fashion Hub','Mumbai',4.6);

INSERT INTO Users(full_name,email,phone,city) VALUES
('Akshay Anand','akshay@example.com','9999999999','Delhi'),
('Riya Sharma','riya@example.com','8888888888','Pune');

INSERT INTO Products(seller_id,category_id,product_name,price,stock) VALUES
(1,1,'Wireless Mouse',799,100),
(1,1,'Mechanical Keyboard',2999,50),
(2,2,'Denim Jacket',1999,80);

INSERT INTO Orders(user_id,order_date,total_amount,status)
VALUES(1,NOW(),3798,'Delivered');

INSERT INTO OrderItems(order_id,product_id,quantity,unit_price)
VALUES(1,1,1,799),(1,2,1,2999);

INSERT INTO Payments(order_id,payment_method,payment_status)
VALUES(1,'UPI','SUCCESS');

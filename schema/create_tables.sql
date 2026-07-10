
CREATE DATABASE ecommerce_analytics;
USE ecommerce_analytics;

CREATE TABLE Users(
 user_id INT AUTO_INCREMENT PRIMARY KEY,
 full_name VARCHAR(100),
 email VARCHAR(100) UNIQUE,
 phone VARCHAR(20),
 city VARCHAR(100),
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Sellers(
 seller_id INT AUTO_INCREMENT PRIMARY KEY,
 seller_name VARCHAR(100),
 city VARCHAR(100),
 rating DECIMAL(3,2)
);

CREATE TABLE Categories(
 category_id INT AUTO_INCREMENT PRIMARY KEY,
 category_name VARCHAR(100)
);

CREATE TABLE Products(
 product_id INT AUTO_INCREMENT PRIMARY KEY,
 seller_id INT,
 category_id INT,
 product_name VARCHAR(200),
 price DECIMAL(10,2),
 stock INT,
 FOREIGN KEY(seller_id) REFERENCES Sellers(seller_id),
 FOREIGN KEY(category_id) REFERENCES Categories(category_id)
);

CREATE TABLE Orders(
 order_id INT AUTO_INCREMENT PRIMARY KEY,
 user_id INT,
 order_date DATETIME,
 total_amount DECIMAL(10,2),
 status VARCHAR(30),
 FOREIGN KEY(user_id) REFERENCES Users(user_id)
);

CREATE TABLE OrderItems(
 order_item_id INT AUTO_INCREMENT PRIMARY KEY,
 order_id INT,
 product_id INT,
 quantity INT,
 unit_price DECIMAL(10,2),
 FOREIGN KEY(order_id) REFERENCES Orders(order_id),
 FOREIGN KEY(product_id) REFERENCES Products(product_id)
);

CREATE TABLE Payments(
 payment_id INT AUTO_INCREMENT PRIMARY KEY,
 order_id INT,
 payment_method VARCHAR(30),
 payment_status VARCHAR(30),
 FOREIGN KEY(order_id) REFERENCES Orders(order_id)
);

CREATE TABLE Reviews(
 review_id INT AUTO_INCREMENT PRIMARY KEY,
 user_id INT,
 product_id INT,
 rating INT,
 review_text TEXT,
 FOREIGN KEY(user_id) REFERENCES Users(user_id),
 FOREIGN KEY(product_id) REFERENCES Products(product_id)
);

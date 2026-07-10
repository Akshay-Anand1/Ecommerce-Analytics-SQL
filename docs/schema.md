# Schema Overview

This project uses a relational e-commerce schema that models customers, sellers, products, orders, and analytics.

## Core tables and relationships

- `Users`
  - stores customer profiles
  - primary key: `user_id`

- `Sellers`
  - stores seller information
  - primary key: `seller_id`

- `Categories`
  - stores product categories
  - primary key: `category_id`

- `Products`
  - stores catalog items
  - primary key: `product_id`
  - foreign keys:
    - `seller_id` → `Sellers.seller_id`
    - `category_id` → `Categories.category_id`

- `Orders`
  - stores order headers
  - primary key: `order_id`
  - foreign key:
    - `user_id` → `Users.user_id`

- `OrderItems`
  - stores individual products within an order
  - primary key: `order_item_id`
  - foreign keys:
    - `order_id` → `Orders.order_id`
    - `product_id` → `Products.product_id`

- `Payments`
  - stores payment details for each order
  - primary key: `payment_id`
  - foreign key:
    - `order_id` → `Orders.order_id`

- `Reviews`
  - stores customer ratings and reviews
  - primary key: `review_id`
  - foreign keys:
    - `user_id` → `Users.user_id`
    - `product_id` → `Products.product_id`

## Additional database structures

- `views/CustomerOrderSummary`
  - aggregates customer order counts and total spending

- `triggers/reduce_stock`
  - updates `Products.stock` automatically after an `OrderItems` insert

- `procedures/GetTopCustomers()`
  - returns the top customers by total spending

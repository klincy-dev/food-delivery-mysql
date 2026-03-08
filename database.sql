-- ================================
-- FOOD DELIVERY DATABASE PROJECT
-- ================================

-- 1 CREATE DATABASE
CREATE DATABASE food_delivery_system;
USE food_delivery_system;

-- ================================
-- 2 CREATE TABLES
-- ================================

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    phone VARCHAR(15),
    address VARCHAR(100)
);

CREATE TABLE restaurants (
    restaurant_id INT AUTO_INCREMENT PRIMARY KEY,
    restaurant_name VARCHAR(50),
    location VARCHAR(100)
);

CREATE TABLE menu (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    restaurant_id INT,
    item_name VARCHAR(50),
    price DECIMAL(10,2),
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id)
);

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATETIME,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    item_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (item_id) REFERENCES menu(item_id)
);

CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    payment_method VARCHAR(20),
    payment_status VARCHAR(20),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

-- ================================
-- 3 INSERT DATA
-- ================================

INSERT INTO customers (name, phone, address) VALUES
('Arun','9876543210','Chennai'),
('Ravi','9876543211','Coimbatore'),
('Priya','9876543212','Madurai');

INSERT INTO restaurants (restaurant_name, location) VALUES
('Pizza Palace','Chennai'),
('Burger Hub','Coimbatore'),
('South Spice','Madurai');

INSERT INTO menu (restaurant_id, item_name, price) VALUES
(1,'Margherita Pizza',250),
(1,'Veg Pizza',300),
(2,'Chicken Burger',150),
(2,'Veg Burger',120),
(3,'Dosa',80),
(3,'Idli',60);

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1,NOW(),250),
(2,NOW(),150),
(3,NOW(),80);

INSERT INTO order_items (order_id, item_id, quantity) VALUES
(1,1,1),
(2,3,1),
(3,5,1);

INSERT INTO payments (order_id, payment_method, payment_status) VALUES
(1,'UPI','Completed'),
(2,'Card','Completed'),
(3,'Cash','Pending');

-- ================================
-- 4 VIEW DATA
-- ================================

SELECT * FROM customers;
SELECT * FROM restaurants;
SELECT * FROM menu;
SELECT * FROM orders;
SELECT * FROM order_items;
SELECT * FROM payments;

-- ================================
-- 5 JOIN QUERIES
-- ================================

-- Customer Orders
SELECT c.name, o.order_id, o.total_amount
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id;

-- Restaurant Menu
SELECT r.restaurant_name, m.item_name, m.price
FROM restaurants r
JOIN menu m ON r.restaurant_id = m.restaurant_id;

-- Full Order Details
SELECT c.name, r.restaurant_name, m.item_name, oi.quantity
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN menu m ON oi.item_id = m.item_id
JOIN restaurants r ON m.restaurant_id = r.restaurant_id;

-- ================================
-- END OF PROJECT
-- ================================
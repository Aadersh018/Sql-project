CREATE DATABASE foodhub;
USE foodhub;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE restaurants (
    restaurant_id INT PRIMARY KEY AUTO_INCREMENT,
    restaurant_name VARCHAR(100),
    location VARCHAR(100)
);

CREATE TABLE food_items (
    food_id INT PRIMARY KEY AUTO_INCREMENT,
    food_name VARCHAR(100),
    price DECIMAL(10,2),
    restaurant_id INT,
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    food_id INT,
    quantity INT,
    total_price DECIMAL(10,2),
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (food_id) REFERENCES food_items(food_id)
);

INSERT INTO customers (name, email, city)
VALUES
('Aadersh Kumar', 'aadersh@gmail.com', 'Jamshedpur'),
('Rahul Singh', 'rahul@gmail.com', 'Delhi');

INSERT INTO restaurants (restaurant_name, location)
VALUES
('Pizza Hub', 'Delhi'),
('Burger Point', 'Mumbai');

INSERT INTO food_items (food_name, price, restaurant_id)
VALUES
('Veg Pizza', 299, 1),
('Cheese Burger', 149, 2);

INSERT INTO orders (customer_id, food_id, quantity, total_price, order_date)
VALUES
(1, 1, 2, 598, '2026-05-18'),
(2, 2, 1, 149, '2026-05-18');

SELECT customers.name, food_items.food_name, orders.quantity, orders.total_price
FROM orders
JOIN customers ON orders.customer_id = customers.customer_id
JOIN food_items ON orders.food_id = food_items.food_id;

SELECT SUM(total_price) AS total_revenue
FROM orders;

SELECT food_name, price
FROM food_items
ORDER BY price DESC
LIMIT 1;
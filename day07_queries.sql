
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    email VARCHAR(100),
    age INT
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock INT
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    product_id INT REFERENCES products(product_id),
    quantity INT,
    order_date DATE,
    total_amount DECIMAL(10,2)
);

INSERT INTO customers
(customer_name, city, email, age)
VALUES
('Rahul Sharma', 'Pune', 'rahul@gmail.com', 25),
('Priya Patil', 'Mumbai', 'priya@gmail.com', 23),
('Amit Verma', 'Nagpur', 'amit@gmail.com', 28),
('Sneha Joshi', 'Pune', 'sneha@gmail.com', 24),
('Rohit Deshmukh', 'Nashik', 'rohit@gmail.com', 30),
('Neha Kulkarni', 'Mumbai', 'neha@gmail.com', 26),
('Karan Shah', 'Pune', 'karan@gmail.com', 27),
('Pooja More', 'Nagpur', 'pooja@gmail.com', 22);


INSERT INTO products
(product_name, category, price, stock)
VALUES
('Laptop', 'Electronics', 55000, 10),
('Mobile', 'Electronics', 20000, 15),
('Headphones', 'Accessories', 2500, 30),
('Keyboard', 'Accessories', 1500, 20),
('Mouse', 'Accessories', 800, 40),
('Monitor', 'Electronics', 12000, 12),
('Smart Watch', 'Electronics', 5000, 18),
('Chair', 'Furniture', 7000, 8);

INSERT INTO orders
(customer_id, product_id, quantity, order_date, total_amount)
VALUES
(1, 1, 1, '2026-12-01', 55000),
(2, 2, 1, '2026-12-02', 20000),
(3, 3, 2, '2026-12-03', 5000),
(4, 4, 2, '2026-12-04', 3000),
(5, 5, 3, '2026-12-05', 2400),
(6, 6, 1, '2026-12-06', 12000),
(7, 7, 2, '2026-12-07', 10000),
(8, 8, 1, '2026-12-08', 7000),
(1, 2, 2, '2026-12-09', 40000),
(2, 3, 1, '2026-12-10', 2500),
(3, 1, 1, '2026-12-11', 55000),
(4, 5, 5, '2026-12-12', 4000);

SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;

SELECT * FROM customers;

SELECT * FROM customers
WHERE city = 'Pune';

SELECT * FROM customers
WHERE city = 'Mumbai';

SELECT * FROM orders
WHERE total_amount > 5000;

SELECT * FROM products
WHERE price < 10000;

SELECT * FROM customers
ORDER BY customer_name ASC;

SELECT * FROM products
ORDER BY price DESC;

SELECT DISTINCT city
FROM customers;

SELECT DISTINCT category
FROM products;

SELECT SUM(total_amount) AS total_sales
FROM orders;

SELECT AVG(total_amount) AS average_order_value
FROM orders;

SELECT COUNT(*) AS total_customers
FROM customers;

SELECT MAX(total_amount) AS highest_order
FROM orders;

SELECT MIN(total_amount) AS lowest_order
FROM orders;

SELECT city, COUNT(*) AS total_customers
FROM customers
GROUP BY city;

SELECT p.product_name,
       SUM(o.total_amount) AS total_sales
FROM orders o
JOIN products p
ON o.product_id = p.product_id
GROUP BY p.product_name;

SELECT city, COUNT(*) AS total_customers
FROM customers
GROUP BY city
HAVING COUNT(*) > 1;

SELECT c.customer_name,
       o.order_id,
       o.total_amount
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id;

SELECT order_id,
       total_amount,
       CASE
           WHEN total_amount >= 20000 THEN 'High Value'
           WHEN total_amount >= 5000 THEN 'Medium Value'
           ELSE 'Low Value'
       END AS order_category
FROM orders;

SELECT p.product_name,
       SUM(o.quantity) AS total_quantity_sold
FROM orders o
JOIN products p
ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_quantity_sold DESC
LIMIT 5;
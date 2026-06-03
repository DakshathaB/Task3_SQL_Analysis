CREATE DATABASE ecommerce;
USE ecommerce;
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    product_name VARCHAR(50),
    category VARCHAR(30),
    quantity INT,
    sales DECIMAL(10,2),
    region VARCHAR(20)
);
INSERT INTO orders VALUES
(1,'Rahul','Laptop','Technology',2,120000,'South'),
(2,'Priya','Chair','Furniture',5,25000,'North'),
(3,'Amit','Printer','Technology',1,15000,'East'),
(4,'Sneha','Table','Furniture',3,18000,'West'),
(5,'Kiran','Notebook','Office Supplies',10,5000,'South');
SELECT * FROM orders;
SELECT * FROM orders
WHERE sales > 20000;
SELECT * FROM orders
ORDER BY sales DESC;
SELECT * FROM orders
ORDER BY sales DESC;
SELECT category, SUM(sales) AS total_sales
FROM orders
GROUP BY category;
SELECT AVG(sales) AS average_sales
FROM orders;
CREATE TABLE customers (
    customer_name VARCHAR(50),
    city VARCHAR(50)
);
INSERT INTO customers VALUES
('Rahul','Bangalore'),
('Priya','Delhi'),
('Amit','Mumbai'),
('Sneha','Chennai'),
('Kiran','Hyderabad');
SELECT o.customer_name, o.product_name, c.city
FROM orders o
INNER JOIN customers c
ON o.customer_name = c.customer_name;
SELECT *
FROM orders
WHERE sales > (
    SELECT AVG(sales)
    FROM orders
);
CREATE VIEW sales_view AS
SELECT customer_name, product_name, sales
FROM orders;
SELECT * FROM sales_view;
CREATE INDEX idx_customer
ON orders(customer_name);
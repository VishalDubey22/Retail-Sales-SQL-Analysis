
CREATE DATABASE retail_sales_db;
USE retail_sales_db;

-- 1. Create Customers Table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    email VARCHAR(100)
);

-- 2. Create Products Table
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

-- 3. Create Orders Table
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    status VARCHAR(30),
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
);

-- 4. Create Order Items Table
CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    FOREIGN KEY (order_id)
    REFERENCES orders(order_id),
    FOREIGN KEY (product_id)
    REFERENCES products(product_id)
);

-- Insert Customers
INSERT INTO customers VALUES
(1, 'Rahul Sharma', 'Delhi', 'rahul@gmail.com'),
(2, 'Aman Verma', 'Mumbai', 'aman@gmail.com'),
(3, 'Priya Singh', 'Bhopal', 'priya@gmail.com'),
(4, 'Neha Gupta', 'Pune', 'neha@gmail.com'),
(5, 'Vishal Dubey', 'Varanasi', 'vishal@gmail.com');

-- Insert Products
INSERT INTO products VALUES
(101, 'Laptop', 'Electronics', 55000),
(102, 'Mouse', 'Accessories', 500),
(103, 'Keyboard', 'Accessories', 1200),
(104, 'Mobile', 'Electronics', 25000),
(105, 'Headphones', 'Accessories', 2000),
(106, 'Monitor', 'Electronics', 12000);

-- Insert Orders
INSERT INTO orders VALUES
(1001, 1, '2026-01-10', 'Delivered'),
(1002, 2, '2026-01-12', 'Delivered'),
(1003, 3, '2026-01-15', 'Pending'),
(1004, 4, '2026-02-01', 'Delivered'),
(1005, 5, '2026-02-05', 'Delivered'),
(1006, 1, '2026-02-10', 'Shipped'),
(1007, 2, '2026-02-15', 'Delivered'),
(1008, 3, '2026-03-01', 'Delivered');

-- Insert Order Items
INSERT INTO order_items VALUES
(1, 1001, 101, 1, 55000),
(2, 1001, 102, 2, 500),
(3, 1002, 104, 1, 25000),
(4, 1002, 105, 1, 2000),
(5, 1003, 103, 2, 1200),
(6, 1004, 106, 1, 12000),
(7, 1004, 102, 1, 500),
(8, 1005, 101, 1, 55000),
(9, 1006, 105, 2, 2000),
(10, 1007, 104, 1, 25000),
(11, 1007, 103, 1, 1200),
(12, 1008, 106, 2, 12000);

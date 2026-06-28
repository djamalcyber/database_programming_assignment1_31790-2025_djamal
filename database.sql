
-- Sales Management System Database

CREATE DATABASE SalesManagement;
USE SalesManagement;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,
    FOREIGN KEY(customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY(product_id) REFERENCES Products(product_id)
);

INSERT INTO Customers VALUES
(1,'John','john@gmail.com','Kigali'),
(2,'Mary','mary@gmail.com','Huye'),
(3,'David','david@gmail.com','Musanze');

INSERT INTO Products VALUES
(101,'Laptop','Electronics',800),
(102,'Phone','Electronics',500),
(103,'Table','Furniture',200);

INSERT INTO Orders VALUES
(1001,1,101,2,'2026-06-01'),
(1002,2,102,3,'2026-06-02'),
(1003,3,103,5,'2026-06-03'),
(1004,1,102,1,'2026-06-04');

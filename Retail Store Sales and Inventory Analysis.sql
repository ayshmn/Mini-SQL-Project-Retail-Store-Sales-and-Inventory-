CREATE DATABASE Retail_Analytics;
USE Retail_Analytics;

CREATE TABLE Customers (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(50),
    City VARCHAR(30)
);

CREATE TABLE Products (
    Product_ID INT PRIMARY KEY,
    Product_Name VARCHAR(50),
    Category VARCHAR(30),
    Price INT
);

CREATE TABLE Sales (
    Sale_ID INT PRIMARY KEY,
    Customer_ID INT,
    Product_ID INT,
    Quantity INT,
    Sale_Date DATE
);

INSERT INTO Customers VALUES
(1, 'Ayesha', 'Mumbai'),
(2, 'Rahul', 'Delhi'),
(3, 'Sneha', 'Pune'),
(4, 'Arjun', 'Bangalore'),
(5, 'Neha', 'Mumbai'),
(6, 'Rohit', 'Chennai'),
(7, 'Priya', 'Hyderabad'),
(8, 'Karan', 'Ahmedabad'),
(9, 'Anjali', 'Jaipur'),
(10, 'Vikas', 'Kolkata');

INSERT INTO Products VALUES
(101, 'Laptop', 'Electronics', 60000),
(102, 'Mobile', 'Electronics', 30000),
(103, 'Headphones', 'Accessories', 3000),
(104, 'Keyboard', 'Accessories', 1500),
(105, 'Monitor', 'Electronics', 12000),
(106, 'Mouse', 'Accessories', 800),
(107, 'Tablet', 'Electronics', 25000),
(108, 'Smartwatch', 'Electronics', 18000),
(109, 'Printer', 'Electronics', 22000),
(110, 'Webcam', 'Accessories', 4000);

INSERT INTO Sales VALUES
(1001, 1, 101, 1, '2024-01-10'),
(1002, 2, 102, 2, '2024-01-11'),
(1003, 3, 103, 3, '2024-01-12'),
(1004, 4, 104, 2, '2024-01-13'),
(1005, 5, 105, 1, '2024-01-14'),
(1006, 6, 106, 4, '2024-01-15'),
(1007, 7, 107, 1, '2024-01-16'),
(1008, 8, 108, 2, '2024-01-17'),
(1009, 9, 109, 1, '2024-01-18'),
(1010, 10, 110, 3, '2024-01-19');

SELECT COUNT(*) AS Total_Customers FROM Customers;

SELECT COUNT(*) AS Total_Products FROM Products;

SELECT Customer_ID, COUNT(*) AS Total_Purchases
FROM Sales
GROUP BY Customer_ID;

SELECT Product_ID, SUM(Quantity) AS Total_Sold
FROM Sales
GROUP BY Product_ID;

SELECT Product_Name, Price
FROM Products
WHERE Price > 20000;

SELECT *
FROM Sales
WHERE Sale_Date > '2024-01-11';

SELECT Product_Name, Price
FROM Products
ORDER BY Price DESC;
CREATE DATABASE Set6DB;

USE Set6DB;

CREATE TABLE Department (
    ProductID INT PRIMARY KEY,
    Prod_Name VARCHAR(50) NOT NULL,
    Prod_Details VARCHAR(100)
);

CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY,
    Customer_Name VARCHAR(50) NOT NULL,
    City VARCHAR(50) NOT NULL,
    ProductID INT,
    FOREIGN KEY (ProductID) REFERENCES Department(ProductID)
);

INSERT INTO Department (ProductID, Prod_Name, Prod_Details)
VALUES
(101, 'Toothpaste', 'Colgate Strong Teeth'),
(102, 'Toothbrush', 'Oral B Soft Brush'),
(103, 'Shampoo', 'Dove Hair Fall Control'),
(104, 'Soap', 'Lux Beauty Soap'),
(105, 'Facewash', 'Himalaya Neem Facewash');

INSERT INTO Customer (CustomerID, Customer_Name, City, ProductID)
VALUES
(1, 'Aman', 'Delhi', 101),
(2, 'Riya', 'Mumbai', 102),
(3, 'Karan', 'Delhi', 103),
(4, 'Simran', 'Chandigarh', 101),
(5, 'Neha', 'Delhi', 102),
(6, 'Arjun', 'Jaipur', 104),
(7, 'Mehak', 'Delhi', 105);

SELECT DISTINCT C.Customer_Name
FROM Customer C
JOIN Department D
ON C.ProductID = D.ProductID
WHERE D.Prod_Name IN ('Toothpaste', 'Toothbrush');

SELECT Customer_Name, COUNT(ProductID) AS Total_Products_Bought
FROM Customer
GROUP BY Customer_Name;

SELECT DISTINCT D.Prod_Name
FROM Customer C
JOIN Department D
ON C.ProductID = D.ProductID
WHERE C.City = 'Delhi';

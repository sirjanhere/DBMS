CREATE DATABASE StoreDB7;

USE StoreDB7;

CREATE TABLE Department (
    ProductID INT PRIMARY KEY,
    Prod_Name VARCHAR(50) NOT NULL UNIQUE,
    Prod_Details VARCHAR(100)
);


CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY,
    Customer_Name VARCHAR(50) NOT NULL,
    City VARCHAR(50) NOT NULL,
    ProductID INT,
    
    CONSTRAINT fk_product
    FOREIGN KEY (ProductID)
    REFERENCES Department(ProductID)
);

INSERT INTO Department (ProductID, Prod_Name, Prod_Details)
VALUES
(101, 'Soap', 'Bath soap'),
(102, 'Shampoo', 'Hair cleansing product'),
(103, 'Toothpaste', 'Dental care product'),
(104, 'Facewash', 'Skin care product'),
(105, 'Perfume', 'Fragrance product');

INSERT INTO Customer (CustomerID, Customer_Name, City, ProductID)
VALUES
(1, 'Aman', 'Jaipur', 101),
(2, 'Riya', 'Delhi', 102),
(3, 'Karan', 'Jaipur', 103),
(4, 'Neha', 'Mumbai', 101),
(5, 'Simran', 'Chandigarh', 105);


-- Query to retrieve names of customers residing in Jaipur

SELECT Customer_Name
FROM Customer
WHERE City = 'Jaipur';

-- Query to display unique customers who purchased "Soap"

SELECT DISTINCT c.Customer_Name
FROM Customer c
JOIN Department d
ON c.ProductID = d.ProductID
WHERE d.Prod_Name = 'Soap';

-- Add new column Prod_price in Department table

ALTER TABLE Department
ADD Prod_price DECIMAL(8,2);

-- Update prices for existing products

UPDATE Department
SET Prod_price = 45.00
WHERE ProductID = 101;

UPDATE Department
SET Prod_price = 180.00
WHERE ProductID = 102;

UPDATE Department
SET Prod_price = 95.00
WHERE ProductID = 103;

UPDATE Department
SET Prod_price = 120.00
WHERE ProductID = 104;

UPDATE Department
SET Prod_price = 350.00
WHERE ProductID = 105;

SELECT * FROM Department;

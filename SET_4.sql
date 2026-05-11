CREATE DATABASE UrbanAxisDB;

USE UrbanAxisDB;

CREATE TABLE Branch (
    BranchNo CHAR(4) PRIMARY KEY,
    Street VARCHAR(100) NOT NULL,
    City VARCHAR(50) NOT NULL,
    Postcode VARCHAR(10) UNIQUE
);

CREATE TABLE Staff (
    StaffNo CHAR(4) PRIMARY KEY,
    FName VARCHAR(50) NOT NULL,
    LName VARCHAR(50) NOT NULL,
    Position VARCHAR(50) NOT NULL,
    Sex CHAR(1) CHECK (Sex IN ('M', 'F')),
    DOB DATE NOT NULL,
    Salary DECIMAL(10,2) CHECK (Salary > 0),
    BranchNo CHAR(4),
    FOREIGN KEY (BranchNo) REFERENCES Branch(BranchNo)
);

INSERT INTO Branch VALUES
('B101', 'MG Road', 'Delhi', '110001'),
('B102', 'Park Street', 'Mumbai', '400001'),
('B103', 'MI Road', 'Jaipur', '302001'),
('B104', 'Sector 17', 'Chandigarh', '160017'),
('B105', 'Brigade Road', 'Bangalore', '560001');

INSERT INTO Staff VALUES
('S101', 'Aman', 'Sharma', 'Manager', 'M', '1985-03-12', 75000, 'B101'),
('S102', 'Riya', 'Mehta', 'Clerk', 'F', '1995-07-19', 35000, 'B103'),
('S103', 'Neha', 'Kapoor', 'Supervisor', 'F', '1992-09-25', 48000, 'B103'),
('S104', 'Karan', 'Verma', 'Salesman', 'M', '1998-11-14', 30000, 'B102'),
('S105', 'Pooja', 'Singh', 'Accountant', 'F', '1990-01-30', 52000, 'B104');

SELECT Street, City, Postcode
FROM Branch
WHERE City IN ('Delhi', 'Mumbai');

SELECT CONCAT(Street, ', ', City, ' - ', Postcode) AS Address
FROM Branch
WHERE City IN ('Delhi', 'Mumbai');

SELECT MIN(Salary) AS MinimumSalary,
       MAX(Salary) AS MaximumSalary
FROM Staff;

SELECT COUNT(*) AS FemaleWorkersInJaipur
FROM Staff s
JOIN Branch b
ON s.BranchNo = b.BranchNo
WHERE s.Sex = 'F'
AND b.City = 'Jaipur';

CREATE DATABASE OfficeManagement;

USE OfficeManagement;

CREATE TABLE Branch (
    BranchNo INT PRIMARY KEY,
    Street VARCHAR(100) NOT NULL,
    City VARCHAR(50) NOT NULL,
    Postcode VARCHAR(10) UNIQUE
);

CREATE TABLE Staff (
    StaffNo INT PRIMARY KEY,
    FName VARCHAR(50) NOT NULL,
    LName VARCHAR(50) NOT NULL,
    Position VARCHAR(50),
    Sex CHAR(1) CHECK (Sex IN ('M','F')),
    DOB DATE,
    Salary INT CHECK (Salary > 0),
    BranchNo INT,
    FOREIGN KEY (BranchNo) REFERENCES Branch(BranchNo)
);

INSERT INTO Branch VALUES
(1, 'MG Road', 'Bangalore', '560001'),
(2, 'Anna Salai', 'Chennai', '600002'),
(3, 'Park Street', 'Kolkata', '700016'),
(4, 'Connaught Place', 'Delhi', '110001'),
(5, 'Marine Drive', 'Mumbai', '400002');

INSERT INTO Staff VALUES
(101, 'Aman', 'Sharma', 'Manager', 'M', '2005-03-15', 5000, 1),
(102, 'Neha', 'Verma', 'Clerk', 'F', '2004-07-20', 3000, 2),
(103, 'Rohit', 'Singh', 'Supervisor', 'M', '2005-11-10', 4500, 1),
(104, 'Priya', 'Kapoor', 'Assistant', 'F', '2003-01-25', 3500, 3),
(105, 'Karan', 'Mehta', 'Salesman', 'M', '2005-06-18', 4000, 4);

SELECT FName, DOB
FROM Staff
WHERE YEAR(DOB) = 2005;

SELECT FName, REPEAT('*', Salary / 100) AS Salary_Asterisks
FROM Staff;

SELECT S.FName, S.LName, S.Salary
FROM Staff S
JOIN Branch B
ON S.BranchNo = B.BranchNo
WHERE B.City = 'Bangalore';

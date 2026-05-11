CREATE DATABASE CompanyDB;

USE CompanyDB;

CREATE TABLE Department
(
    DepNo INT PRIMARY KEY,                 -- Department Number

    DName VARCHAR(50) NOT NULL,           -- Department Name

    Location VARCHAR(50) NOT NULL,        -- Department Location

    MgrID INT UNIQUE                      -- Manager ID
);

CREATE TABLE Worker
(
    ID INT PRIMARY KEY,                   -- Worker ID

    Name VARCHAR(50) NOT NULL,            -- Worker Name

    Salary DECIMAL(10,2) CHECK (Salary > 0),  -- Salary must be positive

    JoiningDate DATE NOT NULL,            -- Date of Joining

    DepartmentNo INT,                     -- Department Number

    
    /* Foreign Key Constraint */
    FOREIGN KEY (DepartmentNo)
    REFERENCES Department(DepNo)
);

INSERT INTO Department
VALUES
(101, 'HR',        'Delhi',    5001),
(102, 'Finance',   'Mumbai',   5002),
(103, 'IT',        'Bangalore',5003),
(104, 'Marketing', 'Delhi',    5004),
(105, 'Sales',     'Chennai',  5005);


INSERT INTO Worker
VALUES
(1, 'John',   50000, '2022-01-10', 101),
(2, 'Alice',  65000, '2021-03-15', 102),
(3, 'Michael',70000, '2020-07-20', 103),
(4, 'James',  55000, '2023-02-01', 101),
(5, 'Maria',  60000, '2022-11-18', 104);


-- Query to display unique "Location" from Department table

SELECT DISTINCT Location
FROM Department;


-- Query to display the Department Name, No. of Employees and the average salary for all employees in that department. 
SELECT 
    D.DName AS Department_Name,
    COUNT(W.ID) AS Number_Of_Employees,
    AVG(W.Salary) AS Average_Salary
FROM Department D

JOIN Worker W
ON D.DepNo = W.DepartmentNo

GROUP BY D.DName;

SELECT 
    D.DName AS Department_Name,
    COUNT(W.ID) AS Number_Of_Employees,
    AVG(W.Salary) AS Average_Salary
FROM Department D

LEFT JOIN Worker W
ON D.DepNo = W.DepartmentNo

GROUP BY D.DName;


/* =========================================================
   QUERY 3
   Display:
   - Worker Name with:
       First letter CAPITAL
       Remaining letters SMALL
   - Length of Name

   Condition:
   Name starts with J, A or M
========================================================= */
SELECT
    CONCAT(
        UPPER(LEFT(Name,1)),
        LOWER(SUBSTRING(Name,2))
    ) AS Formatted_Name,
    LENGTH(Name) AS Name_Length
    
FROM Worker

WHERE Name LIKE 'J%'
   OR Name LIKE 'A%'
   OR Name LIKE 'M%';

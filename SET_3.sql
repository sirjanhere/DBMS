CREATE DATABASE OfficeDB;

USE OfficeDB;

CREATE TABLE DEPARTMENT (
    Dno INT PRIMARY KEY,
    Dname VARCHAR(50) DEFAULT NULL,
    Location VARCHAR(50) DEFAULT 'New Delhi'
);

CREATE TABLE EMPLOYEE (
    Eno CHAR(3) PRIMARY KEY,
    Ename VARCHAR(50) NOT NULL,
    Job_type VARCHAR(50) NOT NULL,
    Manager CHAR(3),
    Hire_date DATE NOT NULL,
    Dno INT,
    Commission DECIMAL(10,2),
    Salary DECIMAL(7,2) NOT NULL,
    FOREIGN KEY (Manager) REFERENCES EMPLOYEE(Eno),
    FOREIGN KEY (Dno) REFERENCES DEPARTMENT(Dno)
);

INSERT INTO DEPARTMENT VALUES
(10, 'HR', 'Delhi'),
(20, 'Finance', 'Mumbai'),
(30, 'Sales', 'Chennai'),
(40, 'IT', 'Bangalore'),
(50, 'Marketing', 'Pune');

INSERT INTO EMPLOYEE VALUES
('E01', 'Amit', 'Manager', NULL, '2018-01-10', 30, 5000.00, 60000.00),
('E02', 'Rohit', 'Salesman', 'E01', '2019-03-15', 30, 2000.00, 30000.00),
('E03', 'Neha', 'Clerk', 'E01', '2020-07-20', 20, NULL, 25000.00),
('E04', 'Simran', 'Analyst', 'E01', '2021-05-18', 40, NULL, 45000.00),
('E05', 'Karan', 'Salesman', 'E01', '2022-09-25', 30, 1500.00, 32000.00);

SELECT 
    CONCAT(Ename, ' earns ', Salary, ' monthly but wants ', Salary * 3) AS `Dream Salary`
FROM EMPLOYEE;

SELECT 
    E.Ename AS Employee_Name,
    E.Eno AS Employee_No,
    M.Ename AS Manager_Name,
    M.Eno AS Manager_No
FROM EMPLOYEE E
LEFT JOIN EMPLOYEE M
ON E.Manager = M.Eno;

SELECT DISTINCT Job_type
FROM EMPLOYEE
WHERE Dno = 30;

CREATE DATABASE employee_db;
USE employee_db;
CREATE TABLE Employee (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    Department VARCHAR(20),
    City VARCHAR(30),
    Salary INT,
    Experience INT
);
INSERT INTO Employee (EmpID, EmpName, Department, City, Salary, Experience)
VALUES
(101, 'Amit', 'HR', 'Delhi', 45000, 2),
(102, 'Neha', 'IT', 'Lucknow', 70000, 5),
(103, 'Ravi', 'IT', 'Delhi', 65000, 4),
(104, 'Priya', 'Sales', 'Mumbai', 50000, 3),
(105, 'Karan', 'HR', 'Lucknow', 48000, 6),
(106, 'Sneha', 'Sales', 'Delhi', 52000, 2),
(107, 'Arjun', 'IT', 'Mumbai', 80000, 7),
(108, 'Pooja', 'HR', 'Delhi', 55000, 5),
(109, 'Rohit', 'Sales', 'Lucknow', 47000, 1),
(110, 'Anita', 'IT', 'Lucknow', 72000, 6);

SELECT COUNT(*) AS Total_Employees
FROM Employee;

SELECT MAX(Salary) AS Maximum_Salary
FROM Employee;

SELECT AVG(Salary) AS Average_Salary
FROM Employee;

SELECT Department, COUNT(*) AS Employee_Count
FROM Employee
GROUP BY Department;

SELECT Department, AVG(Salary) AS Average_Salary
FROM Employee
GROUP BY Department;

SELECT City, MIN(Salary) AS Minimum_Salary
FROM Employee
GROUP BY City;

SELECT City, SUM(Salary) AS Total_Salary
FROM Employee
GROUP BY City;

SELECT Department, COUNT(*) AS Employee_Count
FROM Employee
GROUP BY Department
HAVING COUNT(*) > 2;




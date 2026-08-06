SELECT * FROM employee_db.employee;

-- 1. Display total number of employees.
SELECT COUNT(*) AS Total_Employees
FROM Employee;

-- 2. Find the maximum salary.
SELECT MAX(Salary) AS Maximum_Salary
FROM Employee;

-- 3. Find the minimum salary.
SELECT MIN(Salary) AS Minimum_Salary
FROM Employee;

-- 4. Find the average salary.
SELECT AVG(Salary) AS Average_Salary
FROM Employee;

-- 5. Find the total salary paid.
SELECT SUM(Salary) AS Total_Salary
FROM Employee;

-- 6. Count employees in each department.
SELECT Department, COUNT(*) AS Employee_Count
FROM Employee
GROUP BY Department;

-- 7. Find average salary by department.
SELECT Department, AVG(Salary) AS Average_Salary
FROM Employee
GROUP BY Department;

-- 8. Find maximum salary in each department.
SELECT Department, MAX(Salary) AS Maximum_Salary
FROM Employee
GROUP BY Department;

-- 9. Find minimum salary in each city.
SELECT City, MIN(Salary) AS Minimum_Salary
FROM Employee
GROUP BY City;

-- 10. Find total salary by city.
SELECT City, SUM(Salary) AS Total_Salary
FROM Employee
GROUP BY City;

-- 11. Find departments having more than 2 employees.
SELECT Department, COUNT(*) AS Employee_Count
FROM Employee
GROUP BY Department
HAVING COUNT(*) > 2;

-- 12. Find average salary of departments where average salary > 60000.
SELECT Department, AVG(Salary) AS Average_Salary
FROM Employee
GROUP BY Department
HAVING AVG(Salary) > 60000;

-- 13. Find total experience by department.
SELECT Department, SUM(Experience) AS Total_Experience
FROM Employee
GROUP BY Department;

-- 14. Count employees city-wise.
SELECT City, COUNT(*) AS Employee_Count
FROM Employee
GROUP BY City;

-- 15. Find department with highest average salary.
SELECT Department, AVG(Salary) AS Average_Salary
FROM Employee
GROUP BY Department
ORDER BY Average_Salary DESC
LIMIT 1;
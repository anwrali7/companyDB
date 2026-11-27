-- ========================= slove task from 1 to 14 ========================
USE CompanyDB;
GO

-- 1. Select all columns from the "employees" table
SELECT * 
FROM Sales.employees

-- 2. Retrieve only the "first_name" and "last_name" columns
SELECT first_name , last_name 
FROM Sales.employees

-- 3. Retrieve "full name" as a one column
SELECT first_name +' '+ last_name Full_Name -- (حل آخر) SELECT CONCAT(first_name, ' ', last_name) AS [full name]
FROM Sales.employees


-- 4. Show the average salary of all employees
SELECT AVG(salary) average_salary 
FROM Sales.employees;

-- 5. Select employees whose salary is greater than 50000
SELECT * FROM Sales.employees 
WHERE salary > 50000; 

-- 6. Retrieve employees hired in the year 2020
SELECT * FROM Sales.employees 
WHERE YEAR(hire_date) = 2020;

-- 7. List employees whose last names start with 'S'
SELECT * FROM Sales.employees
WHERE last_name LIKE 'S%'; 

-- 8. Display the top 10 highest-paid employees
SELECT TOP 10 * FROM Sales.employees 
ORDER BY salary DESC;

-- 9. Find employees with salaries between 40000 and 60000
SELECT * FROM Sales.employees 
WHERE salary BETWEEN 40000 AND 60000;

-- 10. Show employees with names containing the substring 'man'
SELECT * FROM Sales.employees 
WHERE first_name LIKE '%man%' OR last_name LIKE '%man%';

-- 11. Display employees with a NULL value in the "hire_date" column
SELECT * FROM Sales.employees 
WHERE hire_date IS NULL;

-- 12. Select employees with a salary in the set (40000, 45000, 50000)
SELECT * FROM Sales.employees 
WHERE salary IN (40000, 45000, 50000);

-- 13. Retrieve employees hired between '2020-01-01' and '2021-01-01'
SELECT * FROM Sales.employees 
WHERE hire_date BETWEEN '2020-01-01' AND '2021-01-01';

-- 14. List employees with salaries in descending order
SELECT * FROM Sales.employees 
ORDER BY salary DESC;
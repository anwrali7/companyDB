-- 15. Show the first 5 employees ordered by "last_name" in ascending order
USE CompanyDB;
GO

SELECT TOP 5 * FROM Sales.employees 
ORDER BY last_name ASC;

-- 16. Display employees with a salary greater than 55000 and hired in 2020
SELECT * 
FROM Sales.employees 
WHERE salary > 55000 AND YEAR(hire_date) = 2020;

-- 17. Select employees whose first name is 'John' or 'Jane'
SELECT * FROM Sales.employees
WHERE first_name = 'John' OR first_name = 'Jane';

-- 18. List employees with a salary <= 55000 and a hire date after '2022-01-01'
SELECT * FROM Sales.employees 
WHERE salary <= 55000 AND hire_date > '2022-01-01';

-- 19. Retrieve employees with a salary greater than the average salary
SELECT * FROM Sales.employees 
WHERE salary > (SELECT AVG(salary) FROM Sales.employees);

-- 20. Display the 3rd to 7th highest-paid employees (Use OFFSET and FETCH)
SELECT * FROM Sales.employees 
ORDER BY salary DESC 
OFFSET 2 ROWS 
FETCH NEXT 5 ROWS ONLY;

-- 21. List employees hired after '2021-01-01' in alphabetical order
SELECT * FROM Sales.employees 
WHERE hire_date > '2021-01-01' 
ORDER BY first_name ASC, last_name ASC;

-- 22. Retrieve employees with a salary > 50000 and last name not starting with 'A'
SELECT * FROM Sales.employees 
WHERE salary > 50000 AND last_name NOT LIKE 'A%';

-- 23. Display employees with a salary that is not NULL
SELECT * FROM Sales.employees 
WHERE salary IS NOT NULL;

-- 24. Show employees with names containing 'e' or 'i' and a salary > 45000
SELECT * FROM Sales.employees 
WHERE (first_name LIKE '%e%' OR first_name LIKE '%i%' 
OR last_name LIKE '%e%' OR last_name LIKE '%i%') 
AND salary > 45000;
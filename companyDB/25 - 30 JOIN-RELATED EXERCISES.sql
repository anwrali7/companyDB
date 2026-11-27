-- 25 Create a new table named "departments" with columns
USE CompanyDB;
GO

CREATE TABLE Sales.departments(
department_id INT PRIMARY KEY,
department_name VARCHAR(20),
manager_id INT FOREIGN KEY REFERENCES Sales.employees(employee_id)
);

-- 26 
ALTER TABLE Sales.employees
ADD department_id INT FOREIGN KEY REFERENCES Sales.departments(department_id);

INSERT INTO Sales.departments (department_id, department_name, manager_id)
VALUES 
    (10, 'IT', 7),
    (20, 'HR', 8),
    (30, 'Sales', 9),
    (40, 'Marketing', 10),
    (50, 'Finance', NULL);

UPDATE Sales.employees SET department_id = 10 WHERE employee_id IN (7, 11, 15, 19);
UPDATE Sales.employees SET department_id = 20 WHERE employee_id IN (8, 12, 16, 20);
UPDATE Sales.employees SET department_id = 30 WHERE employee_id IN (9, 13, 17, 21);
UPDATE Sales.employees SET department_id = 40 WHERE employee_id IN (10, 14, 18, 22);

-- ============================ JOIN ==========================================
-- 27 Retrieve all employees with their department names (Use INNER JOIN)
SELECT e.employee_id, e.first_name,e.last_name,e.salary,d.department_name
FROM Sales.employees e
INNER JOIN Sales.departments d 
ON e.department_id = d.department_id;

-- 28 Retrieve employees who don’t belong to any department (Use LEFT JOIN and check for NULL)
SELECT e.employee_id,e.first_name,e.last_name,e.salary
FROM Sales.employees e
LEFT JOIN Sales.departments d 
ON e.department_id = d.department_id
WHERE d.department_id IS NULL;

-- 29 Show all departments and their employee count (Use JOIN and GROUP BY)
SELECT d.department_name,COUNT(e.employee_id) AS em_count
FROM Sales.departments d
LEFT JOIN Sales.employees e 
ON d.department_id = e.department_id
GROUP BY d.department_name;

-- 30 Retrieve the highest-paid employee in each department (Use JOIN and MAX(salary))
SELECT 
    d.department_name,
    e.employee_id,
    CONCAT(e.first_name, ' ', e.last_name) AS full_name,
    e.salary
FROM Sales.employees e
INNER JOIN Sales.departments d 
    ON e.department_id = d.department_id
WHERE e.salary = (
    SELECT MAX(salary) 
    FROM Sales.employees 
    WHERE department_id = e.department_id
);
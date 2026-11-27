--  ============ TASK ==============


-- Create a new database named "CompanyDB."
CREATE DATABASE CompanyDB
USE CompanyDB

-- Create a schema named "Sales" within the "CompanyDB" database.
GO
CREATE SCHEMA Sales
GO

-- use sequence instead of identity
CREATE SEQUENCE Sales.e_seq
    START WITH 1
    INCREMENT BY 1;

-- Create a table named "employees" with columns
CREATE TABLE Sales.employees(
	employee_id INT PRIMARY KEY DEFAULT (NEXT VALUE FOR Sales.e_seq),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    salary DECIMAL(10, 2)
)

-- Alter the "employees" table to add a new column named "hire_date" with the data type DATE
ALTER TABLE Sales.employees
ADD hire_date DATE
--========================================================================================


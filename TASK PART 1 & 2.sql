USE CompanyDB;
GO

-- ================= TASK PART 1 ==================
-- create a table Employees with columns: Id, FirstName, LastName, Salary.

CREATE TABLE Employees (
    Id INT PRIMARY KEY IDENTITY(1,1),
    FirstName VARCHAR(17) NOT NULL,
    LastName VARCHAR(17) NOT NULL,
    Salary DECIMAL(10, 2) NOT NULL
);

-- 1- Create a stored procedure named GetAllEmployees that selects all rows from Employees.
GO
CREATE PROCEDURE GetAllEmployees
AS
BEGIN
    SELECT Id, FirstName, LastName, Salary 
    FROM Employees;
END;

-- 2- Create a stored procedure GetHighSalaryEmployees with one input parameter @MinSalary which Select all employees with Salary > @MinSalary
GO
CREATE PROCEDURE GetHighSalaryEmployees @MinSalary DECIMAL(10, 2)
AS
BEGIN
    SELECT Id, FirstName, LastName, Salary 
    FROM Employees 
    WHERE Salary > @MinSalary;
END;

-- 3- Create AddEmployee SP with @FirstName, @LastName, @Salary which Insert a new row into Employees. 
GO
CREATE PROCEDURE AddEmployee @FirstName VARCHAR(17),@LastName VARCHAR(17),@Salary DECIMAL(10, 2)
AS
BEGIN
    INSERT INTO Employees (FirstName, LastName, Salary)
    VALUES (@FirstName, @LastName, @Salary);
END;

-- ================= TASK PART 2 ==================

CREATE TABLE EmployeeLog (
    Id INT PRIMARY KEY IDENTITY(1,1),
    EmployeeId INT,
    Action VARCHAR(50),
    ActionDate DATETIME
);

GO
CREATE TRIGGER trg_AfterInsertEmployee ON Employees
AFTER INSERT
AS
BEGIN
    INSERT INTO EmployeeLog (EmployeeId, Action, ActionDate)
    SELECT Id, 'New Employee Added', GETDATE()
    FROM INSERTED;
END;

-- ============================================== --
-- ================= EXEC ======================= -- 
EXEC AddEmployee @FirstName = 'Ahmed', @LastName = 'Ali', @Salary = 65000;
EXEC AddEmployee @FirstName = 'Sara', @LastName = 'Mahmoud', @Salary = 45000;

EXEC GetAllEmployees;

EXEC GetHighSalaryEmployees @MinSalary = 50000;

SELECT * FROM EmployeeLog;

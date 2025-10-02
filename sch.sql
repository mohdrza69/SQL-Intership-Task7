CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10,2)
);

CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50),
    location VARCHAR(50)
);
CREATE VIEW Employee_Department AS
SELECT emp_name, department
FROM Employees;
SELECT * FROM Employee_Department;
CREATE VIEW High_Salary AS
SELECT emp_name, salary
FROM Employees
WHERE salary > 50000;
CREATE VIEW Employee_Info AS
SELECT e.emp_name, e.salary, d.dept_name, d.location
FROM Employees e
JOIN Departments d ON e.department = d.dept_name;
SELECT * FROM Employee_Info;
UPDATE High_Salary
SET salary = 60000
WHERE emp_name = 'John';
DROP VIEW High_Salary;

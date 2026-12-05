-- FOREIGN KEY CONSTRAINT

USE constraints_db;

CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    dept_id INT,
    FOREIGN KEY (dept_id)
    REFERENCES Departments(dept_id)
);

INSERT INTO Departments
VALUES
(101, 'IT'),
(102, 'HR');

INSERT INTO Employees
VALUES
(1, 'Sameer', 101),
(2, 'Rahul', 102);

SELECT * FROM Employees;
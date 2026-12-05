-- CHECK CONSTRAINT

CREATE TABLE Employees_Check (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary INT CHECK (salary > 0)
);

INSERT INTO Employees_Check
VALUES
(1, 'Sameer', 25000),
(2, 'Rahul', 30000);

SELECT * FROM Employees_Check;
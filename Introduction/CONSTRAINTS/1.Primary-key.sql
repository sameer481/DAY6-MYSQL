-- PRIMARY KEY CONSTRAINT

CREATE DATABASE constraints_db;

USE constraints_db;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    age INT
);

-- Insert records

INSERT INTO Students
VALUES
(1, 'Sameer', 22),
(2, 'Rahul', 23);

-- Display records

SELECT * FROM Students;

-- Duplicate primary key (will produce an error)

INSERT INTO Students
VALUES (1, 'Arun', 24);
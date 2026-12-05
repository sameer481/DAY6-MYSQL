## 📌 Introduction

MySQL Constraints are rules applied to table columns to maintain the accuracy, reliability, and integrity of data stored in a database.

Constraints prevent invalid data from being inserted, updated, or deleted. They help maintain consistency and enforce relationships between database tables.

For example:
- A student must have a unique student ID.
- An employee must belong to a valid department.
- A user's email address should not be duplicated.
- An employee's salary should not be negative.
- A customer name should not be empty (NULL).

These rules can be implemented using MySQL Constraints.

---

## 🎯 Objectives

The main objectives of this repository are:

- Understand the concept of MySQL Constraints.
- Learn different types of constraints.
- Understand the syntax of each constraint.
- Implement constraints using practical SQL queries.
- Learn how constraints maintain data integrity.
- Understand how constraints are used in real-world database applications.
- Prepare for SQL and Database Management System interviews.

---

## 📚 Table of Contents

1. [What are Constraints?](#-what-are-constraints)
2. [Why are Constraints Important?](#-why-are-constraints-important)
3. [Types of MySQL Constraints](#-types-of-mysql-constraints)
4. [Primary Key Constraint](#1-primary-key-constraint)
5. [Foreign Key Constraint](#2-foreign-key-constraint)
6. [Unique Constraint](#3-unique-constraint)
7. [NOT NULL Constraint](#4-not-null-constraint)
8. [DEFAULT Constraint](#5-default-constraint)
9. [CHECK Constraint](#6-check-constraint)
10. [AUTO_INCREMENT](#7-auto_increment)
11. [Adding Constraints Using ALTER TABLE](#-adding-constraints-using-alter-table)
12. [Removing Constraints](#-removing-constraints)
13. [Difference Between Constraints](#-difference-between-mysql-constraints)
14. [Real-World Example](#-real-world-example)
15. [Best Practices](#-best-practices)
16. [Common Interview Questions](#-common-interview-questions)
17. [Conclusion](#-conclusion)

---

## 🔍 What are Constraints?

Constraints are conditions or restrictions applied to database columns to control the type of data that can be stored in a table.

They ensure that the database contains valid and consistent information.

### Example

Consider a Students table:

| student_id | student_name | age |
|---|---|---|
| 1 | Sameer | 22 |
| 2 | Rahul | 23 |
| 3 | Arun | 21 |

Here:
- `student_id` should be unique.
- `student_name` should not be NULL.
- `age` should be greater than zero.

We can enforce these conditions using constraints.

---

## ⭐ Why are Constraints Important?

Constraints play an important role in database management.

1. **Data Accuracy:** Prevents incorrect data from entering the database.
2. **Data Integrity:** Maintains consistency across database tables.
3. **Data Uniqueness:** Prevents duplicate values where uniqueness is required.
4. **Relationship Management:** Maintains relationships between tables.
5. **Validation:** Ensures that inserted values satisfy specified conditions.
6. **Reliability:** Makes database applications more dependable.

---

# 📖 Types of MySQL Constraints

MySQL supports several important constraints.

| Constraint | Description |
|---|---|
| PRIMARY KEY | Uniquely identifies each record |
| FOREIGN KEY | Establishes relationships between tables |
| UNIQUE | Prevents duplicate values |
| NOT NULL | Prevents NULL values |
| DEFAULT | Assigns a default value |
| CHECK | Validates values against a condition |

Other related column attributes, such as `AUTO_INCREMENT`, are also commonly used when designing tables.

---

## 1. PRIMARY KEY Constraint

### Definition

A PRIMARY KEY uniquely identifies every record in a database table.

A primary key:
- Cannot contain NULL values.
- Cannot contain duplicate values.
- A table can have only one PRIMARY KEY constraint.
- Can consist of one or multiple columns (composite primary key).

### Syntax

```sql
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    age INT
);
```

### Practical Example

```sql
CREATE DATABASE ConstraintsDB;

USE ConstraintsDB;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    age INT
);

INSERT INTO Students VALUES
(1, 'Sameer', 22),
(2, 'Rahul', 23),
(3, 'Arun', 21);

SELECT * FROM Students;
```

### Output

| student_id | student_name | age |
|---|---|---|
| 1 | Sameer | 22 |
| 2 | Rahul | 23 |
| 3 | Arun | 21 |

### Invalid Example

```sql
INSERT INTO Students VALUES (1, 'Kiran', 24);
```

**Result:** MySQL generates a duplicate primary key error because student_id 1 already exists.

### Real-World Use Cases

- Student ID in a college management system.
- Employee ID in an employee management system.

---

## 2. FOREIGN KEY Constraint

### Definition

A FOREIGN KEY is used to establish a relationship between two tables.

It ensures that a value in one table matches an existing referenced key in another table.

A foreign key generally references a PRIMARY KEY or UNIQUE key.

### Syntax

```sql
FOREIGN KEY (column_name)
REFERENCES parent_table(column_name);
```

### Practical Example

```sql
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
```

### Insert Data

```sql
INSERT INTO Departments VALUES
(101, 'IT'),
(102, 'HR'),
(103, 'Finance');

INSERT INTO Employees VALUES
(1, 'Sameer', 101),
(2, 'Rahul', 102),
(3, 'Arun', 103);

SELECT * FROM Employees;
```

### Output

| emp_id | emp_name | dept_id |
|---|---|---|
| 1 | Sameer | 101 |
| 2 | Rahul | 102 |
| 3 | Arun | 103 |

### Invalid Example

```sql
INSERT INTO Employees VALUES (4, 'Kiran', 999);
```

**Result:** Error occurs because department ID 999 does not exist in the Departments table.

### ON DELETE and ON UPDATE

Foreign keys also support referential actions.

**ON DELETE CASCADE**

When a referenced parent record is deleted, related child records are automatically deleted.

```sql
CREATE TABLE EmployeeDetails (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    dept_id INT,
    FOREIGN KEY (dept_id)
    REFERENCES Departments(dept_id)
    ON DELETE CASCADE
);
```

**ON UPDATE CASCADE**

When the referenced parent key is updated, the corresponding foreign key values in the child table are automatically updated.

```sql
CREATE TABLE EmployeeRecords (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    dept_id INT,
    FOREIGN KEY (dept_id)
    REFERENCES Departments(dept_id)
    ON UPDATE CASCADE
);
```


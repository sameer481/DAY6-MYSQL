-- NOT NULL CONSTRAINT

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50) NOT NULL,
    city VARCHAR(50)
);

INSERT INTO Customers
VALUES
(1, 'Sameer', 'Hyderabad'),
(2, 'Rahul', 'Warangal');

SELECT * FROM Customers;
-- DEFAULT CONSTRAINT

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    status VARCHAR(20) DEFAULT 'Available'
);

INSERT INTO Products
(product_id, product_name)
VALUES
(1, 'Laptop'),
(2, 'Mobile');

SELECT * FROM Products;
-- UNIQUE CONSTRAINT

CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    username VARCHAR(50) UNIQUE,
    email VARCHAR(100) UNIQUE
);

INSERT INTO Users
VALUES
(1, 'sameer', 'sameer@gmail.com'),
(2, 'rahul', 'rahul@gmail.com');

SELECT * FROM Users;
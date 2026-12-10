CREATE DATABASE Company;
USE Company;
CREATE TABLE Salesman(
    sid int PRIMARY KEY,
    FirstName VARCHAR(20),
    LastName VARCHAR(20),
    city VARCHAR(20),
    commission DECIMAL(5,2) 
);
INSERT INTO salesman VALUES
(5001, 'Thilak', 'Perera', 'Kandy', 0.15),
(5002, 'Jagath', 'Goonapala', 'Colombo', 0.13),
(5005, 'Sarath', 'Perera', 'Kandy', 0.11),
(5006, 'Sandun', 'Peris', 'Jaffna', 0.14),
(5003, 'Pasan', 'Moragaha', 'Galle', 0.12),
(5007, 'Nadun', 'Weerasiri', 'Colombo', 0.13);

 SELECT * FROM salesman;

 SELECT FirstName,commission 
 from salesman;

 SELECT CONCAT(FirstName,lastName)
 From salesman;

 SELECT CONCAT(FirstName,'',lastName) AS full_Name,commission
 FROM salesman
 Order BY commission asc;

 SELECT CONCAT(FirstName,'',lastName) AS full_Name,commission
 FROM salesman
 Order BY commission DESC;

SELECT city,lastName
FROM salesman
WHERE LastName = 'Perera';

SELECT FirstName
FROM salesman
WHERE firstName LIKE 'sa%';

SELECT FirstName,city,commission
FROM salesman
WHERE city = 'Kandy' OR commission = 0.13;

SELECT COUNT(*) AS Highcomcount
FROM salesman
WHERE commission > 0.13;

SELECT FirstName,(commission * 1000) AS totalearning
FROM salesman;

UPDATE salesman
SET commission = commission + 0.5;

SELECT * FROM salesman;



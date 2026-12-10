CREATE DATABASE `HR_database`;
USE `HR database`;

CREATE TABLE tblEmployee (
  EmployeeID VARCHAR(6) NOT NULL PRIMARY KEY,
  FirstName  VARCHAR(30),
  LastName   VARCHAR(30),
  City       VARCHAR(50),
  JobTitle   VARCHAR(100),
  Email      VARCHAR(255)
);

INSERT INTO tblEmployee VALUES
('EM165','Mark','Rick','London','Lecturer','mark@bcas.lk'),
('EM166','Tom','Susan','Tokyo','Accountant','tom@bcas.lk'),
('EM167','Harry','Margaret','Manila','Manager','harry@bcas.lk'),
('EM168','Jeff','Melvin','Singapore','Lecturer','jeff@bcas.lk'),
('EM169','Melvin','Barr','Rome','Instructor','melvin@bcas.lk'),
('EM170','Roger','Johnson','Paris','Manager','roger@bcas.lk');

CREATE TABLE tblHRdata (
  ID INT AUTO_INCREMENT PRIMARY KEY,
  EmployeeID VARCHAR(6) UNIQUE,
  BasicSalary DECIMAL(10,2),
  Allowance DECIMAL(10,2),
  HiredDate DATE,
  IsProbationary TINYINT(1),
  FOREIGN KEY (EmployeeID) REFERENCES tblEmployee(EmployeeID)
);

INSERT INTO tblHRdata (EmployeeID, BasicSalary, Allowance, HiredDate, IsProbationary) VALUES
('EM169',2000.00,100.00,'2023-06-15',0),
('EM167',1500.00,100.00,'2023-06-30',1),
('EM170',1800.00,210.00,'2023-06-15',0),
('EM168',2200.00,350.00,'2023-06-01',1),
('EM165',2300.00,200.00,'2023-06-16',0);



Select * FROM tblEmployee;

SELECT * FROM tblemployee e
JOIN tblHRdata h ON e.EmployeeID = h.EmployeeID
WHERE IsProbationary = 1;

SELECT e.*, h.HiredDate FROM tblemployee e
JOIN tblhrdata h ON e.EmployeeID = h.EmployeeID
WHERE h.HiredDate BETWEEN '2023-06-01' AND '2023-06-30';

SELECT e.EmployeeID, e.FirstName, e.LastName, h.BasicSalary
FROM tblemployee e
JOIN tblhrdata h ON e.EmployeeID = h.EmployeeID
WHERE h.BasicSalary > 2000;

SELECT city, COUNT(*) AS EmployeeCount
FROM tblemployee GROUP BY City;


SELECT SUM(Allowance) AS TotalAllowance FROM tblhrdata;


SELECT e.EmployeeID, e.FirstName, e.LastName,
(h.BasicSalary + h.Allowance) AS TotalCompensation
FROM tblemployee e 
JOIN tblhrdata h ON e.EmployeeID = h.EmployeeID;

SELECT e.EmployeeID, e.FirstName, e.LastName, h.BasicSalary
FROM tblemployee e 
JOIN tblhrdata h ON e.EmployeeID = h.EmployeeID
ORDER BY h.BasicSalary DESC LIMIT 1;


SELECT * FROM tblEmployee WHERE JobTitle = 'Manager';


SELECT e.JobTitle, AVG(h.BasicSalary) AS AvgSalary
FROM tblemployee e 
JOIN tblhrdata h ON e.EmployeeID = h.EmployeeID 
GROUP BY e.JobTitle;

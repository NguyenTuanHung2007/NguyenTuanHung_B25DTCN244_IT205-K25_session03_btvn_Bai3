CREATE DATABASE test;
USE test;
DROP VIEW IF EXISTS Department_Revenue_View;
DROP TABLE IF EXISTS Invoices;
DROP TABLE IF EXISTS Departments;
DROP TABLE IF EXISTS Patients;

CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Age INT,
    Room_Number INT,
    HIV_Status VARCHAR(50),
    Mental_Health_History VARCHAR(255)
);

CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100)
);

CREATE TABLE Invoices (
    Invoice_ID INT PRIMARY KEY,
    Patient_ID INT,
    Dept_ID INT,
    Amount DECIMAL(10, 2)
);

INSERT INTO Patients (Patient_ID, Full_Name, Age, Room_Number, HIV_Status, Mental_Health_History)
VALUES
(1, 'Minh Thu', 30, 101, 'Negative', 'None'),
(2, 'Hồng Vân', 40, 102, 'Positive', 'Anxiety'),
(3, 'Cao Cường', 25, 103, 'Negative', 'None');

INSERT INTO Departments VALUES (1, 'Nội'), (2, 'Ngoại');

INSERT INTO Invoices VALUES (101, 1, 1, 500.00), (102, 2, 1, 300.00), (103, 3, 2, 1000.00);

CREATE VIEW Department_Revenue_View AS
SELECT d.Dept_Name, COUNT(DISTINCT p.Patient_ID) AS Total_Patients, SUM(i.Amount) AS Total_Revenue
FROM Departments AS d
LEFT JOIN Invoices AS i 
ON d.Dept_ID = i.Dept_ID
LEFT JOIN Patients AS p 
ON i.Patient_ID = p.Patient_ID
GROUP BY d.Dept_ID, d.Dept_Name;

SELECT * FROM Department_Revenue_View;

UPDATE Department_Revenue_View 
SET Total_Revenue = 2000.00 
WHERE Dept_Name = 'Nội';
CREATE DATABASE HospitalFinance;
USE HospitalFinance;

CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100)
);

CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Dept_ID INT,
    FOREIGN KEY (Dept_ID) REFERENCES Departments(Dept_ID)
);

CREATE TABLE Invoices (
    Invoice_ID INT PRIMARY KEY,
    Patient_ID INT,
    Dept_ID INT,
    Amount DECIMAL(10,2),
    FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID),
    FOREIGN KEY (Dept_ID) REFERENCES Departments(Dept_ID)
);

INSERT INTO Departments VALUES
(1, 'Noi'),
(2, 'Ngoai'),
(3, 'Nhi');

INSERT INTO Patients VALUES
(101, 'Nguyen Van A', 1),
(102, 'Tran Thi B', 2),
(103, 'Le Van C', 3);

INSERT INTO Invoices VALUES
(1001, 101, 1, 500.00),
(1002, 102, 2, 300.00),
(1003, 103, 3, 1000.00);

CREATE VIEW Department_Revenue_View AS
SELECT
    d.Dept_ID,
    d.Dept_Name,
    COUNT(p.Patient_ID) AS Total_Patients,
    SUM(i.Amount) AS Total_Revenue
FROM Departments d
JOIN Patients p
ON d.Dept_ID = p.Dept_ID
JOIN Invoices i
ON p.Patient_ID = i.Patient_ID
GROUP BY d.Dept_ID, d.Dept_Name;

SELECT * FROM Department_Revenue_View;

UPDATE Department_Revenue_View
SET Total_Revenue = 2000
WHERE Dept_ID = 1;
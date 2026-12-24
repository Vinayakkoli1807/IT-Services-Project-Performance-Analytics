USE TechNova_Analytics;
GO

CREATE TABLE Employees
(
    Employee_ID VARCHAR(10) PRIMARY KEY,
    Employee_Name VARCHAR(100),
    Department VARCHAR(100),
    Experience INT,
    Monthly_Salary_INR DECIMAL(12,2),
    Hire_Date DATE
);
GO

SELECT *
FROM Employees;

SELECT
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;
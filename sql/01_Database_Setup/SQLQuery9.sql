USE TechNova_Analytics;
GO

CREATE TABLE dbo.Employee_Capacity
(
    Capacity_ID VARCHAR(15) PRIMARY KEY,

    Employee_ID VARCHAR(10) NOT NULL,

    Month VARCHAR(7) NOT NULL,

    Available_Hours INT NOT NULL,

    CONSTRAINT FK_EmployeeCapacity_Employees
        FOREIGN KEY (Employee_ID)
        REFERENCES dbo.Employees(Employee_ID),

    CONSTRAINT UQ_EmployeeCapacity_Month
        UNIQUE (Employee_ID, Month),

    CONSTRAINT CK_EmployeeCapacity_Hours
        CHECK (Available_Hours > 0)
);
GO

SELECT *
FROM dbo.Employee_Capacity;

SELECT
    name AS Foreign_Key_Name,
    OBJECT_NAME(parent_object_id) AS Table_Name,
    OBJECT_NAME(referenced_object_id) AS Referenced_Table
FROM sys.foreign_keys
WHERE parent_object_id =
    OBJECT_ID('dbo.Employee_Capacity');
USE TechNova_Analytics;
GO

CREATE TABLE dbo.Timesheets
(
    Timesheet_ID VARCHAR(15) PRIMARY KEY,

    Employee_ID VARCHAR(10),

    Project_ID VARCHAR(10),

    Work_Date DATE,

    Hours_Worked DECIMAL(5,2),

    Billable_Hours DECIMAL(5,2),

    CONSTRAINT FK_Timesheets_Employees
        FOREIGN KEY (Employee_ID)
        REFERENCES dbo.Employees(Employee_ID),

    CONSTRAINT FK_Timesheets_Projects
        FOREIGN KEY (Project_ID)
        REFERENCES dbo.Projects(Project_ID)
);
GO

SELECT *
FROM dbo.Timesheets;

SELECT
    name AS Foreign_Key_Name,
    OBJECT_NAME(parent_object_id) AS Table_Name,
    OBJECT_NAME(referenced_object_id) AS Referenced_Table
FROM sys.foreign_keys
WHERE parent_object_id = OBJECT_ID('dbo.Timesheets');
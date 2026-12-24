USE TechNova_Analytics;
GO

CREATE TABLE dbo.Revenue
(
    Revenue_ID VARCHAR(15) PRIMARY KEY,

    Project_ID VARCHAR(10),

    Revenue_Date DATE,

    Revenue_Amount_INR DECIMAL(15,2),

    CONSTRAINT FK_Revenue_Projects
        FOREIGN KEY (Project_ID)
        REFERENCES dbo.Projects(Project_ID)
);
GO

SELECT *
FROM dbo.Revenue;

SELECT
    name AS Foreign_Key_Name,
    OBJECT_NAME(parent_object_id) AS Table_Name,
    OBJECT_NAME(referenced_object_id) AS Referenced_Table
FROM sys.foreign_keys
WHERE parent_object_id = OBJECT_ID('dbo.Revenue');
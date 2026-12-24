USE TechNova_Analytics;
GO

CREATE TABLE dbo.Tasks
(
    Task_ID VARCHAR(15) PRIMARY KEY,

    Project_ID VARCHAR(10),

    Task_Name VARCHAR(150),

    Task_Status VARCHAR(30),

    Due_Date DATE,

    Completion_Date DATE,

    CONSTRAINT FK_Tasks_Projects
        FOREIGN KEY (Project_ID)
        REFERENCES dbo.Projects(Project_ID)
);
GO

SELECT *
FROM dbo.Tasks;

SELECT
    name AS Foreign_Key_Name,
    OBJECT_NAME(parent_object_id) AS Table_Name,
    OBJECT_NAME(referenced_object_id) AS Referenced_Table
FROM sys.foreign_keys
WHERE parent_object_id = OBJECT_ID('dbo.Tasks');
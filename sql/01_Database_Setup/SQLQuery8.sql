USE TechNova_Analytics;
GO

CREATE TABLE dbo.Project_Expenses
(
    Expense_ID VARCHAR(15) PRIMARY KEY,

    Project_ID VARCHAR(10),

    Expense_Date DATE,

    Expense_Category VARCHAR(100),

    Expense_Amount_INR DECIMAL(15,2),

    CONSTRAINT FK_ProjectExpenses_Projects
        FOREIGN KEY (Project_ID)
        REFERENCES dbo.Projects(Project_ID)
);
GO

SELECT *
FROM dbo.Project_Expenses;

SELECT
    name AS Foreign_Key_Name,
    OBJECT_NAME(parent_object_id) AS Table_Name,
    OBJECT_NAME(referenced_object_id) AS Referenced_Table
FROM sys.foreign_keys
WHERE parent_object_id = OBJECT_ID('dbo.Project_Expenses');
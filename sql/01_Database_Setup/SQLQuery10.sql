USE TechNova_Analytics;
GO

-- 1. Rename Experience to Experience_Years
EXEC sp_rename
    'dbo.Employees.Experience',
    'Experience_Years',
    'COLUMN';
GO

-- 2. Add Employment_Status
ALTER TABLE dbo.Employees
ADD Employment_Status VARCHAR(30) NULL;
GO

-- 3. Add Project_Type
ALTER TABLE dbo.Projects
ADD Project_Type VARCHAR(100) NULL;
GO

-- 4. Add Priority
ALTER TABLE dbo.Tasks
ADD Priority VARCHAR(30) NULL;
GO
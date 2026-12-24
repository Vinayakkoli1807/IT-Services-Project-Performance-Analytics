
USE TechNova_Analytics;
GO

SELECT 'Clients' AS Table_Name, COUNT(*) AS Total_Rows FROM dbo.Clients
UNION ALL
SELECT 'Employees', COUNT(*) FROM dbo.Employees
UNION ALL
SELECT 'Projects', COUNT(*) FROM dbo.Projects
UNION ALL
SELECT 'Timesheets', COUNT(*) FROM dbo.Timesheets
UNION ALL
SELECT 'Revenue', COUNT(*) FROM dbo.Revenue
UNION ALL
SELECT 'Tasks', COUNT(*) FROM dbo.Tasks
UNION ALL
SELECT 'Project_Expenses', COUNT(*) FROM dbo.Project_Expenses
UNION ALL
SELECT 'Employee_Capacity', COUNT(*) FROM dbo.Employee_Capacity;


USE TechNova_Analytics;
GO

SELECT COUNT(*) AS Total_Clients
FROM dbo.Clients;

SELECT TOP 10 *
FROM dbo.Clients;



USE TechNova_Analytics;
GO

SELECT COUNT(*) AS Total_Employees
FROM dbo.Employees;

SELECT TOP 10 *
FROM dbo.Employees;




USE TechNova_Analytics;
GO

SELECT COUNT(*) AS Total_Projects
FROM dbo.Projects;

SELECT TOP 10 *
FROM dbo.Projects;



USE TechNova_Analytics;
GO

SELECT COUNT(*) AS Total_Capacity_Records
FROM dbo.Employee_Capacity;

SELECT TOP 10 *
FROM dbo.Employee_Capacity;


USE TechNova_Analytics;
GO

SELECT COUNT(*) AS Total_Timesheets
FROM dbo.Timesheets;

SELECT TOP 10 *
FROM dbo.Timesheets;



USE TechNova_Analytics;
GO

SELECT COUNT(*) AS Total_Revenue_Records
FROM dbo.Revenue;

SELECT TOP 10 *
FROM dbo.Revenue;



USE TechNova_Analytics;
GO

SELECT COUNT(*) AS Total_Tasks
FROM dbo.Tasks;

SELECT TOP 10 *
FROM dbo.Tasks;



USE TechNova_Analytics;
GO

SELECT COUNT(*) AS Total_Expense_Records
FROM dbo.Project_Expenses;

SELECT TOP 10 *
FROM dbo.Project_Expenses;



USE TechNova_Analytics;
GO

SELECT 'Clients' AS Table_Name, COUNT(*) AS Total_Rows FROM dbo.Clients
UNION ALL
SELECT 'Employees', COUNT(*) FROM dbo.Employees
UNION ALL
SELECT 'Projects', COUNT(*) FROM dbo.Projects
UNION ALL
SELECT 'Employee_Capacity', COUNT(*) FROM dbo.Employee_Capacity
UNION ALL
SELECT 'Timesheets', COUNT(*) FROM dbo.Timesheets
UNION ALL
SELECT 'Revenue', COUNT(*) FROM dbo.Revenue
UNION ALL
SELECT 'Tasks', COUNT(*) FROM dbo.Tasks
UNION ALL
SELECT 'Project_Expenses', COUNT(*) FROM dbo.Project_Expenses;






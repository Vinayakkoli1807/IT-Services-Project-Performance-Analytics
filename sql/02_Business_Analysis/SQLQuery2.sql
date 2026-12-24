
USE TechNova_Analytics;
GO

SELECT
    Project_Status,
    COUNT(*) AS Total_Projects,
    SUM(Budget_INR) AS Total_Budget_INR,
    SUM(Contract_Value_INR) AS Total_Contract_Value_INR,
    AVG(Budget_INR) AS Average_Project_Budget
FROM dbo.Projects
GROUP BY Project_Status
ORDER BY Total_Projects DESC;

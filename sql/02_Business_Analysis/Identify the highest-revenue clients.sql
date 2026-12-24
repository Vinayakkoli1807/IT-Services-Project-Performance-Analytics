
USE TechNova_Analytics;
GO

SELECT
    c.Client_ID,
    c.Client_Name,
    c.Industry,
    COUNT(DISTINCT p.Project_ID) AS Total_Projects,
    SUM(r.Revenue_Amount_INR) AS Total_Revenue_INR

FROM dbo.Clients c

INNER JOIN dbo.Projects p
    ON c.Client_ID = p.Client_ID

INNER JOIN dbo.Revenue r
    ON p.Project_ID = r.Project_ID

GROUP BY
    c.Client_ID,
    c.Client_Name,
    c.Industry

ORDER BY
    Total_Revenue_INR DESC;

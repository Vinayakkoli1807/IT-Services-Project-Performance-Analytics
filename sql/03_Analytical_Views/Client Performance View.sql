USE TechNova_Analytics;
GO

CREATE OR ALTER VIEW dbo.vw_Client_Performance
AS

WITH ClientProjects AS
(
    SELECT
        Client_ID,
        COUNT(*) AS Total_Projects,

        SUM(CASE
            WHEN Project_Status = 'Completed'
            THEN 1 ELSE 0
        END) AS Completed_Projects,

        SUM(CASE
            WHEN Project_Status = 'In Progress'
            THEN 1 ELSE 0
        END) AS Ongoing_Projects

    FROM dbo.Projects
    GROUP BY Client_ID
),
ClientRevenue AS
(
    SELECT
        p.Client_ID,
        SUM(r.Revenue_Amount_INR) AS Total_Revenue_INR
    FROM dbo.Projects p
    INNER JOIN dbo.Revenue r
        ON p.Project_ID = r.Project_ID
    GROUP BY p.Client_ID
)

SELECT
    c.Client_ID,
    c.Client_Name,
    c.Industry,
    c.Location,

    COALESCE(cp.Total_Projects, 0) AS Total_Projects,
    COALESCE(cp.Completed_Projects, 0) AS Completed_Projects,
    COALESCE(cp.Ongoing_Projects, 0) AS Ongoing_Projects,

    COALESCE(cr.Total_Revenue_INR, 0) AS Total_Revenue_INR,

    RANK() OVER (
        ORDER BY COALESCE(cr.Total_Revenue_INR, 0) DESC
    ) AS Revenue_Rank

FROM dbo.Clients c

LEFT JOIN ClientProjects cp
    ON c.Client_ID = cp.Client_ID

LEFT JOIN ClientRevenue cr
    ON c.Client_ID = cr.Client_ID;
GO


SELECT *
FROM dbo.vw_Client_Performance
ORDER BY Revenue_Rank;
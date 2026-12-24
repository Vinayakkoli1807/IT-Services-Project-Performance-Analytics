USE TechNova_Analytics;
GO

WITH ClientProjectSummary AS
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

    COALESCE(ps.Total_Projects, 0) AS Total_Projects,
    COALESCE(ps.Completed_Projects, 0) AS Completed_Projects,
    COALESCE(ps.Ongoing_Projects, 0) AS Ongoing_Projects,
    COALESCE(cr.Total_Revenue_INR, 0) AS Total_Revenue_INR,

    RANK() OVER (
        ORDER BY COALESCE(cr.Total_Revenue_INR, 0) DESC
    ) AS Revenue_Rank

FROM dbo.Clients c

LEFT JOIN ClientProjectSummary ps
    ON c.Client_ID = ps.Client_ID

LEFT JOIN ClientRevenue cr
    ON c.Client_ID = cr.Client_ID

ORDER BY Revenue_Rank;
USE TechNova_Analytics;
GO

WITH ProjectTaskSummary AS
(
    SELECT
        Project_ID,
        COUNT(*) AS Total_Tasks,

        SUM(CASE
            WHEN Task_Status = 'Completed'
            THEN 1 ELSE 0
        END) AS Completed_Tasks,

        SUM(CASE
            WHEN Task_Status = 'Pending'
            THEN 1 ELSE 0
        END) AS Pending_Tasks,

        SUM(CASE
            WHEN Task_Status = 'In Progress'
            THEN 1 ELSE 0
        END) AS In_Progress_Tasks,

        SUM(CASE
            WHEN Task_Status <> 'Completed'
                 AND Due_Date < CAST(GETDATE() AS DATE)
            THEN 1 ELSE 0
        END) AS Overdue_Tasks

    FROM dbo.Tasks
    GROUP BY Project_ID
)

SELECT
    p.Project_ID,
    p.Project_Name,
    p.Project_Status,

    COALESCE(s.Total_Tasks, 0) AS Total_Tasks,
    COALESCE(s.Completed_Tasks, 0) AS Completed_Tasks,
    COALESCE(s.Pending_Tasks, 0) AS Pending_Tasks,
    COALESCE(s.In_Progress_Tasks, 0) AS In_Progress_Tasks,
    COALESCE(s.Overdue_Tasks, 0) AS Overdue_Tasks,

    CAST(
        COALESCE(s.Completed_Tasks, 0) * 100.0
        / NULLIF(s.Total_Tasks, 0)
        AS DECIMAL(10,2)
    ) AS Task_Completion_Percentage

FROM dbo.Projects p
LEFT JOIN ProjectTaskSummary s
    ON p.Project_ID = s.Project_ID

ORDER BY
    Task_Completion_Percentage ASC,
    Overdue_Tasks DESC;
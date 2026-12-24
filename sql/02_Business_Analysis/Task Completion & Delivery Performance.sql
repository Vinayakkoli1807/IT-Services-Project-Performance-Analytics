
USE TechNova_Analytics;
GO

SELECT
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
    END) AS Overdue_Tasks,

    CAST(
        SUM(CASE
            WHEN Task_Status = 'Completed'
            THEN 1 ELSE 0
        END) * 100.0 / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS Task_Completion_Percentage

FROM dbo.Tasks;

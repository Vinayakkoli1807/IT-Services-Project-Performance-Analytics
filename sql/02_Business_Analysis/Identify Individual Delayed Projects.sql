
USE TechNova_Analytics;
GO

SELECT
    Project_ID,
    Project_Name,
    Project_Status,
    Start_Date,
    Planned_End_Date,
    Actual_End_Date,

    CASE
        WHEN Project_Status = 'Completed'
             AND Actual_End_Date > Planned_End_Date
        THEN DATEDIFF(
            DAY,
            Planned_End_Date,
            Actual_End_Date
        )

        WHEN Project_Status = 'In Progress'
             AND Planned_End_Date < CAST(GETDATE() AS DATE)
        THEN DATEDIFF(
            DAY,
            Planned_End_Date,
            CAST(GETDATE() AS DATE)
        )

        ELSE 0
    END AS Delay_Days

FROM dbo.Projects

WHERE
    (Project_Status = 'Completed'
     AND Actual_End_Date > Planned_End_Date)

    OR

    (Project_Status = 'In Progress'
     AND Planned_End_Date < CAST(GETDATE() AS DATE))

ORDER BY Delay_Days DESC;

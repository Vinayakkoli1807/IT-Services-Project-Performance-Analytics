
USE TechNova_Analytics;
GO

WITH ProjectSchedule AS
(
    SELECT
        Project_ID,
        Project_Name,
        Project_Status,
        Planned_End_Date,
        Actual_End_Date,

        CASE
            WHEN Project_Status = 'Completed'
                 AND Actual_End_Date > Planned_End_Date
            THEN 'Delayed'

            WHEN Project_Status = 'In Progress'
                 AND Planned_End_Date < CAST(GETDATE() AS DATE)
            THEN 'Delayed'

            ELSE 'On Schedule'
        END AS Schedule_Status

    FROM dbo.Projects
)

SELECT
    COUNT(*) AS Total_Projects,

    SUM(CASE
        WHEN Schedule_Status = 'Delayed'
        THEN 1 ELSE 0
    END) AS Delayed_Projects,

    SUM(CASE
        WHEN Schedule_Status = 'On Schedule'
        THEN 1 ELSE 0
    END) AS On_Schedule_Projects,

    CAST(
        SUM(CASE
            WHEN Schedule_Status = 'Delayed'
            THEN 1 ELSE 0
        END) * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS Delay_Percentage

FROM ProjectSchedule;

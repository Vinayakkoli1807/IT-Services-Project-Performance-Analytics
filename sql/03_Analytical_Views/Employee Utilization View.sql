USE TechNova_Analytics;
GO

CREATE OR ALTER VIEW dbo.vw_Employee_Utilization
AS

WITH EmployeeWork AS
(
    SELECT
        Employee_ID,
        CONVERT(CHAR(7), Work_Date, 126) AS Work_Month,
        SUM(Hours_Worked) AS Total_Hours_Worked,
        SUM(Billable_Hours) AS Total_Billable_Hours
    FROM dbo.Timesheets
    GROUP BY
        Employee_ID,
        CONVERT(CHAR(7), Work_Date, 126)
)

SELECT
    e.Employee_ID,
    e.Employee_Name,
    e.Department,
    ec.Month,

    ec.Available_Hours,

    COALESCE(ew.Total_Hours_Worked, 0)
        AS Total_Hours_Worked,

    COALESCE(ew.Total_Billable_Hours, 0)
        AS Total_Billable_Hours,

    COALESCE(ew.Total_Hours_Worked, 0)
        - COALESCE(ew.Total_Billable_Hours, 0)
        AS Non_Billable_Hours,

    CAST(
        COALESCE(ew.Total_Hours_Worked, 0) * 100.0
        / NULLIF(ec.Available_Hours, 0)
        AS DECIMAL(10,2)
    ) AS Capacity_Utilization_Percentage,

    CAST(
        COALESCE(ew.Total_Billable_Hours, 0) * 100.0
        / NULLIF(ec.Available_Hours, 0)
        AS DECIMAL(10,2)
    ) AS Billable_Utilization_Percentage,

    CASE
        WHEN COALESCE(ew.Total_Hours_Worked, 0) * 100.0
             / NULLIF(ec.Available_Hours, 0) < 60
            THEN 'Underutilized'

        WHEN COALESCE(ew.Total_Hours_Worked, 0) * 100.0
             / NULLIF(ec.Available_Hours, 0) <= 100
            THEN 'Optimal'

        ELSE 'Overutilized'
    END AS Utilization_Status

FROM dbo.Employee_Capacity ec

INNER JOIN dbo.Employees e
    ON ec.Employee_ID = e.Employee_ID

LEFT JOIN EmployeeWork ew
    ON ec.Employee_ID = ew.Employee_ID
    AND ec.Month = ew.Work_Month;
GO
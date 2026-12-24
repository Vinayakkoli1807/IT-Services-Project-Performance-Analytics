
USE TechNova_Analytics;
GO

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
),

EmployeeUtilization AS
(
    SELECT
        e.Employee_ID,
        e.Employee_Name,
        e.Department,
        ec.Month,
        ec.Available_Hours,

        COALESCE(ew.Total_Hours_Worked, 0)
            AS Total_Hours_Worked,

        CAST(
            COALESCE(ew.Total_Hours_Worked, 0) * 100.0 /
            NULLIF(ec.Available_Hours, 0)
            AS DECIMAL(10,2)
        ) AS Utilization_Percentage

    FROM dbo.Employee_Capacity ec

    INNER JOIN dbo.Employees e
        ON ec.Employee_ID = e.Employee_ID

    LEFT JOIN EmployeeWork ew
        ON ec.Employee_ID = ew.Employee_ID
        AND ec.Month = ew.Work_Month
)

SELECT
    Employee_ID,
    Employee_Name,
    Department,
    Month,
    Available_Hours,
    Total_Hours_Worked,
    Utilization_Percentage,

    CASE
        WHEN Utilization_Percentage < 60
            THEN 'Underutilized'

        WHEN Utilization_Percentage <= 100
            THEN 'Optimal'

        ELSE 'Overutilized'
    END AS Employee_Category

FROM EmployeeUtilization

ORDER BY Utilization_Percentage DESC;

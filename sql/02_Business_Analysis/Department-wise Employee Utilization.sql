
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

DepartmentSummary AS
(
    SELECT
        e.Department,
        ec.Month,
        COUNT(DISTINCT e.Employee_ID) AS Total_Employees,
        SUM(ec.Available_Hours) AS Available_Hours,

        SUM(COALESCE(ew.Total_Hours_Worked, 0))
            AS Total_Hours_Worked,

        SUM(COALESCE(ew.Total_Billable_Hours, 0))
            AS Total_Billable_Hours

    FROM dbo.Employee_Capacity ec

    INNER JOIN dbo.Employees e
        ON ec.Employee_ID = e.Employee_ID

    LEFT JOIN EmployeeWork ew
        ON ec.Employee_ID = ew.Employee_ID
        AND ec.Month = ew.Work_Month

    GROUP BY
        e.Department,
        ec.Month
)

SELECT
    Department,
    Month,
    Total_Employees,
    Available_Hours,
    Total_Hours_Worked,
    Total_Billable_Hours,

    CAST(
        Total_Hours_Worked * 100.0 /
        NULLIF(Available_Hours, 0)
        AS DECIMAL(10,2)
    ) AS Department_Utilization_Percentage,

    CAST(
        Total_Billable_Hours * 100.0 /
        NULLIF(Available_Hours, 0)
        AS DECIMAL(10,2)
    ) AS Department_Billable_Utilization

FROM DepartmentSummary

ORDER BY
    Month,
    Department_Utilization_Percentage DESC;

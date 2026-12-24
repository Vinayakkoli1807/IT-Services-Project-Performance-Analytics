USE TechNova_Analytics;
GO

WITH EmployeePerformance AS
(
    SELECT
        e.Employee_ID,
        e.Employee_Name,
        e.Department,

        COUNT(DISTINCT t.Project_ID) AS Projects_Worked_On,

        SUM(t.Hours_Worked) AS Total_Hours_Worked,

        SUM(t.Billable_Hours) AS Total_Billable_Hours,

        SUM(t.Hours_Worked - t.Billable_Hours)
            AS Non_Billable_Hours

    FROM dbo.Employees e

    INNER JOIN dbo.Timesheets t
        ON e.Employee_ID = t.Employee_ID

    GROUP BY
        e.Employee_ID,
        e.Employee_Name,
        e.Department
)

SELECT
    Employee_ID,
    Employee_Name,
    Department,
    Projects_Worked_On,
    Total_Hours_Worked,
    Total_Billable_Hours,
    Non_Billable_Hours,

    CAST(
        Total_Billable_Hours * 100.0
        / NULLIF(Total_Hours_Worked, 0)
        AS DECIMAL(10,2)
    ) AS Billable_Percentage,

    RANK() OVER (
        ORDER BY Total_Billable_Hours DESC
    ) AS Employee_Rank

FROM EmployeePerformance
ORDER BY Employee_Rank;
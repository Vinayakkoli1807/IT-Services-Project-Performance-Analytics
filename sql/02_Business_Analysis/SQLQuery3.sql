
USE TechNova_Analytics;
GO

WITH ExpenseSummary AS
(
    SELECT
        Project_ID,
        SUM(Expense_Amount_INR) AS Total_Expenses
    FROM dbo.Project_Expenses
    GROUP BY Project_ID
)

SELECT
    p.Project_ID,
    p.Project_Name,
    p.Project_Status,
    p.Budget_INR,
    COALESCE(e.Total_Expenses, 0) AS Total_Expenses,

    CASE
        WHEN COALESCE(e.Total_Expenses, 0) > p.Budget_INR
        THEN 'Over Budget'
        ELSE 'Within Budget'
    END AS Budget_Status,

    p.Planned_End_Date,
    p.Actual_End_Date,

    CASE
        WHEN p.Project_Status = 'Completed'
             AND p.Actual_End_Date > p.Planned_End_Date
        THEN 'Delayed'

        WHEN p.Project_Status = 'In Progress'
             AND p.Planned_End_Date < CAST(GETDATE() AS DATE)
        THEN 'Delayed'

        ELSE 'On Schedule'
    END AS Schedule_Status

FROM dbo.Projects p
LEFT JOIN ExpenseSummary e
    ON p.Project_ID = e.Project_ID

ORDER BY
    CASE
        WHEN COALESCE(e.Total_Expenses, 0) > p.Budget_INR
        THEN 1 ELSE 2
    END,
    p.Project_ID;

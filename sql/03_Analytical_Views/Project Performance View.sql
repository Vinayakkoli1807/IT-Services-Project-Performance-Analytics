USE TechNova_Analytics;
GO

CREATE OR ALTER VIEW dbo.vw_Project_Performance
AS

WITH RevenueSummary AS
(
    SELECT
        Project_ID,
        SUM(Revenue_Amount_INR) AS Total_Revenue
    FROM dbo.Revenue
    GROUP BY Project_ID
),
ExpenseSummary AS
(
    SELECT
        Project_ID,
        SUM(Expense_Amount_INR) AS Total_Expenses
    FROM dbo.Project_Expenses
    GROUP BY Project_ID
),
TaskSummary AS
(
    SELECT
        Project_ID,
        COUNT(*) AS Total_Tasks,

        SUM(CASE
            WHEN Task_Status = 'Completed'
            THEN 1 ELSE 0
        END) AS Completed_Tasks,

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
    c.Client_Name,
    c.Industry,

    p.Project_Status,
    p.Project_Type,

    p.Start_Date,
    p.Planned_End_Date,
    p.Actual_End_Date,

    p.Budget_INR,
    p.Contract_Value_INR,

    COALESCE(r.Total_Revenue, 0) AS Total_Revenue_INR,
    COALESCE(e.Total_Expenses, 0) AS Total_Expenses_INR,

    COALESCE(r.Total_Revenue, 0)
        - COALESCE(e.Total_Expenses, 0)
        AS Preliminary_Contribution_INR,

    COALESCE(t.Total_Tasks, 0) AS Total_Tasks,
    COALESCE(t.Completed_Tasks, 0) AS Completed_Tasks,
    COALESCE(t.Overdue_Tasks, 0) AS Overdue_Tasks,

    CAST(
        COALESCE(t.Completed_Tasks, 0) * 100.0
        / NULLIF(t.Total_Tasks, 0)
        AS DECIMAL(10,2)
    ) AS Task_Completion_Percentage

FROM dbo.Projects p

INNER JOIN dbo.Clients c
    ON p.Client_ID = c.Client_ID

LEFT JOIN RevenueSummary r
    ON p.Project_ID = r.Project_ID

LEFT JOIN ExpenseSummary e
    ON p.Project_ID = e.Project_ID

LEFT JOIN TaskSummary t
    ON p.Project_ID = t.Project_ID;
GO
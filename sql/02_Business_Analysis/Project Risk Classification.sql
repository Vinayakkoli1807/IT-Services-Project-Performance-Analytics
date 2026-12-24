USE TechNova_Analytics;
GO

WITH ExpenseSummary AS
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
            WHEN Task_Status <> 'Completed'
                 AND Due_Date < CAST(GETDATE() AS DATE)
            THEN 1 ELSE 0
        END) AS Overdue_Tasks

    FROM dbo.Tasks
    GROUP BY Project_ID
),
ProjectRisk AS
(
    SELECT
        p.Project_ID,
        p.Project_Name,
        p.Project_Status,
        p.Budget_INR,

        COALESCE(e.Total_Expenses, 0) AS Total_Expenses,

        COALESCE(t.Total_Tasks, 0) AS Total_Tasks,
        COALESCE(t.Overdue_Tasks, 0) AS Overdue_Tasks,

        CASE
            WHEN
                (p.Project_Status = 'Completed'
                 AND p.Actual_End_Date > p.Planned_End_Date)
                OR
                (p.Project_Status = 'In Progress'
                 AND p.Planned_End_Date < CAST(GETDATE() AS DATE))
            THEN 1 ELSE 0
        END AS Schedule_Risk,

        CASE
            WHEN COALESCE(e.Total_Expenses, 0) > p.Budget_INR
            THEN 1 ELSE 0
        END AS Budget_Risk,

        CASE
            WHEN COALESCE(t.Overdue_Tasks, 0) * 100.0
                 / NULLIF(t.Total_Tasks, 0) > 30
            THEN 1 ELSE 0
        END AS Task_Risk

    FROM dbo.Projects p

    LEFT JOIN ExpenseSummary e
        ON p.Project_ID = e.Project_ID

    LEFT JOIN TaskSummary t
        ON p.Project_ID = t.Project_ID
)

SELECT
    Project_ID,
    Project_Name,
    Project_Status,
    Budget_INR,
    Total_Expenses,
    Total_Tasks,
    Overdue_Tasks,

    Schedule_Risk,
    Budget_Risk,
    Task_Risk,

    (
        Schedule_Risk
        + Budget_Risk
        + Task_Risk
    ) AS Total_Risk_Factors,

    CASE
        WHEN Schedule_Risk + Budget_Risk + Task_Risk >= 2
            THEN 'High Risk'

        WHEN Schedule_Risk + Budget_Risk + Task_Risk = 1
            THEN 'Medium Risk'

        ELSE 'Low Risk'
    END AS Project_Risk_Level

FROM ProjectRisk

ORDER BY
    Total_Risk_Factors DESC,
    Project_Name;
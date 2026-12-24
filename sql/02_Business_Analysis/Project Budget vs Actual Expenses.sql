
USE TechNova_Analytics;
GO

WITH ProjectExpense AS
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
    p.Budget_INR,

    COALESCE(e.Total_Expenses, 0) AS Total_Expenses,

    p.Budget_INR -
    COALESCE(e.Total_Expenses, 0) AS Remaining_Budget,

    CASE
        WHEN COALESCE(e.Total_Expenses, 0) > p.Budget_INR
        THEN 'Over Budget'
        ELSE 'Within Budget'
    END AS Budget_Status

FROM dbo.Projects p

LEFT JOIN ProjectExpense e
    ON p.Project_ID = e.Project_ID

ORDER BY Total_Expenses DESC;

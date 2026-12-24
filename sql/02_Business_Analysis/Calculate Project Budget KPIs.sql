
USE TechNova_Analytics;
GO

WITH ProjectExpense AS
(
    SELECT
        Project_ID,
        SUM(Expense_Amount_INR) AS Total_Expenses
    FROM dbo.Project_Expenses
    GROUP BY Project_ID
),

ProjectSummary AS
(
    SELECT
        p.Project_ID,
        p.Budget_INR,
        COALESCE(e.Total_Expenses, 0) AS Total_Expenses,

        CASE
            WHEN COALESCE(e.Total_Expenses, 0) > p.Budget_INR
            THEN 1
            ELSE 0
        END AS Is_Over_Budget

    FROM dbo.Projects p
    LEFT JOIN ProjectExpense e
        ON p.Project_ID = e.Project_ID
)

SELECT
    COUNT(*) AS Total_Projects,

    SUM(Is_Over_Budget) AS Over_Budget_Projects,

    COUNT(*) - SUM(Is_Over_Budget)
        AS Within_Budget_Projects,

    CAST(
        SUM(Is_Over_Budget) * 100.0 / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS Over_Budget_Percentage,

    CAST(
        AVG(
            Total_Expenses * 100.0 /
            NULLIF(Budget_INR, 0)
        )
        AS DECIMAL(10,2)
    ) AS Average_Budget_Utilization_Percentage

FROM ProjectSummary;

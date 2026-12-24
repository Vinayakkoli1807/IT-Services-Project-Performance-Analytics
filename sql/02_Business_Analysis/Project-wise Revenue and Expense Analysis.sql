USE TechNova_Analytics;
GO

WITH ProjectRevenue AS
(
    SELECT
        Project_ID,
        SUM(Revenue_Amount_INR) AS Total_Revenue
    FROM dbo.Revenue
    GROUP BY Project_ID
),
ProjectExpense AS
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

    p.Contract_Value_INR,
    COALESCE(r.Total_Revenue, 0) AS Total_Revenue_INR,
    COALESCE(e.Total_Expenses, 0) AS Total_Expenses_INR,

    COALESCE(r.Total_Revenue, 0)
        - COALESCE(e.Total_Expenses, 0) AS Preliminary_Contribution_INR,

    CAST(
        (
            COALESCE(r.Total_Revenue, 0)
            - COALESCE(e.Total_Expenses, 0)
        ) * 100.0
        / NULLIF(COALESCE(r.Total_Revenue, 0), 0)
        AS DECIMAL(10,2)
    ) AS Preliminary_Margin_Percentage

FROM dbo.Projects p

LEFT JOIN ProjectRevenue r
    ON p.Project_ID = r.Project_ID

LEFT JOIN ProjectExpense e
    ON p.Project_ID = e.Project_ID

ORDER BY Preliminary_Contribution_INR DESC;
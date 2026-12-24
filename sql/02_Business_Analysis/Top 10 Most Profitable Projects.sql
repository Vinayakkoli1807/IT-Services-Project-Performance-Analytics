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
),
ProjectPerformance AS
(
    SELECT
        p.Project_ID,
        p.Project_Name,
        p.Project_Status,

        COALESCE(r.Total_Revenue, 0) AS Total_Revenue,
        COALESCE(e.Total_Expenses, 0) AS Total_Expenses,

        COALESCE(r.Total_Revenue, 0)
        - COALESCE(e.Total_Expenses, 0)
            AS Preliminary_Contribution

    FROM dbo.Projects p

    LEFT JOIN ProjectRevenue r
        ON p.Project_ID = r.Project_ID

    LEFT JOIN ProjectExpense e
        ON p.Project_ID = e.Project_ID
)

SELECT TOP 10
    Project_ID,
    Project_Name,
    Project_Status,
    Total_Revenue,
    Total_Expenses,
    Preliminary_Contribution,

    DENSE_RANK() OVER (
        ORDER BY Preliminary_Contribution DESC
    ) AS Contribution_Rank

FROM ProjectPerformance
ORDER BY Preliminary_Contribution DESC;
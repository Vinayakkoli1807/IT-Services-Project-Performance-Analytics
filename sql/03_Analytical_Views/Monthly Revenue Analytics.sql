USE TechNova_Analytics;
GO

CREATE OR ALTER VIEW dbo.vw_Monthly_Revenue
AS

WITH MonthlyRevenue AS
(
    SELECT
        YEAR(Revenue_Date) AS Revenue_Year,
        MONTH(Revenue_Date) AS Revenue_Month,
        SUM(Revenue_Amount_INR) AS Total_Revenue_INR,
        COUNT(DISTINCT Project_ID) AS Active_Projects
    FROM dbo.Revenue
    GROUP BY
        YEAR(Revenue_Date),
        MONTH(Revenue_Date)
)

SELECT
    Revenue_Year,
    Revenue_Month,

    DATEFROMPARTS(
        Revenue_Year,
        Revenue_Month,
        1
    ) AS Revenue_Month_Date,

    DATENAME(
        MONTH,
        DATEFROMPARTS(Revenue_Year, Revenue_Month, 1)
    ) AS Month_Name,

    Total_Revenue_INR,
    Active_Projects,

    LAG(Total_Revenue_INR) OVER (
        ORDER BY Revenue_Year, Revenue_Month
    ) AS Previous_Month_Revenue,

    CAST(
        (
            Total_Revenue_INR -
            LAG(Total_Revenue_INR) OVER (
                ORDER BY Revenue_Year, Revenue_Month
            )
        ) * 100.0
        /
        NULLIF(
            LAG(Total_Revenue_INR) OVER (
                ORDER BY Revenue_Year, Revenue_Month
            ),
            0
        )
        AS DECIMAL(10,2)
    ) AS Revenue_Growth_Percentage

FROM MonthlyRevenue;
GO
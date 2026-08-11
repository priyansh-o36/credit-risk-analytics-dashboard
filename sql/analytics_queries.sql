WITH CustomerStats AS (
    SELECT 
        CLIENTNUM,
        Card_Category,
        Total_Trans_Ct AS Frequency,
        Total_Trans_Amt AS Monetary
    FROM bank_churners
)
SELECT 
    CLIENTNUM,
    Card_Category,
    Frequency,
    Monetary,
    NTILE(4) OVER (ORDER BY Frequency DESC) AS F_Tier,
    NTILE(4) OVER (ORDER BY Monetary DESC) AS M_Tier
FROM CustomerStats;


SELECT 
    Income_Category,
    Card_Category,
    CASE 
        WHEN Avg_Utilization_Ratio >= 0.75 THEN 'High Risk (>=75%)'
        WHEN Avg_Utilization_Ratio >= 0.30 THEN 'Medium Risk (30-74%)'
        ELSE 'Low Risk (<30%)'
    END AS Risk_Band,
    COUNT(CLIENTNUM) AS Total_Customers,
    ROUND(AVG(Total_Revolving_Bal), 2) AS Avg_Revolving_Balance
FROM bank_churners
GROUP BY Income_Category, Card_Category, Risk_Band;


SELECT 
    FLOOR(Customer_Age / 10) * 10 AS Age_Decade,
    Gender,
    COUNT(CLIENTNUM) AS Total_Users,
    SUM(CASE WHEN Attrition_Flag = 'Attrited Customer' THEN 1 ELSE 0 END) AS Churned_Users,
    ROUND(SUM(CASE WHEN Attrition_Flag = 'Attrited Customer' THEN 1 ELSE 0 END) * 100.0 / COUNT(CLIENTNUM), 2) AS Churn_Rate_Pct
FROM bank_churners
GROUP BY Age_Decade, Gender
ORDER BY Age_Decade;
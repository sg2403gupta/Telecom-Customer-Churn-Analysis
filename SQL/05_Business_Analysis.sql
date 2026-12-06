/*
Project : Telecom Customer Churn Analysis & Retention Insights
Script  : 05_Business_Analysis.sql
Purpose : Business-focused churn analysis using the cleaned customer table.

Interpretation:
- Churn rates describe associations in this cross-sectional dataset.
- They do not establish that a contract, payment method or service caused churn.
- MonthlyCharges associated with churned customers are not verified lost revenue.
*/

USE Telecom_Churn_Analysis;
GO

IF OBJECT_ID(N'dbo.Telco_Churn_Cleaned', N'U') IS NULL
BEGIN
    THROW 50005, 'Cleaned table not found. Run 03_Data_Cleaning.sql first.', 1;
END;
GO

-- 1. Overall business KPIs.
SELECT
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    SUM(CASE WHEN Churn = 'No' THEN 1 ELSE 0 END) AS Retained_Customers,
    CAST(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS Churn_Rate_Percent,
    CAST(
        100.0 * SUM(CASE WHEN Churn = 'No' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS Retention_Rate_Percent,
    AVG(CAST(tenure AS DECIMAL(10,2))) AS Average_Tenure_Months,
    AVG(MonthlyCharges) AS Average_Monthly_Charges,
    SUM(MonthlyCharges) AS Total_Monthly_Charges
FROM dbo.Telco_Churn_Cleaned;
GO

-- 2. Churn by contract type.
SELECT
    Contract,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    CAST(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS Churn_Rate_Percent
FROM dbo.Telco_Churn_Cleaned
GROUP BY Contract
ORDER BY Churn_Rate_Percent DESC;
GO

-- 3. Churn by internet service.
SELECT
    InternetService,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    CAST(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS Churn_Rate_Percent
FROM dbo.Telco_Churn_Cleaned
GROUP BY InternetService
ORDER BY Churn_Rate_Percent DESC;
GO

-- 4. Churn by tenure group.
SELECT
    Tenure_Group,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    CAST(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS Churn_Rate_Percent
FROM (
    SELECT
        Churn,
        CASE
            WHEN tenure BETWEEN 0 AND 12 THEN '0-12 Months'
            WHEN tenure BETWEEN 13 AND 24 THEN '13-24 Months'
            WHEN tenure BETWEEN 25 AND 48 THEN '25-48 Months'
            WHEN tenure BETWEEN 49 AND 72 THEN '49-72 Months'
            ELSE 'Out of Range'
        END AS Tenure_Group,
        CASE
            WHEN tenure BETWEEN 0 AND 12 THEN 1
            WHEN tenure BETWEEN 13 AND 24 THEN 2
            WHEN tenure BETWEEN 25 AND 48 THEN 3
            WHEN tenure BETWEEN 49 AND 72 THEN 4
            ELSE 5
        END AS Tenure_Sort
    FROM dbo.Telco_Churn_Cleaned
) AS Customer_Tenure
GROUP BY Tenure_Group, Tenure_Sort
ORDER BY Tenure_Sort;
GO

-- 5. Churn by payment method.
SELECT
    PaymentMethod,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    CAST(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS Churn_Rate_Percent
FROM dbo.Telco_Churn_Cleaned
GROUP BY PaymentMethod
ORDER BY Churn_Rate_Percent DESC;
GO

-- 6. Churn by senior-citizen status.
SELECT
    SeniorCitizen,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    CAST(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS Churn_Rate_Percent
FROM dbo.Telco_Churn_Cleaned
GROUP BY SeniorCitizen
ORDER BY SeniorCitizen;
GO

-- 7. Churn by gender and dependents.
SELECT
    gender,
    Dependents,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    CAST(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS Churn_Rate_Percent
FROM dbo.Telco_Churn_Cleaned
GROUP BY gender, Dependents
ORDER BY gender, Dependents;
GO

-- 8. Churn by paperless billing.
SELECT
    PaperlessBilling,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    CAST(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS Churn_Rate_Percent
FROM dbo.Telco_Churn_Cleaned
GROUP BY PaperlessBilling
ORDER BY Churn_Rate_Percent DESC;
GO

-- 9. Churn by technical support and online security.
SELECT
    TechSupport,
    OnlineSecurity,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    CAST(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS Churn_Rate_Percent
FROM dbo.Telco_Churn_Cleaned
GROUP BY TechSupport, OnlineSecurity
ORDER BY Churn_Rate_Percent DESC;
GO

-- 10. Monthly charges comparison by churn status.
SELECT
    Churn,
    COUNT(*) AS Customer_Count,
    AVG(MonthlyCharges) AS Average_Monthly_Charges,
    SUM(MonthlyCharges) AS Sum_Monthly_Charges,
    AVG(TotalCharges) AS Average_Total_Charges
FROM dbo.Telco_Churn_Cleaned
GROUP BY Churn
ORDER BY Churn;
GO

-- 11. Monthly charges associated with churned customers by contract.
-- This is an exposure/association metric, not realised or forecast lost revenue.
SELECT
    Contract,
    COUNT(*) AS Churned_Customers,
    SUM(MonthlyCharges) AS Churned_Customer_Monthly_Charges,
    AVG(MonthlyCharges) AS Average_Monthly_Charges
FROM dbo.Telco_Churn_Cleaned
WHERE Churn = 'Yes'
GROUP BY Contract
ORDER BY Churned_Customer_Monthly_Charges DESC;
GO

-- 12. Contract x internet-service churn matrix.
SELECT
    Contract,
    InternetService,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    CAST(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS Churn_Rate_Percent
FROM dbo.Telco_Churn_Cleaned
GROUP BY Contract, InternetService
ORDER BY
    CASE Contract
        WHEN 'Month-to-month' THEN 1
        WHEN 'One year' THEN 2
        WHEN 'Two year' THEN 3
        ELSE 4
    END,
    InternetService;
GO

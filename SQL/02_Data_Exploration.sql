/*
Project : Telecom Customer Churn Analysis & Retention Insights
Script  : 02_Data_Exploration.sql
Purpose : Explore the staging dataset before creating the cleaned table.
*/

USE Telecom_Churn_Analysis;
GO

-- 1. Dataset size and uniqueness.
SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT customerID) AS Unique_Customers
FROM dbo.Telco_Churn_Staging;
GO

-- 2. Churn distribution.
SELECT
    Churn,
    COUNT(*) AS Customer_Count,
    CAST(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER ()
        AS DECIMAL(10,2)
    ) AS Customer_Percentage
FROM dbo.Telco_Churn_Staging
GROUP BY Churn
ORDER BY Customer_Count DESC;
GO

-- 3. Customer demographics.
SELECT
    gender,
    COUNT(*) AS Customer_Count
FROM dbo.Telco_Churn_Staging
GROUP BY gender
ORDER BY Customer_Count DESC;
GO

SELECT
    SeniorCitizen,
    COUNT(*) AS Customer_Count
FROM dbo.Telco_Churn_Staging
GROUP BY SeniorCitizen
ORDER BY SeniorCitizen;
GO

SELECT
    Partner,
    Dependents,
    COUNT(*) AS Customer_Count
FROM dbo.Telco_Churn_Staging
GROUP BY Partner, Dependents
ORDER BY Customer_Count DESC;
GO

-- 4. Tenure distribution and summary.
SELECT
    MIN(tenure) AS Minimum_Tenure_Months,
    MAX(tenure) AS Maximum_Tenure_Months,
    AVG(CAST(tenure AS DECIMAL(10,2))) AS Average_Tenure_Months
FROM dbo.Telco_Churn_Staging;
GO

SELECT
    CASE
        WHEN tenure BETWEEN 0 AND 12 THEN '0-12 Months'
        WHEN tenure BETWEEN 13 AND 24 THEN '13-24 Months'
        WHEN tenure BETWEEN 25 AND 48 THEN '25-48 Months'
        WHEN tenure BETWEEN 49 AND 72 THEN '49-72 Months'
        ELSE 'Out of Range'
    END AS Tenure_Group,
    COUNT(*) AS Customer_Count
FROM dbo.Telco_Churn_Staging
GROUP BY
    CASE
        WHEN tenure BETWEEN 0 AND 12 THEN '0-12 Months'
        WHEN tenure BETWEEN 13 AND 24 THEN '13-24 Months'
        WHEN tenure BETWEEN 25 AND 48 THEN '25-48 Months'
        WHEN tenure BETWEEN 49 AND 72 THEN '49-72 Months'
        ELSE 'Out of Range'
    END
ORDER BY MIN(tenure);
GO

-- 5. Contract, billing and payment profile.
SELECT Contract, COUNT(*) AS Customer_Count
FROM dbo.Telco_Churn_Staging
GROUP BY Contract
ORDER BY Customer_Count DESC;
GO

SELECT PaymentMethod, COUNT(*) AS Customer_Count
FROM dbo.Telco_Churn_Staging
GROUP BY PaymentMethod
ORDER BY Customer_Count DESC;
GO

SELECT PaperlessBilling, COUNT(*) AS Customer_Count
FROM dbo.Telco_Churn_Staging
GROUP BY PaperlessBilling;
GO

-- 6. Service adoption.
SELECT InternetService, COUNT(*) AS Customer_Count
FROM dbo.Telco_Churn_Staging
GROUP BY InternetService
ORDER BY Customer_Count DESC;
GO

SELECT PhoneService, COUNT(*) AS Customer_Count
FROM dbo.Telco_Churn_Staging
GROUP BY PhoneService;
GO

SELECT MultipleLines, COUNT(*) AS Customer_Count
FROM dbo.Telco_Churn_Staging
GROUP BY MultipleLines;
GO

SELECT
    TechSupport,
    OnlineSecurity,
    DeviceProtection,
    OnlineBackup,
    COUNT(*) AS Customer_Count
FROM dbo.Telco_Churn_Staging
GROUP BY
    TechSupport,
    OnlineSecurity,
    DeviceProtection,
    OnlineBackup
ORDER BY Customer_Count DESC;
GO

-- 7. Charge profile. TRY_CONVERT handles blank/non-numeric TotalCharges safely.
SELECT
    MIN(MonthlyCharges) AS Minimum_Monthly_Charges,
    MAX(MonthlyCharges) AS Maximum_Monthly_Charges,
    AVG(MonthlyCharges) AS Average_Monthly_Charges,
    SUM(MonthlyCharges) AS Total_Monthly_Charges
FROM dbo.Telco_Churn_Staging;
GO

SELECT
    MIN(TRY_CONVERT(DECIMAL(10,2), NULLIF(TRIM(TotalCharges), '')))
        AS Minimum_Total_Charges,
    MAX(TRY_CONVERT(DECIMAL(10,2), NULLIF(TRIM(TotalCharges), '')))
        AS Maximum_Total_Charges,
    AVG(TRY_CONVERT(DECIMAL(10,2), NULLIF(TRIM(TotalCharges), '')))
        AS Average_Total_Charges
FROM dbo.Telco_Churn_Staging;
GO

-- 8. Preliminary charge comparison by churn status.
SELECT
    Churn,
    COUNT(*) AS Customer_Count,
    AVG(MonthlyCharges) AS Average_Monthly_Charges,
    AVG(TRY_CONVERT(DECIMAL(10,2), NULLIF(TRIM(TotalCharges), '')))
        AS Average_Total_Charges
FROM dbo.Telco_Churn_Staging
GROUP BY Churn
ORDER BY Churn;
GO

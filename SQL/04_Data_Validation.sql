/*
Project : Telecom Customer Churn Analysis & Retention Insights
Script  : 04_Data_Validation.sql
Purpose : Validate the cleaned table after the cleaning step.

For row-returning checks, zero rows means no records violated that check.
For count checks, zero means the validation passed.
*/

USE Telecom_Churn_Analysis;
GO

IF OBJECT_ID(N'dbo.Telco_Churn_Cleaned', N'U') IS NULL
BEGIN
    THROW 50004, 'Cleaned table not found. Run 03_Data_Cleaning.sql first.', 1;
END;
GO

-- 1. Row count and customer uniqueness.
SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT customerID) AS Unique_Customers,
    COUNT(*) - COUNT(DISTINCT customerID) AS Duplicate_ID_Excess_Rows
FROM dbo.Telco_Churn_Cleaned;
GO

SELECT
    customerID,
    COUNT(*) AS Duplicate_Count
FROM dbo.Telco_Churn_Cleaned
GROUP BY customerID
HAVING COUNT(*) > 1;
GO

-- 2. Missing values across all columns.
SELECT
    SUM(CASE WHEN customerID IS NULL THEN 1 ELSE 0 END) AS customerID_missing,
    SUM(CASE WHEN gender IS NULL THEN 1 ELSE 0 END) AS gender_missing,
    SUM(CASE WHEN SeniorCitizen IS NULL THEN 1 ELSE 0 END) AS SeniorCitizen_missing,
    SUM(CASE WHEN Partner IS NULL THEN 1 ELSE 0 END) AS Partner_missing,
    SUM(CASE WHEN Dependents IS NULL THEN 1 ELSE 0 END) AS Dependents_missing,
    SUM(CASE WHEN tenure IS NULL THEN 1 ELSE 0 END) AS tenure_missing,
    SUM(CASE WHEN PhoneService IS NULL THEN 1 ELSE 0 END) AS PhoneService_missing,
    SUM(CASE WHEN MultipleLines IS NULL THEN 1 ELSE 0 END) AS MultipleLines_missing,
    SUM(CASE WHEN InternetService IS NULL THEN 1 ELSE 0 END) AS InternetService_missing,
    SUM(CASE WHEN OnlineSecurity IS NULL THEN 1 ELSE 0 END) AS OnlineSecurity_missing,
    SUM(CASE WHEN OnlineBackup IS NULL THEN 1 ELSE 0 END) AS OnlineBackup_missing,
    SUM(CASE WHEN DeviceProtection IS NULL THEN 1 ELSE 0 END) AS DeviceProtection_missing,
    SUM(CASE WHEN TechSupport IS NULL THEN 1 ELSE 0 END) AS TechSupport_missing,
    SUM(CASE WHEN StreamingTV IS NULL THEN 1 ELSE 0 END) AS StreamingTV_missing,
    SUM(CASE WHEN StreamingMovies IS NULL THEN 1 ELSE 0 END) AS StreamingMovies_missing,
    SUM(CASE WHEN Contract IS NULL THEN 1 ELSE 0 END) AS Contract_missing,
    SUM(CASE WHEN PaperlessBilling IS NULL THEN 1 ELSE 0 END) AS PaperlessBilling_missing,
    SUM(CASE WHEN PaymentMethod IS NULL THEN 1 ELSE 0 END) AS PaymentMethod_missing,
    SUM(CASE WHEN MonthlyCharges IS NULL THEN 1 ELSE 0 END) AS MonthlyCharges_missing,
    SUM(CASE WHEN TotalCharges IS NULL THEN 1 ELSE 0 END) AS TotalCharges_missing,
    SUM(CASE WHEN Churn IS NULL THEN 1 ELSE 0 END) AS Churn_missing
FROM dbo.Telco_Churn_Cleaned;
GO

-- Inspect the expected TotalCharges missing records.
SELECT
    customerID,
    tenure,
    MonthlyCharges,
    TotalCharges
FROM dbo.Telco_Churn_Cleaned
WHERE TotalCharges IS NULL;
GO

-- 3. Numeric ranges.
SELECT
    MIN(SeniorCitizen) AS Min_SeniorCitizen,
    MAX(SeniorCitizen) AS Max_SeniorCitizen,
    MIN(tenure) AS Min_Tenure,
    MAX(tenure) AS Max_Tenure,
    MIN(MonthlyCharges) AS Min_MonthlyCharges,
    MAX(MonthlyCharges) AS Max_MonthlyCharges,
    MIN(TotalCharges) AS Min_TotalCharges,
    MAX(TotalCharges) AS Max_TotalCharges
FROM dbo.Telco_Churn_Cleaned;
GO

SELECT *
FROM dbo.Telco_Churn_Cleaned
WHERE
    (SeniorCitizen IS NOT NULL AND SeniorCitizen NOT IN (0, 1))
    OR (tenure IS NOT NULL AND (tenure < 0 OR tenure > 72))
    OR (MonthlyCharges IS NOT NULL AND MonthlyCharges <= 0)
    OR (TotalCharges IS NOT NULL AND TotalCharges < 0);
GO

-- 4. TotalCharges/tenure consistency.
-- The expected pattern in this dataset is NULL TotalCharges at tenure = 0,
-- and non-NULL TotalCharges when tenure > 0.
SELECT
    customerID,
    tenure,
    MonthlyCharges,
    TotalCharges
FROM dbo.Telco_Churn_Cleaned
WHERE
    (tenure = 0 AND TotalCharges IS NOT NULL)
    OR (tenure > 0 AND TotalCharges IS NULL);
GO

-- 5. Allowed categorical values.
SELECT DISTINCT Churn
FROM dbo.Telco_Churn_Cleaned
ORDER BY Churn;
GO

SELECT DISTINCT Contract
FROM dbo.Telco_Churn_Cleaned
ORDER BY Contract;
GO

SELECT DISTINCT PaymentMethod
FROM dbo.Telco_Churn_Cleaned
ORDER BY PaymentMethod;
GO

SELECT DISTINCT InternetService
FROM dbo.Telco_Churn_Cleaned
ORDER BY InternetService;
GO

-- Return any rows containing values outside the expected categories.
SELECT *
FROM dbo.Telco_Churn_Cleaned
WHERE
    (Churn IS NOT NULL AND Churn NOT IN ('Yes', 'No'))
    OR (Contract IS NOT NULL AND Contract NOT IN ('Month-to-month', 'One year', 'Two year'))
    OR (PaymentMethod IS NOT NULL AND PaymentMethod NOT IN (
        'Electronic check',
        'Mailed check',
        'Bank transfer (automatic)',
        'Credit card (automatic)'
    ))
    OR (InternetService IS NOT NULL AND InternetService NOT IN ('DSL', 'Fiber optic', 'No'))
    OR (gender IS NOT NULL AND gender NOT IN ('Female', 'Male'))
    OR (Partner IS NOT NULL AND Partner NOT IN ('Yes', 'No'))
    OR (Dependents IS NOT NULL AND Dependents NOT IN ('Yes', 'No'))
    OR (PhoneService IS NOT NULL AND PhoneService NOT IN ('Yes', 'No'))
    OR (PaperlessBilling IS NOT NULL AND PaperlessBilling NOT IN ('Yes', 'No'));
GO

-- 6. Service consistency.
SELECT *
FROM dbo.Telco_Churn_Cleaned
WHERE
    (
        InternetService = 'No'
        AND (
            OnlineSecurity <> 'No internet service'
            OR OnlineBackup <> 'No internet service'
            OR DeviceProtection <> 'No internet service'
            OR TechSupport <> 'No internet service'
            OR StreamingTV <> 'No internet service'
            OR StreamingMovies <> 'No internet service'
        )
    )
    OR (
        PhoneService = 'No'
        AND MultipleLines <> 'No phone service'
    )
    OR (
        PhoneService = 'Yes'
        AND MultipleLines = 'No phone service'
    );
GO

-- 7. Churn distribution after cleaning.
SELECT
    Churn,
    COUNT(*) AS Customer_Count,
    CAST(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER ()
        AS DECIMAL(10,2)
    ) AS Customer_Percentage
FROM dbo.Telco_Churn_Cleaned
GROUP BY Churn
ORDER BY Churn;
GO

/*
Project : Telecom Customer Churn Analysis & Retention Insights
Script  : 03_Data_Cleaning.sql
Purpose : Create dbo.Telco_Churn_Cleaned from the unchanged staging table.

Cleaning decision:
- Convert TotalCharges to DECIMAL(10,2).
- Convert blank TotalCharges values to NULL.
- Do not replace the 11 missing TotalCharges values with zero.
- The missing values correspond to customers with tenure = 0.

SAFETY:
This script intentionally stops if the cleaned table already exists.
If you need to rebuild it, first back up the table and then remove the
existing dbo.Telco_Churn_Cleaned table deliberately.
*/

USE Telecom_Churn_Analysis;
GO

IF OBJECT_ID(N'dbo.Telco_Churn_Staging', N'U') IS NULL
BEGIN
    THROW 50002, 'Source table dbo.Telco_Churn_Staging does not exist.', 1;
END;
GO

IF OBJECT_ID(N'dbo.Telco_Churn_Cleaned', N'U') IS NOT NULL
BEGIN
    THROW 50003,
        'dbo.Telco_Churn_Cleaned already exists. No table was changed. Back it up and intentionally drop it before rebuilding.',
        1;
END;
GO

SELECT
    customerID,
    gender,
    SeniorCitizen,
    Partner,
    Dependents,
    tenure,
    PhoneService,
    MultipleLines,
    InternetService,
    OnlineSecurity,
    OnlineBackup,
    DeviceProtection,
    TechSupport,
    StreamingTV,
    StreamingMovies,
    Contract,
    PaperlessBilling,
    PaymentMethod,
    MonthlyCharges,
    TRY_CONVERT(
        DECIMAL(10,2),
        NULLIF(TRIM(TotalCharges), '')
    ) AS TotalCharges,
    Churn
INTO dbo.Telco_Churn_Cleaned
FROM dbo.Telco_Churn_Staging;
GO

-- Confirm that the cleaned table was created.
SELECT
    COUNT(*) AS Total_Cleaned_Rows,
    COUNT(DISTINCT customerID) AS Unique_Customers,
    SUM(CASE WHEN TotalCharges IS NULL THEN 1 ELSE 0 END)
        AS Missing_TotalCharges
FROM dbo.Telco_Churn_Cleaned;
GO

-- Confirm the resulting TotalCharges data type.
SELECT
    COLUMN_NAME,
    DATA_TYPE,
    NUMERIC_PRECISION,
    NUMERIC_SCALE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo'
  AND TABLE_NAME = 'Telco_Churn_Cleaned'
  AND COLUMN_NAME = 'TotalCharges';
GO

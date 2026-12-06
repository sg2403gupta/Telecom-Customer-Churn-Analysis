/*
Project : Telecom Customer Churn Analysis & Retention Insights
Script  : 01_Import.sql
Purpose : Create/select the project database and verify the imported staging table.

IMPORTANT:
- Import the source CSV into dbo.Telco_Churn_Staging using the SQL Server
  Import Flat File / Import Data wizard before running the later scripts.
- This script does not overwrite or modify the staging table.
*/

CREATE DATABASE Telecom_Churn_Analysis;


USE Telecom_Churn_Analysis;
GO

-- Basic import checks.
SELECT
    COUNT(*) AS Total_Staging_Rows,
    COUNT(DISTINCT customerID) AS Unique_Customer_IDs,
    SUM(CASE WHEN customerID IS NULL THEN 1 ELSE 0 END) AS Missing_Customer_IDs
FROM dbo.Telco_Churn_Staging;
GO

-- Inspect the imported columns and their data types.
SELECT
    COLUMN_NAME,
    DATA_TYPE,
    CHARACTER_MAXIMUM_LENGTH,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo'
  AND TABLE_NAME = 'Telco_Churn_Staging'
ORDER BY ORDINAL_POSITION;
GO

-- Preview imported records.
SELECT TOP (10) *
FROM dbo.Telco_Churn_Staging;
GO

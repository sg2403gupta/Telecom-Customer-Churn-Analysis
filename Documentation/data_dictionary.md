# Data Dictionary
## Telecom Customer Churn Analysis & Retention Insights

---

## 1. Project Information

| Attribute | Description |
|---|---|
| Project Name | Telecom Customer Churn Analysis & Retention Insights |
| Dataset | Telco Customer Churn |
| Source File | WA_Fn-UseC_-Telco-Customer-Churn.csv |
| Database | Telecom_Churn_Analysis |
| Staging Table | dbo.Telco_Churn_Staging |
| Cleaned Table | dbo.Telco_Churn_Cleaned |
| Total Records | 7,043 |
| Total Columns | 21 |
| Unique Customers | 7,043 |
| Target Variable | Churn |

### Project Objective

The objective of this project is to analyse customer churn patterns in the telecommunications industry and identify customer segments associated with higher churn rates.

The analysis focuses on customer demographics, service subscriptions, contract preferences, payment methods, tenure, and billing behaviour.

---

## 2. Dataset Overview

The dataset contains customer-level information for 7,043 telecommunications customers.

Each row represents one unique customer, and each column describes a customer attribute, subscribed service, billing detail, or churn status.

| Category | Number of Columns | Description |
|---|---:|---|
| Customer Identification | 1 | Unique customer identifier |
| Demographics | 4 | Gender, age-related indicator, partner and dependent information |
| Customer Tenure | 1 | Duration of customer relationship |
| Services | 9 | Telephone, internet and additional services |
| Contract & Payment | 3 | Contract type, billing preference and payment method |
| Billing | 2 | Monthly and total charges |
| Churn | 1 | Customer churn status |
| **Total** | **21** | |

---

## 3. Column-Level Data Dictionary

### 3.1 Customer Identification

| Column Name | Data Type | Description | Example |
|---|---|---|---|
| customerID | VARCHAR | Unique identifier assigned to each customer. | 7590-VHVEG |

**Business Purpose:**
- Identify individual customers.
- Check duplicate customer records.
- Support customer-level analysis.

### 3.2 Customer Demographics

| Column Name | Data Type | Description | Possible Values |
|---|---|---|---|
| gender | VARCHAR | Gender of the customer. | Female, Male |
| SeniorCitizen | INT | Indicates whether the customer is a senior citizen. | 0, 1 |
| Partner | VARCHAR | Indicates whether the customer has a partner. | Yes, No |
| Dependents | VARCHAR | Indicates whether the customer has dependents. | Yes, No |

**SeniorCitizen Encoding:**

| Value | Meaning |
|---|---|
| 0 | Not a senior citizen |
| 1 | Senior citizen |

**Business Purpose:**
- Analyse churn across demographic segments.
- Compare customer retention patterns.
- Identify demographic groups with different churn rates.

### 3.3 Customer Tenure

| Column Name | Data Type | Description | Unit / Values |
|---|---|---|---|
| tenure | INT | Number of months the customer has remained with the company. | 0–72 months |

**Business Purpose:**
- Analyse customer retention duration.
- Identify early-stage churn patterns.
- Compare churn rates across tenure groups.

### 3.4 Telephone and Internet Services

| Column Name | Data Type | Description | Possible Values |
|---|---|---|---|
| PhoneService | VARCHAR | Indicates whether the customer subscribes to telephone service. | Yes, No |
| MultipleLines | VARCHAR | Indicates whether the customer has multiple telephone lines. | Yes, No, No phone service |
| InternetService | VARCHAR | Type of internet service subscribed to by the customer. | DSL, Fiber optic, No |
| OnlineSecurity | VARCHAR | Indicates whether the customer subscribes to online security services. | Yes, No, No internet service |
| OnlineBackup | VARCHAR | Indicates whether the customer subscribes to online backup services. | Yes, No, No internet service |
| DeviceProtection | VARCHAR | Indicates whether the customer subscribes to device protection services. | Yes, No, No internet service |
| TechSupport | VARCHAR | Indicates whether the customer subscribes to technical support services. | Yes, No, No internet service |
| StreamingTV | VARCHAR | Indicates whether the customer subscribes to streaming TV services. | Yes, No, No internet service |
| StreamingMovies | VARCHAR | Indicates whether the customer subscribes to streaming movie services. | Yes, No, No internet service |

**Business Purpose:**
- Analyse service adoption patterns.
- Compare churn rates across service categories.
- Identify services associated with higher or lower churn rates.
- Understand the relationship between service subscriptions and customer retention.

**Important Data Interpretation:**

The values `No phone service` and `No internet service` are valid categorical values.

They indicate that the customer does not have the corresponding base service. They should not automatically be treated as missing values.

### 3.5 Contract and Payment Information

| Column Name | Data Type | Description | Possible Values |
|---|---|---|---|
| Contract | VARCHAR | Type of contract selected by the customer. | Month-to-month, One year, Two year |
| PaperlessBilling | VARCHAR | Indicates whether the customer uses paperless billing. | Yes, No |
| PaymentMethod | VARCHAR | Payment method used by the customer. | Electronic check, Mailed check, Bank transfer (automatic), Credit card (automatic) |

**Business Purpose:**
- Compare churn across contract types.
- Analyse payment method preferences.
- Identify customer segments with higher churn rates.
- Evaluate the relationship between billing preferences and retention.

### 3.6 Billing Information

| Column Name | Data Type | Description | Unit |
|---|---|---|---|
| MonthlyCharges | DECIMAL(10,2) | Monthly amount charged to the customer for subscribed services. | USD ($) |
| TotalCharges | DECIMAL(10,2) | Total accumulated charges recorded for the customer. | USD ($) |

**Business Purpose:**
- Analyse customer billing behaviour.
- Compare monthly charges between churned and retained customers.
- Identify customer segments with higher billing amounts.
- Examine the relationship between charges and churn.

**Data Quality Note:**

The original dataset contains 11 missing values in `TotalCharges`.

All 11 records have a tenure value of 0 months.

These values were retained as NULL during SQL data cleaning rather than being replaced with zero.

The average of `TotalCharges` excludes NULL values.

**Currency:**

All monetary values in this project are represented in United States Dollars (USD, $).

### 3.7 Target Variable

| Column Name | Data Type | Description | Possible Values |
|---|---|---|---|
| Churn | VARCHAR | Indicates whether the customer discontinued the company's services. | Yes, No |

**Churn Encoding:**

| Value | Meaning |
|---|---|
| Yes | Customer has churned |
| No | Customer has remained with the company |

**Business Purpose:**
- Calculate the overall churn rate.
- Calculate the customer retention rate.
- Identify customer segments with higher churn rates.
- Support retention-focused business recommendations.

---

## 4. SQL Data Types in the Cleaned Table

The cleaned table uses the following SQL Server data types:

| Column | SQL Data Type |
|---|---|
| customerID | VARCHAR |
| gender | VARCHAR |
| SeniorCitizen | INT |
| Partner | VARCHAR |
| Dependents | VARCHAR |
| tenure | INT |
| PhoneService | VARCHAR |
| MultipleLines | VARCHAR |
| InternetService | VARCHAR |
| OnlineSecurity | VARCHAR |
| OnlineBackup | VARCHAR |
| DeviceProtection | VARCHAR |
| TechSupport | VARCHAR |
| StreamingTV | VARCHAR |
| StreamingMovies | VARCHAR |
| Contract | VARCHAR |
| PaperlessBilling | VARCHAR |
| PaymentMethod | VARCHAR |
| MonthlyCharges | DECIMAL(10,2) |
| TotalCharges | DECIMAL(10,2) |
| Churn | VARCHAR |

Note: The exact VARCHAR lengths depend on the table creation or import configuration in SQL Server.

---

## 5. Data Quality Summary

The following checks were performed during data preparation and validation.

| Validation Check | Result |
|---|---|
| Total records | 7,043 |
| Total columns | 21 |
| Unique customer IDs | 7,043 |
| Duplicate customer IDs | 0 |
| Missing customer IDs | 0 |
| Missing categorical values | 0 |
| Missing MonthlyCharges | 0 |
| Missing TotalCharges | 11 |
| Invalid MonthlyCharges (NULL or <= 0) | 0 |
| Invalid tenure values | 0 |
| Invalid churn categories | 0 |
| Invalid contract categories | 0 |
| Invalid payment method categories | 0 |
| Invalid internet service categories | 0 |

### Additional Validation

The following consistency checks were also performed:

1. Customers without internet service should have `No internet service` for applicable internet add-on columns.
2. Customers without phone service should have `No phone service` for MultipleLines.
3. Customers with zero tenure should have NULL TotalCharges in the identified records.
4. Customers with tenure greater than zero should have a non-NULL TotalCharges value.
5. Numeric columns should contain valid numeric values.

The validation checks returned no inconsistencies in the tested records.

---

## 6. Key Dataset Statistics

| Metric | Value |
|---|---:|
| Total Customers | 7,043 |
| Churned Customers | 1,869 |
| Retained Customers | 5,174 |
| Overall Churn Rate | 26.54% |
| Overall Retention Rate | 73.46% |
| Average Tenure | 32.37 Months |
| Average Monthly Charges | $64.76 |
| Average Total Charges | Approximately $2,283.30 |
| Total Monthly Charges | $456,116.60 |
| Churned Monthly Charges | Approximately $139,130 |

Note:
- Average Total Charges excludes the 11 NULL values.
- Churned Monthly Charges represents the sum of monthly charges associated with customers who churned.
- It should not be interpreted as actual lost revenue over a defined reporting period.

---

## 7. Analytical Measures and Definitions

The following measures are used in the Power BI analysis.

| Measure | Definition |
|---|---|
| Total Customers | Total number of customer records. |
| Churned Customers | Number of customers whose Churn value is Yes. |
| Retained Customers | Number of customers whose Churn value is No. |
| Churn Rate | Churned Customers / Total Customers × 100. |
| Retention Rate | Retained Customers / Total Customers × 100. |
| Average Tenure | Average number of months customers have remained with the company. |
| Average Monthly Charges | Average monthly charges across customers. |
| Average Total Charges | Average accumulated charges across non-NULL records. |
| Total Monthly Charges | Sum of MonthlyCharges across customers. |
| Churned Monthly Charges | Sum of MonthlyCharges for churned customers. |

---

## 8. Derived Customer Segments

The project uses tenure groups to analyse customer retention patterns.

| Tenure Group | Definition |
|---|---|
| 0–12 Months | Customers with tenure between 0 and 12 months. |
| 13–24 Months | Customers with tenure between 13 and 24 months. |
| 25–48 Months | Customers with tenure between 25 and 48 months. |
| 49–72 Months | Customers with tenure between 49 and 72 months. |

These groups are derived from the original `tenure` column and are used for comparative analysis.

They are not original columns in the source dataset.

---

## 9. Important Analytical Limitations

The dataset provides customer-level information but does not contain every variable required for a complete business or financial analysis.

| Limitation | Explanation |
|---|---|
| No Date or Snapshot History | The dataset does not contain monthly historical customer snapshots. Actual monthly churn trends cannot be calculated. |
| No Acquisition Cost | Customer acquisition cost (CAC) cannot be calculated. |
| No Campaign Information | Marketing campaign effectiveness and campaign ROI cannot be measured. |
| No Customer Satisfaction Data | Customer satisfaction and service experience cannot be directly evaluated. |
| No Churn Reasons | The actual reasons behind individual customer cancellations are unavailable. |
| No Competitor Information | Competitor-related churn cannot be measured. |
| No Profit or Cost Data | Customer profitability cannot be calculated. |
| No Defined Reporting Period | Churned Monthly Charges should not be presented as realised revenue loss over a specific period. |

### Interpretation Guidelines

- Churn patterns represent associations, not proof of causation.
- Higher churn rates in a customer segment do not necessarily mean that a particular service or attribute caused churn.
- Retention recommendations should be treated as hypotheses that require further investigation.
- Financial metrics should be interpreted within the limitations of the available dataset.

---

## 10. Source and References

**Dataset Name:** Telco Customer Churn

**Original Dataset Provider:** IBM Sample Data Sets

**Source Repository:**
https://www.kaggle.com/datasets/blastchar/telco-customer-churn

**Dataset File:**
`WA_Fn-UseC_-Telco-Customer-Churn.csv`

---

## 11. Conclusion

This data dictionary documents the structure, meaning, data types, categories, and analytical usage of all 21 columns in the Telecom Customer Churn dataset.

It serves as a reference for SQL-based data exploration, data cleaning, data validation, business analysis, and Power BI dashboard development.

The documentation also records important data quality decisions and analytical limitations to ensure transparency, consistency, and reliability throughout the project.

---
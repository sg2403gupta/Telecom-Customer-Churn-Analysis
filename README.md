# Telecom Customer Churn Analysis & Retention Insights

**An end-to-end business intelligence project using SQL Server, Power
Query, and Power BI**

------------------------------------------------------------------------

## Project Overview

Customer churn is a critical challenge for subscription-based
telecommunications businesses. Understanding which customers leave, how
churn varies across customer segments, and which service or billing
patterns are associated with churn can help organisations identify areas
that warrant further investigation.

This project analyses **7,043 telecom customer records** to examine
churn and retention patterns across customer demographics, contract
types, payment methods, tenure, subscribed services, and billing
attributes. The workflow covers data preparation and validation in SQL
Server, data modelling and calculations in Power BI, and the development
of an interactive, three-page analytical report.

The report is organised around three business perspectives:

1.  **Executive Overview** --- overall churn and retention performance.
2.  **Customer Behaviour & Churn Analysis** --- customer characteristics
    and segment-level churn patterns.
3.  **Revenue & Service Analysis** --- billing measures and churn
    patterns across service categories.

The analysis is descriptive and exploratory. The results identify
relationships and differences within the dataset; they should not be
interpreted as evidence that a particular customer characteristic or
service causes churn.

------------------------------------------------------------------------

## Business Objective

The primary objective is to understand the distribution of customer
churn and identify customer segments with comparatively high observed
churn rates.

The analysis addresses the following questions:

-   What proportion of customers have churned?
-   How does churn vary by contract type, tenure, payment method, and
    internet service?
-   Are churn rates different across demographic and household segments?
-   How do monthly charges compare between churned and retained
    customers?
-   How are technical support and online security associated with
    customer churn?
-   Which findings could inform further customer-retention
    investigation?

------------------------------------------------------------------------

## Project Scope

The project includes:

-   Inspection and preparation of the customer dataset.
-   SQL-based creation of a cleaned analytical table.
-   Validation of record counts, customer identifiers, data types,
    missing values, numeric ranges, and selected business rules.
-   Power BI data import and modelling.
-   DAX measures for customer, churn, retention, tenure, and billing
    analysis.
-   Exploratory analysis across customer and service segments.
-   Development of a three-page interactive Power BI report.
-   Documentation of findings, recommendations, and analytical
    limitations.

------------------------------------------------------------------------

## Technology Stack

  -----------------------------------------------------------------------
  Technology                          Application
  ----------------------------------- -----------------------------------
  Microsoft SQL Server                Data staging, transformation,
                                      validation, and analytical table
                                      creation

  SQL                                 Data cleaning, type conversion,
                                      aggregation, and quality checks

  Power Query                         Data import and data type
                                      verification

  Microsoft Power BI Desktop          Data modelling, report development,
                                      visualisation, and interactive
                                      filtering

  DAX                                 Customer, churn, retention, tenure,
                                      and billing calculations
  -----------------------------------------------------------------------

------------------------------------------------------------------------

## Dataset

The analysis uses a telecom customer churn dataset containing **7,043
rows and 21 columns**. Each row represents an individual customer.

### Data dictionary

  -----------------------------------------------------------------------
  Column                              Description
  ----------------------------------- -----------------------------------
  `customerID`                        Unique customer identifier

  `gender`                            Customer gender

  `SeniorCitizen`                     Senior citizen indicator (0 or 1)

  `Partner`                           Indicates whether the customer has
                                      a partner

  `Dependents`                        Indicates whether the customer has
                                      dependents

  `tenure`                            Number of months the customer has
                                      remained with the company

  `PhoneService`                      Indicates whether phone service is
                                      subscribed

  `MultipleLines`                     Multiple phone lines subscription
                                      status

  `InternetService`                   Internet service category

  `OnlineSecurity`                    Online security service status

  `OnlineBackup`                      Online backup service status

  `DeviceProtection`                  Device protection service status

  `TechSupport`                       Technical support service status

  `StreamingTV`                       Streaming TV service status

  `StreamingMovies`                   Streaming movies service status

  `Contract`                          Customer contract type

  `PaperlessBilling`                  Indicates whether paperless billing
                                      is enabled

  `PaymentMethod`                     Customer payment method

  `MonthlyCharges`                    Customer's monthly charge amount

  `TotalCharges`                      Total charge amount recorded for
                                      the customer

  `Churn`                             Indicates whether the customer left
                                      the company (`Yes` or `No`)
  -----------------------------------------------------------------------

### Dataset profile

  Measure                    Result
  ------------------------ --------
  Total customer records      7,043
  Unique customer IDs         7,043
  Churned customers           1,869
  Retained customers          5,174
  Churn rate                 26.54%
  Retention rate             73.46%

**Currency convention:** The dataset's charge fields are represented in
**US Dollars (USD)**. Financial values in the report should therefore be
formatted using `$`, not `₹`.

------------------------------------------------------------------------

## Data Preparation and Quality Assurance

Data preparation was performed before the dataset was used for analysis.
The objective was to create a consistent analytical table while
preserving source values where the correct treatment of missing data
could not be established.

### SQL database objects

  Object          Name
  --------------- ---------------------------
  Database        `Telecom_Churn_Analysis`
  Staging table   `dbo.Telco_Churn_Staging`
  Cleaned table   `dbo.Telco_Churn_Cleaned`

### Data type conversion

The `TotalCharges` source field required conversion to a numeric data
type. Empty strings were treated as `NULL`, and `TRY_CONVERT` was used
to safely convert valid values to `DECIMAL(10,2)`.

``` sql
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
```

### Data quality checks

The following checks were performed:

  -----------------------------------------------------------------------
  Validation area                     Result
  ----------------------------------- -----------------------------------
  Record count                        7,043 records

  Customer identifier uniqueness      7,043 unique IDs

  Churn category distribution         5,174 retained; 1,869 churned

  Missing `TotalCharges`              11 records

  `SeniorCitizen` range               0 to 1

  `tenure` range                      0 to 72 months

  `MonthlyCharges` range              \$18.25 to \$118.75

  `TotalCharges` range (non-null      \$18.80 to \$8,684.80
  values)                             

  Invalid or non-positive             No records found in the validation
  `MonthlyCharges`                    check

  Selected service-category           Passed
  consistency checks                  
  -----------------------------------------------------------------------

### Treatment of missing values

There are **11 missing values in `TotalCharges`**. All 11 records have
`tenure = 0`.

These values were retained as `NULL` rather than automatically replaced
with zero. The available data does not establish that a missing value
should be interpreted as a numeric zero. As a result, Power BI's
`AVERAGE` calculation for `TotalCharges` excludes these blank values.

### Service consistency checks

Selected business rules were validated:

-   Customers with `InternetService = 'No'` have internet add-on fields
    recorded as `No internet service`.
-   Customers with `PhoneService = 'No'` have `MultipleLines` recorded
    as `No phone service`.

Allowed categories for fields including `Churn`, `Contract`,
`PaymentMethod`, and `InternetService` were also checked.

------------------------------------------------------------------------

## Power BI Data Model

The cleaned SQL table, `dbo.Telco_Churn_Cleaned`, was imported into
Power BI.

The report uses a **single-table data model** because the analysis is
based on one customer-level dataset and does not require relationships
between separate fact and dimension tables.

### Data types

The imported columns were checked to ensure appropriate data types:

-   Customer identifiers and categorical attributes: Text
-   `SeniorCitizen` and `tenure`: Whole number
-   `MonthlyCharges` and `TotalCharges`: Decimal number
-   `Churn`: Text

The 11 missing `TotalCharges` values were preserved as blanks.

------------------------------------------------------------------------

## DAX Measures

The following measures support the report's calculations.

### Customer measures

``` dax
Total Customers =
COUNTROWS('Telco_Churn_Cleaned')
```

``` dax
Churned Customers =
CALCULATE(
    [Total Customers],
    'Telco_Churn_Cleaned'[Churn] = "Yes"
)
```

``` dax
Retained Customers =
CALCULATE(
    [Total Customers],
    'Telco_Churn_Cleaned'[Churn] = "No"
)
```

### Churn and retention measures

``` dax
Churn Rate =
DIVIDE(
    [Churned Customers],
    [Total Customers],
    0
)
```

``` dax
Retention Rate =
DIVIDE(
    [Retained Customers],
    [Total Customers],
    0
)
```

Both measures are formatted as percentages.

### Tenure and billing measures

``` dax
Average Tenure =
AVERAGE('Telco_Churn_Cleaned'[tenure])
```

``` dax
Average Monthly Charges =
AVERAGE('Telco_Churn_Cleaned'[MonthlyCharges])
```

``` dax
Average Total Charges =
AVERAGE('Telco_Churn_Cleaned'[TotalCharges])
```

``` dax
Total Monthly Charges =
SUM('Telco_Churn_Cleaned'[MonthlyCharges])
```

### Billing measures for churned and retained customers

``` dax
Churned Monthly Charges =
CALCULATE(
    SUM('Telco_Churn_Cleaned'[MonthlyCharges]),
    'Telco_Churn_Cleaned'[Churn] = "Yes"
)
```

``` dax
Avg Monthly Charges - Churned =
CALCULATE(
    AVERAGE('Telco_Churn_Cleaned'[MonthlyCharges]),
    'Telco_Churn_Cleaned'[Churn] = "Yes"
)
```

``` dax
Avg Monthly Charges - Retained =
CALCULATE(
    AVERAGE('Telco_Churn_Cleaned'[MonthlyCharges]),
    'Telco_Churn_Cleaned'[Churn] = "No"
)
```

### Tenure group calculated column

``` dax
Tenure Group =
SWITCH(
    TRUE(),
    'Telco_Churn_Cleaned'[tenure] <= 12, "0-12 Months",
    'Telco_Churn_Cleaned'[tenure] <= 24, "13-24 Months",
    'Telco_Churn_Cleaned'[tenure] <= 48, "25-48 Months",
    "49-72 Months"
)
```

The calculated column groups customers into four tenure bands: 0--12,
13--24, 25--48, and 49--72 months. These categories should be sorted in
their natural numeric order in the report.

------------------------------------------------------------------------

## Power BI Report

The report contains three pages, each designed to address a distinct set
of business questions.

### Page 1 --- Telecom Customer Churn: Executive Overview

<img width="1516" height="852" alt="executive_overview" src="https://github.com/user-attachments/assets/b5f8ac28-d23d-4e46-b856-898e9fe59672" />


**Subtitle:** Key Metrics, Retention Performance & Churn Drivers

**Purpose:** Present the overall customer base, churn performance, and
key segment-level differences in a concise executive view.

**KPI indicators**

  KPI                    Result
  -------------------- --------
  Total Customers         7,043
  Churned Customers       1,869
  Retained Customers      5,174
  Churn Rate             26.54%
  Retention Rate         73.46%

**Analysis areas**

-   Customer churn distribution.
-   Churn rate by contract type.
-   Churn rate by internet service.
-   Churn rate across tenure groups.
-   Gender-level churn comparison.

**Report filters:** Contract, Internet Service, Payment Method, and
Senior Citizen.

### Page 2 --- Customer Behaviour & Churn Analysis

<img width="1512" height="851" alt="customer_behaviour_analysis" src="https://github.com/user-attachments/assets/d5950c1f-932f-483b-bc2a-80c1b3d436ab" />


**Subtitle:** Customer Demographics, Contract Preferences & Retention
Patterns

**Purpose:** Examine how customer characteristics and preferences relate
to churn.

**KPI indicators**

  KPI                                                          Result
  -------------------------------------- ----------------------------
  Total Customers                                               7,043
  Average Tenure                           Approximately 32.37 months
  Average Monthly Charges --- Churned                         \$74.44
  Average Monthly Charges --- Retained                        \$61.27
  Churn Rate                                                   26.54%

**Analysis areas**

-   Churn rate by tenure group.
-   Customer distribution by payment method.
-   Customer distribution by contract type.
-   Churn rate by gender and dependents.
-   Customer distribution by senior citizen status.
-   Customer segment matrix by contract and senior citizen status.

**Report filters:** Contract, Gender, Payment Method, and Senior
Citizen.

### Page 3 --- Revenue & Service Analysis

<img width="1513" height="846" alt="revenue_service_analysis" src="https://github.com/user-attachments/assets/0ff549d9-c615-40fc-87e1-8d9e2b45fcbb" />


**Subtitle:** Customer Billing, Service Adoption & Revenue Exposure

**Purpose:** Examine customer billing measures and compare churn
patterns across service categories.

**KPI indicators**

  KPI                                                             Result
  ------------------------------------------- --------------------------
  Total Monthly Charges                                     \$456,116.60
  Average Monthly Charges --- Churned                            \$74.44
  Average Monthly Charges --- All Customers                      \$64.76
  Churned Monthly Charges                        Approximately \$139.13K
  Average Total Charges                         Approximately \$2,283.30

**Analysis areas**

-   Distribution of monthly charges using charge bins.
-   Churn and retention composition by internet service.
-   Average monthly charges by churn status.
-   Monthly charges associated with churned customers by contract.
-   Churn and retention composition by technical support category.
-   Support and security churn matrix.

The Support & Security Churn Matrix is retained in its existing report
layout.

**Report filters:** Contract, Internet Service, Payment Method, and
Churn.

------------------------------------------------------------------------

## Key Findings

The following findings summarise the observed patterns in the dataset.

### 1. Overall churn

Of the 7,043 customers, 1,869 are marked as churned and 5,174 are
retained. The resulting churn rate is **26.54%**, while the retention
rate is **73.46%**.

### 2. Contract type

  Contract           Customers   Churned customers   Churn rate
  ---------------- ----------- ------------------- ------------
  Month-to-month         3,875               1,655       42.71%
  One year               1,473                 166       11.27%
  Two year               1,695                  48        2.83%

Month-to-month customers have the highest observed churn rate and the
largest number of churned customers. Two-year contract customers have
the lowest observed churn rate.

### 3. Internet service

  Internet Service        Customers   Churned customers   Churn rate
  --------------------- ----------- ------------------- ------------
  Fiber optic                 3,096               1,297       41.89%
  DSL                         2,421                 459       18.96%
  No internet service         1,526                 113        7.40%

Fiber optic customers have the highest observed churn rate among the
three internet service categories.

### 4. Payment method

  Payment Method                Customers   Churned customers   Churn rate
  --------------------------- ----------- ------------------- ------------
  Bank transfer (automatic)         1,544                 258       16.71%
  Credit card (automatic)           1,522                 232       15.24%
  Electronic check                  2,365               1,071       45.29%
  Mailed check                      1,612                 308       19.11%

Electronic check users have the highest observed churn rate and churned
customer count among the payment method categories.

### 5. Customer tenure

  Tenure group      Churn rate
  --------------- ------------
  0--12 months          47.44%
  13--24 months         28.71%
  25--48 months         20.39%
  49--72 months          9.51%

The 0--12 month group has the highest observed churn rate. Churn rates
decline across the longer-tenure groups.

### 6. Senior citizen status

  Segment                 Customers   Churned customers   Churn rate
  --------------------- ----------- ------------------- ------------
  Non-senior citizens         5,901               1,393       23.61%
  Senior citizens             1,142                 476       41.68%

Senior citizens have a higher observed churn rate than non-senior
citizens in this dataset.

### 7. Demographic and household characteristics

  Segment                Churn rate
  -------------------- ------------
  Female                     26.92%
  Male                       26.16%
  Dependents --- No          31.28%
  Dependents --- Yes         15.45%

The observed churn rates are similar across gender categories. Customers
without dependents have a higher observed churn rate than customers with
dependents.

### 8. Additional services

  Service category            Churn rate
  ------------------------- ------------
  Tech Support --- No             41.64%
  Tech Support --- Yes            15.17%
  Online Security --- No          41.77%
  Online Security --- Yes         14.61%
  Online Backup --- No            39.93%
  Online Backup --- Yes           21.53%
  Streaming TV --- No             33.52%
  Streaming TV --- Yes            30.07%

Customers without technical support or online security have higher
observed churn rates than customers with those services. These patterns
indicate areas for further investigation, not proof of a causal
relationship.

### 9. Monthly billing measures

  -----------------------------------------------------------------------
  Metric                                                           Result
  ------------------------------ ----------------------------------------
  Average monthly charges ---                                     \$64.76
  all customers                  

  Average monthly charges ---                                     \$74.44
  churned customers              

  Average monthly charges ---                                     \$61.27
  retained customers             

  Total monthly charges                                      \$456,116.60

  Monthly charges associated                      Approximately \$139.13K
  with churned customers         

  Average total charges                          Approximately \$2,283.30
  -----------------------------------------------------------------------

Churned customers have a higher average monthly charge than retained
customers. The churned monthly charges measure represents the sum of
monthly charge amounts associated with customers marked as churned; it
is not a verified measure of realised or lost revenue.

------------------------------------------------------------------------

## Business Recommendations

The findings can be used to prioritise further investigation. The
recommendations below are hypotheses to test, not guaranteed
interventions.

### 1. Strengthen early-tenure engagement

The 0--12 month tenure group has the highest observed churn rate
(47.44%).

Potential areas of action:

-   Review onboarding and service activation experiences.
-   Monitor early customer complaints and support requests.
-   Assess installation and service setup issues.
-   Evaluate structured engagement during the first year.

### 2. Investigate month-to-month customer retention

Month-to-month customers have an observed churn rate of 42.71%.

Potential areas of action:

-   Understand why customers prefer flexible contracts.
-   Evaluate transparent and appropriately targeted longer-term contract
    offers.
-   Review renewal communications and customer concerns before proposing
    contract changes.

### 3. Examine the electronic check segment

Electronic check users have an observed churn rate of 45.29%.

Potential areas of action:

-   Review billing-related complaints and payment failures.
-   Compare the customer experience across payment methods.
-   Investigate whether payment friction is associated with
    cancellation.

### 4. Review the fiber optic customer experience

Fiber optic customers have an observed churn rate of 41.89%.

Potential areas of action:

-   Investigate service reliability, speed complaints, and installation
    issues.
-   Review support performance and customer feedback.
-   Examine pricing and perceived service value.

### 5. Evaluate technical support and online security engagement

Customers without technical support and online security have higher
observed churn rates.

Potential areas of action:

-   Assess customer awareness of available services.
-   Review support accessibility and issue-resolution outcomes.
-   Evaluate relevant service bundles and their retention outcomes.

### 6. Investigate higher-billing churned customers

Churned customers have higher average monthly charges than retained
customers.

Potential areas of action:

-   Examine billing concerns and price sensitivity.
-   Compare subscribed services with reported usage and perceived value.
-   Evaluate retention offers using appropriate cost and profitability
    data.

------------------------------------------------------------------------

## Analytical Limitations

The dataset provides a customer-level view but does not include all
information required for causal analysis, financial impact measurement,
or time-series reporting.

### Information not available in the dataset

-   Monthly customer snapshots or a complete customer history.
-   Actual cancellation dates and cancellation reasons.
-   Customer acquisition cost.
-   Marketing campaign exposure, spend, and attribution.
-   Customer satisfaction scores or Net Promoter Score.
-   Competitor pricing and competitor activity.
-   Service delivery costs, cost-to-serve, profit, or contribution
    margin.
-   Retention intervention history and outcomes.

### Implications for interpretation

1.  **Churn trends over calendar time cannot be calculated.** Tenure
    groups represent customer tenure intervals, not calendar months.
2.  **Associations do not establish causation.** A higher churn rate
    within a segment does not prove that the segment characteristic
    causes customers to leave.
3.  **Churned monthly charges are not verified lost revenue.** They are
    the sum of monthly charge amounts for customers marked as churned.
4.  **Profitability cannot be assessed.** Charges alone do not provide
    cost, margin, or profit information.
5.  **Customer lifetime value cannot be reliably calculated** from the
    available fields alone.
6.  **Campaign return on investment cannot be measured** without
    campaign cost and outcome data.
7.  **Average Total Charges excludes 11 records** where `TotalCharges`
    is blank.

These limitations should be considered before using the findings to make
operational or financial decisions.

------------------------------------------------------------------------

## Reproducing the Analysis

To reproduce the workflow:

1.  Obtain the source dataset and review its usage and redistribution
    terms.
2.  Create the SQL Server database `Telecom_Churn_Analysis`.
3.  Import the source data into `dbo.Telco_Churn_Staging`.
4.  Execute the SQL transformation to create `dbo.Telco_Churn_Cleaned`.
5.  Run the validation queries and compare the results with the data
    quality summary.
6.  Open the Power BI report file, if included in the repository.
7.  Update the data source connection to the local SQL Server
    environment.
8.  Refresh the dataset and verify the report measures.
9.  Use the report slicers and page navigation to explore the customer
    segments.

The source dataset and Power BI file are not embedded in this README.
They should be added to the repository only where their distribution and
access permissions allow.

------------------------------------------------------------------------

## Recommended Repository Structure

The following structure is a suggested organisation for the project
repository. Include only files that are actually available.

``` text
Telecom-Customer-Churn-Analysis/
│
├── README.md
│
├── Dataset/
│   └── telco_customer_churn.csv
│
├── SQL/
│   ├── 01_create_database.sql
│   ├── 02_create_staging_table.sql
│   ├── 03_data_cleaning.sql
│   └── 04_data_validation.sql
│
├── PowerBI/
│   ├── Telecom_Churn_Analysis.pbix
│   └── Telecom_Churn_Analysis.pdf
│
├── Screenshots/
│   ├── executive_overview.png
│   ├── customer_behaviour_analysis.png
│   └── revenue_service_analysis.png
│
└── Documentation/
    └── data_dictionary.md
```

Do not commit credentials, server connection details, or other sensitive
information. Confirm the dataset's licence before redistributing the
source file.

------------------------------------------------------------------------

## Potential Future Enhancements

The project could be extended with additional data and analytical
methods:

-   Develop a churn prediction model and evaluate it using an
    appropriate train/test strategy.
-   Incorporate monthly customer snapshots to analyse churn over time.
-   Add cancellation reasons, service complaints, and support ticket
    history.
-   Include service quality indicators such as network reliability and
    outage history.
-   Evaluate retention initiatives using controlled experiments or
    suitable quasi-experimental methods.
-   Add acquisition cost, cost-to-serve, and margin data for financial
    analysis.
-   Develop customer-level risk segmentation and prioritisation.
-   Publish the report through Power BI Service with appropriate access
    controls.

------------------------------------------------------------------------

## Conclusion

This project demonstrates an end-to-end descriptive analytics workflow
for telecom customer churn. It combines SQL-based data preparation and
validation with Power BI data modelling, DAX calculations, and
interactive reporting.

The analysis identifies notable differences in observed churn across
contract types, customer tenure, payment methods, internet service
categories, and selected service subscriptions. In particular,
month-to-month customers, customers in their first year, electronic
check users, and fiber optic customers show comparatively high churn
rates in this dataset.

These findings provide a structured basis for further customer-retention
investigation. Additional customer history, service quality,
satisfaction, and financial data would be required to establish causes,
evaluate interventions, and quantify actual business impact.

------------------------------------------------------------------------

**Project:** Telecom Customer Churn Analysis & Retention Insights\
**Reporting tool:** Microsoft Power BI\
**Data preparation and validation:** Microsoft SQL Server\
**Currency:** USD (`$`)

## Author

**Shubham Gupta**

Aspiring Data Analyst

### Skills

**SQL | Excel | Power BI | Power Query | DAX | Python**

---

## If you found this project useful

Consider giving this repository a **star**! ⭐

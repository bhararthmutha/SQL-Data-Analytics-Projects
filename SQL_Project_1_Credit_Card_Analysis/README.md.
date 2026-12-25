# Indian Credit Card Transactions Analysis

## Project Overview

This project focuses on analysing Indian credit card transaction data using MySQL to understand consumer spending patterns, transaction behaviour, and credit card usage across different cities, card types, expense categories, genders, and time periods.

The analysis is based on **26,052 transaction records** covering the period from **2013 to 2015**. The project involves data inspection, validation, transformation, and exploratory analysis using SQL queries.

## Business Objective

The primary objective of this project is to analyse credit card transaction data and identify meaningful patterns in spending behaviour and transaction activity.

The analysis aims to understand:

- Transaction distribution across different credit card types.
- Spending patterns across expense categories.
- City-wise transaction volume and transaction value.
- Gender-wise transaction activity.
- Yearly, monthly, and quarterly transaction trends.
- High-value transactions and their distribution.
- Cities with higher average transaction amounts.

## Dataset Description

- **Dataset:** Indian Credit Card Transactions
- **Total Records:** 26,052
- **Geography:** Indian cities
- **Time Period:** 2013–2015
- **Database:** MySQL
- **Table Name:** `credit_card_transactions`

### Key Columns

| Column | Description |
|---|---|
| City | City where the transaction was recorded |
| Date | Original transaction date |
| Card Type | Credit card category |
| Exp Type | Expense category |
| Gender | Gender category recorded in the dataset |
| Amount | Transaction amount |
| transaction_date | Converted date column in DATE format |

## Tools and Technologies

- **MySQL 8.0.45** – Data cleaning, transformation, querying, and analysis.
- **MySQL Workbench** – SQL development and query execution.
- **GitHub** – Project documentation and version control.

## Data Preparation and Validation

Before performing the analysis, the dataset was inspected and prepared using SQL.

The following activities were performed:

1. Inspected the dataset structure and transaction records.
2. Checked the original date format.
3. Created a new `transaction_date` column using the DATE data type.
4. Converted the original text-based dates into proper SQL date values using `STR_TO_DATE()`.
5. Checked for NULL values across the key dataset columns.
6. Checked the uniqueness of the index column to identify duplicate index values.
7. Calculated basic transaction statistics, including minimum, maximum, average, and total transaction amounts.

### Data Validation Results

- Total transaction records: **26,052**
- NULL values found in the six key columns checked: **0**
- Unique index values: **26,052**
- Duplicate index values: **0**

## SQL Analysis Performed

A total of **23 SQL queries** were developed to explore the dataset and answer different business questions.

### 1. Overall Transaction Analysis
- Calculated the total number of transactions.
- Analysed minimum, maximum, average, and total transaction amounts.

### 2. Credit Card Type Analysis
- Compared transaction counts and total transaction amounts across card types.
- Analysed average transaction amounts for different card categories.

### 3. Expense Category Analysis
- Examined transaction volume and spending across expense categories.
- Identified categories contributing the highest transaction amounts.

### 4. City-Wise Transaction Analysis
- Analysed transaction distribution across Indian cities.
- Identified cities with higher transaction volumes and transaction values.

### 5. Gender-Wise Analysis
- Compared transaction counts and total transaction amounts across gender categories.
- Examined spending distribution across expense categories by gender.

### 6. Time-Based Analysis
- Analysed transaction activity by year.
- Examined month-wise transaction patterns.
- Performed quarterly transaction analysis.

### 7. High-Value Transaction Analysis
- Identified transactions exceeding ₹50,000.
- Calculated their proportion relative to total transaction records.
- Retrieved the ten highest-value transactions.

### 8. Advanced SQL Analysis
- Used Common Table Expressions (CTEs) to summarise city-level transaction activity.
- Compared city-wise average transaction amounts with the overall average.
- Applied the `RANK()` window function to rank cities by total transaction amount.

## Key Business Insights

The following observations were identified from the SQL analysis:

1. **Overall Transactions:** The dataset contains 26,052 transaction records, with a combined transaction value of ₹4,074,833,373.

2. **Transaction Amounts:** The minimum transaction amount was ₹1,005, while the maximum transaction amount was ₹998,077. The average transaction amount was approximately ₹156,411.54.

3. **Card Type Analysis:** Silver recorded the highest transaction count, with 6,840 transactions. Platinum recorded the highest average transaction amount, at approximately ₹157,492.81.

4. **Expense Category Analysis:** Food recorded the highest transaction count, with 5,463 transactions, while Bills contributed the highest total transaction amount of ₹907,072,473.

5. **City-Wise Analysis:** Bengaluru recorded the highest transaction count among the cities analysed, with 3,552 transactions.

6. **City Ranking by Transaction Value:** Greater Mumbai ranked first with a total transaction amount of ₹576,751,476, followed by Bengaluru with ₹572,326,739.

7. **Gender-Wise Analysis:** Female transaction records accounted for a higher combined transaction amount than male transaction records.

8. **Yearly Analysis:** 2014 recorded the highest transaction volume, with 15,791 transactions and a total transaction amount of ₹2,454,714,033.

9. **Quarterly Analysis:** The fourth quarter of 2014 recorded the highest transaction count and total transaction amount among the quarters displayed in the analysis.

10. **High-Value Transactions:** Transactions exceeding ₹50,000 accounted for approximately 83.68% of the total records.

## SQL Concepts Demonstrated

The project demonstrates practical application of the following SQL concepts:

- SELECT and DISTINCT
- WHERE and ORDER BY
- GROUP BY
- Aggregate Functions: COUNT(), SUM(), AVG(), MIN(), MAX()
- Date Functions and STR_TO_DATE()
- ALTER TABLE and UPDATE
- NULL Value Checks
- Duplicate Index Checks
- CASE Statements
- LIMIT
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions
- RANK()

## Project Files

The repository contains the SQL script with all 23 queries used for data preparation, validation, and analysis.

**SQL Script:** `Indian_Credit_Card_Transaction_Analysis.SQL`

## Dataset Limitations

- The dataset covers historical transaction records from 2013 to 2015 and may not represent current credit card spending behaviour.
- Customer identifiers are not available; therefore, repeat-customer behaviour and individual customer-level spending patterns cannot be analysed.
- The dataset does not contain card-issuing bank information, so comparisons between issuing banks are not possible.
- The duplicate check was performed on the index column and does not establish whether fully identical transaction rows exist.
- The ₹50,000 threshold used for high-value transaction analysis is a threshold selected for this project and is not an official industry classification.
- The underlying authenticity and original provenance of the transaction records have not been independently verified.

## Conclusion

This project demonstrates the use of MySQL for preparing, validating, and analysing structured credit card transaction data.

Through 23 SQL queries, the project explores transaction distribution, spending categories, card types, city-level activity, gender-wise patterns, and time-based trends.

It also demonstrates the application of intermediate and advanced SQL concepts, including CTEs, subqueries, date functions, aggregate functions, and window functions, to answer practical business questions and generate descriptive insights from transaction data.

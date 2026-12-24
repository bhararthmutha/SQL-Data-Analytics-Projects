# Indian Credit Card Transactions Analysis

## Project Overview
This project analyses 26,052 credit card transaction records to explore spending patterns across Indian cities, card types, expense categories, gender and time periods using MySQL.

## Business Objective
To examine transaction activity and spending distribution and identify patterns that could help a financial services business understand card usage.

## Dataset
- **Records:** 26,052
- **Geography:** Indian cities
- **Time period:** 2013–2015
- **Fields:** City, Date, Card Type, Expense Type, Gender and Amount
- **Database:** MySQL

## SQL Skills Demonstrated
- Data inspection and validation
- Date conversion and date functions
- Missing-value and duplicate-index checks
- Aggregate functions: COUNT, SUM, AVG, MIN and MAX
- GROUP BY, ORDER BY and LIMIT
- CASE statements
- Common Table Expressions (CTEs)
- Subqueries
- Window functions: RANK()

## Business Questions Explored
1. How is transaction activity distributed across card types?
2. Which expense categories account for the highest transaction amounts?
3. Which cities have the highest transaction volume and value?
4. How does transaction activity vary by gender?
5. How do transaction patterns change by year, month and quarter?
6. What proportion of transactions exceed ₹50,000?
7. Which cities have average transaction amounts above the overall average?
8. How do cities rank by total transaction amount?

## Preliminary Findings
- The dataset contains 26,052 records.
- No NULL values were found in the six key fields checked.
- The index column contains 26,052 unique values.
- 2014 recorded the highest transaction volume, with 15,791 records.
- Bengaluru recorded the highest transaction count among cities, with 3,552 records.
- Greater Mumbai ranked first by total transaction amount in the city-ranking analysis.
- 83.68% of records have transaction amounts above ₹50,000.

## Project File
The SQL file containing all 23 analysis queries is available in this repository:

`Indian_Credit_Card_Transaction_Analysis.SQL`

## Dataset Limitations
- The dataset does not contain customer identifiers, so repeat-customer behaviour cannot be analysed.
- The dataset does not identify card-issuing banks.
- The uniqueness check applies to the index column, not to fully identical transaction rows.
- The dataset's underlying transaction authenticity and original provenance have not been independently verified.

## Conclusion
This project demonstrates how SQL can be used to inspect, validate and analyse transaction data and derive descriptive insights about spending patterns across cities, categories, card types and time periods.

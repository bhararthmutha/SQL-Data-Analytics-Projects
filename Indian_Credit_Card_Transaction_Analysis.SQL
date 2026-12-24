-- =====================================================
-- SQL PROJECT 1
-- INDIAN CREDIT CARD TRANSACTIONS ANALYSIS
-- =====================================================

-- BUSINESS OBJECTIVE:
-- To analyse credit card spending patterns across
-- Indian cities, card types, expense categories and gender.

-- DATABASE SELECTION
USE dataanalayst;

-- 1. DATASET INSPECTION
-- PURPOSE : To inspect sample transaction records
--   and understand the dataset structure.
SELECT *FROM credit_card_transactions
LIMIT 10;

-- 2. TOTAL TRANSACTION RECORDS
-- PURPOSE : To calculate the total number of transaction
--   available in the dataset.
SELECT COUNT(*) AS total_transactions
FROM credit_card_transactions;

-- 3. DATE FORMAT VALIDATION
-- PURPOSE : To check whether the original text-based dates 
--  can be converted into a valid SQL date format.
SELECT `Date`,
    STR_TO_DATE(`Date`, '%d-%b-%y') AS converted_date
FROM credit_card_transactions;

-- 4. CREATE A NEW DATE COLUMN
-- PURPOSE : 	To add a separate DATE column 
--  for performing date-based analysis.
ALTER TABLE credit_card_transactions
ADD COLUMN transaction_date DATE;

-- 5. CONVERT TEXT DATES INTO DATE FORMAT
-- PURPOSE: 	To convert the original text dates into
--  SQL DATE values and populate the new column
SET SQL_SAFE_UPDATES = 0;
UPDATE credit_card_transactions
SET transaction_date = STR_TO_DATE(`Date`, '%d-%b-%y');
SET SQL_SAFE_UPDATES = 1;

-- 6. VERIFY DATE CONVERSION
-- PURPOSE : 	To verify whether the date conversion was successful.
SELECT `Date`, transaction_date
FROM credit_card_transactions
LIMIT 10;

-- 7. CHECK FOR MISSING VALUES
-- PURPOSE : 	To identify NULL values across important dataset columns.
SELECT COUNT(*) AS total_records,
    SUM(CASE WHEN City IS NULL THEN 1 ELSE 0 END) AS missing_city,
    SUM(CASE WHEN `Date` IS NULL THEN 1 ELSE 0 END) AS missing_date,
    SUM(CASE WHEN `Card Type` IS NULL THEN 1 ELSE 0 END) AS missing_card_type,
    SUM(CASE WHEN `Exp Type` IS NULL THEN 1 ELSE 0 END) AS missing_exp_type,
    SUM(CASE WHEN Gender IS NULL THEN 1 ELSE 0 END) AS missing_gender,
    SUM(CASE WHEN Amount IS NULL THEN 1 ELSE 0 END) AS missing_amount
FROM credit_card_transactions;

-- 8. CHECK FOR DUPLICATE RECORDS
-- PURPOSE : 	To check whether the index column contains duplicate values.
SELECT COUNT(*) AS total_records,
    COUNT(DISTINCT `index`) AS unique_records,
    COUNT(*) - COUNT(DISTINCT `index`) AS duplicate_records
FROM credit_card_transactions;

-- 9. TRANSACTION AMOUNT ANALYSIS
-- PURPOSE : 	To calculate the minimum, maximum,
--  average and total transaction amounts.
SELECT
    MIN(Amount) AS minimum_amount,
    MAX(Amount) AS maximum_amount,
    AVG(Amount) AS average_amount,
    SUM(Amount) AS total_transaction_amount
FROM credit_card_transactions;

-- 10. TRANSACTION ANALYSIS BY CARD TYPE
-- PURPOSE : 	To compare transaction volume and transaction 
--  amounts across different card types.
SELECT `Card Type`,
    COUNT(*) AS total_transactions,
    SUM(Amount) AS total_amount,
    AVG(Amount) AS average_amount
FROM credit_card_transactions
GROUP BY `Card Type`
ORDER BY total_amount DESC;

-- 11. TRANSACTION ANALYSIS BY EXPENSE TYPE
-- PUROSE : 	To identify spending patterns across different expense categories.
SELECT `Exp Type`,
    COUNT(*) AS total_transactions,
    SUM(Amount) AS total_amount,
    AVG(Amount) AS average_amount
FROM credit_card_transactions
GROUP BY `Exp Type`
ORDER BY total_amount DESC;

-- 12. CITY-WISE TRANSACTION ANALYSIS
-- PURPOSE : 	To compare transaction volume and 
--  spending amounts across Indian cities.
SELECT `City`,
    COUNT(*) AS total_transactions,
    SUM(Amount) AS total_amount,
    AVG(Amount) AS average_amount
FROM credit_card_transactions
GROUP BY City
ORDER BY total_transactions DESC;

-- 13. GENDER-WISE TRANSACTION ANALYSIS
-- PURPOSE : 	To compare transaction volume and 
-- spending amounts across gender categories.
SELECT Gender,
    COUNT(*) AS total_transactions,
    SUM(Amount) AS total_amount,
    AVG(Amount) AS average_amount
FROM credit_card_transactions
GROUP BY Gender
ORDER BY total_amount DESC;

-- 14. YEAR-WISE TRANSACTION ANALYSIS
-- PURPOSE : 	To analyse annual changes in transaction
--   volume and transaction amounts.
SELECT YEAR(transaction_date) AS transaction_year,
    COUNT(*) AS total_transactions,
    SUM(Amount) AS total_amount,
    AVG(Amount) AS average_amount
FROM credit_card_transactions
GROUP BY YEAR(transaction_date)
ORDER BY transaction_year;

-- 15. MONTH-WISE TRANSACTION ANALYSIS
-- PURPOSE : 	To identify monthly transaction and 
-- spending patterns across all available years.
SELECT
    MONTH(transaction_date) AS transaction_month,
    MONTHNAME(transaction_date) AS month_name,
    COUNT(*) AS total_transactions,
    SUM(Amount) AS total_amount,
    AVG(Amount) AS average_amount
FROM credit_card_transactions
GROUP BY
    MONTH(transaction_date),
    MONTHNAME(transaction_date)
ORDER BY transaction_month;

-- 16. GENDER-WISE EXPENSE CATEGORY ANALYSIS
-- PURPOSE : Analysis	To compare transaction activity across 
--  expense categories for each gender.
SELECT
    Gender,`Exp Type`,
    COUNT(*) AS total_transactions,
    SUM(Amount) AS total_amount,
    AVG(Amount) AS average_amount
FROM credit_card_transactions
GROUP BY
    Gender, `Exp Type`
ORDER BY
    Gender, total_transactions DESC;

-- 17. CARD TYPE AND EXPENSE CATEGORY ANALYSIS
-- PURPOSE: To understand how transaction activity
--   varies across card types and expense categories.
SELECT `Card Type`, `Exp Type`,
    COUNT(*) AS total_transactions,
    SUM(Amount) AS total_amount,
    AVG(Amount) AS average_amount
FROM credit_card_transactions
GROUP BY
    `Card Type`, `Exp Type`
ORDER BY
    `Card Type`, total_transactions DESC;

-- 18. QUARTER-WISE TRANSACTION ANALYSIS
-- PURPOSE : To analyse quarterly transaction activity 
--   and identify possible seasonal patterns
SELECT
    YEAR(transaction_date) AS transaction_year,
    QUARTER(transaction_date) AS transaction_quarter,
    COUNT(*) AS total_transactions,
    SUM(Amount) AS total_amount,
    AVG(Amount) AS average_amount
FROM credit_card_transactions
GROUP BY
    YEAR(transaction_date), QUARTER(transaction_date)
ORDER BY
 transaction_year, transaction_quarter;

-- 19. TOP 10 CITIES BY TRANSACTION VOLUME
-- PURPOSE : 	To identify the ten cities with the highest
--   number of recorded transactions.
SELECT City,
    COUNT(*) AS total_transactions,
    SUM(Amount) AS total_amount,
    AVG(Amount) AS average_amount
FROM credit_card_transactions
GROUP BY City
ORDER BY total_transactions DESC
LIMIT 10;

-- 20. HIGH-VALUE TRANSACTION ANALYSIS 
-- PURPOSE : To calculate the number and 
--  percentage of transactions exceeding ₹50,000.
SELECT
    COUNT(*) AS total_transactions,
    SUM(CASE WHEN Amount > 50000 THEN 1 ELSE 0 END) AS high_value_transactions,
    ROUND(
        SUM(CASE WHEN Amount > 50000 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS high_value_transaction_percentage
FROM credit_card_transactions;

-- 21. TOP 10 HIGHEST-VALUE TRANSACTIONS
-- PURPOSE : To identify the ten largest individual 
-- transactions and their associated details.
SELECT
 City, transaction_date, `Card Type`, 
`Exp Type`, Gender, Amount
FROM credit_card_transactions
ORDER BY Amount DESC
LIMIT 10;

-- 22. CTE: CITIES WITH ABOVE-AVERAGE TRANSACTION AMOUNT
-- PURPOSE : To identify cities whose average transaction 
--  amount exceeds the overall dataset average using a CTE and subquery.
WITH city_summary AS (
    SELECT
        City,
        COUNT(*) AS total_transactions,
        AVG(Amount) AS average_amount
    FROM credit_card_transactions
    GROUP BY City
)
SELECT
    City,
    total_transactions,
    ROUND(average_amount, 2) AS average_amount
FROM city_summary
WHERE average_amount >
 (
    SELECT AVG(Amount)
    FROM credit_card_transactions
)
ORDER BY average_amount DESC;

-- 23. RANKING CITIES BY TOTAL TRANSACTION AMOUNT
-- PURPOSE : 	To rank cities according to their total transaction 
--  value using the RANK() window function.
WITH city_ranking AS (
    SELECT
        City,
        COUNT(*) AS total_transactions,
        SUM(Amount) AS total_amount
    FROM credit_card_transactions
    GROUP BY City
)
SELECT
    City,
    total_transactions,
    total_amount,
    RANK() OVER (ORDER BY total_amount DESC) AS city_rank
FROM city_ranking
ORDER BY city_rank;




















































































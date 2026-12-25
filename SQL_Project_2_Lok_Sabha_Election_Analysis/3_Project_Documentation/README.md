# Project Documentation – 2024 Lok Sabha Election Analysis

## Project Overview
This project analyses India's 2024 Lok Sabha election results using SQL and a constituency-wise candidate results dataset.

## Business Objective
To analyse election performance across Indian states and constituencies, including candidate participation, party performance, voter turnout and vote distribution.

## Dataset Overview
The project uses constituency-wise election result data organised into four relational tables:

1. Candidates – Candidate details, gender, age, category and party symbol.
2. Parties – Political party names and identifiers.
3. Constituencies – State, constituency and electorate details.
4. Election_Results – Candidate votes and vote percentage measures.

## SQL Analysis
A total of 18 SQL queries were developed:

- 10 basic analysis queries
- 4 JOIN queries
- 1 subquery
- 2 window-function queries
- 1 CTE query

## SQL Concepts Used
- SELECT, WHERE and ORDER BY
- GROUP BY and aggregate functions
- INNER JOIN
- Subqueries
- RANK() and ROW_NUMBER()
- Common Table Expressions (CTEs)

## Tools Used
- MySQL
- MySQL Workbench
- Microsoft Excel
- GitHub

## Project Outcome
The analysis explores election results at candidate, party, constituency and state levels. Query outputs are saved as individual CSV files for reference and further analysis.

## Data Note
The dataset is a secondary source of election results. Official statutory election records maintained by Returning Officers remain authoritative.

CREATE DATABASE bank_analytics;
USE bank_analytics;

USE bank_analytics;
-- 1.Find the total records
SELECT COUNT(*) AS total_records
FROM bank_data;
-- 2. Find Headings
DESCRIBE bank_data;
-- 3. Count total Records and Check Non Null IDs,Unique IDs,Duplicate ID Rows..
SELECT
    COUNT(*) AS total_records,
    COUNT(`ï»¿id`) AS non_null_ids,
    COUNT(DISTINCT `ï»¿id`) AS unique_ids,
    SUM(`ï»¿id` IS NULL) AS missing_ids,
    COUNT(`ï»¿id`) - COUNT(DISTINCT `ï»¿id`) AS duplicate_id_rows
FROM bank_data;
-- 4. Check missing Values in each column
USE bank_analytics;

SELECT
    COUNT(*) AS total_records,
    SUM(issue_d IS NULL) AS missing_issue_date,
    SUM(loan_amnt IS NULL) AS missing_loan_amount,
    SUM(grade IS NULL) AS missing_grade,
    SUM(sub_grade IS NULL) AS missing_sub_grade,
    SUM(revol_bal IS NULL) AS missing_revolving_balance,
    SUM(verification_status IS NULL) AS missing_verification
FROM bank_data;
-- 5. Check duplicate records
USE bank_analytics;

SHOW COLUMNS FROM bank_data;
USE bank_analytics;

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT `ï»¿id`) AS unique_ids
FROM bank_data;

-- 6.Check missing and duplicate ids 
SELECT
    COUNT(*) AS total_records,
    COUNT(`ï»¿id`) AS non_null_ids,
    COUNT(DISTINCT `ï»¿id`) AS unique_ids,
    COUNT(*) - COUNT(`ï»¿id`) AS missing_ids,
    COUNT(`ï»¿id`) - COUNT(DISTINCT `ï»¿id`) AS duplicate_ids
FROM bank_data;
-- 7.check loan amount Statistics
-- to understand minimum,max,avg,total loan amount
USE bank_analytics;

SELECT
    MIN(loan_amnt) AS minimum_loan,
    MAX(loan_amnt) AS maximum_loan,
    ROUND(AVG(loan_amnt), 2) AS average_loan,
    SUM(loan_amnt) AS total_loan_amount
FROM bank_data;

-- 8.Loan Grade Analysis
-- Now find how many loans belong to each grade (A,B,C,D,E,F,G).
USE bank_analytics;

SELECT
    grade,
    COUNT(*) AS total_loans,
    SUM(loan_amnt) AS total_loan_amount,
    ROUND(AVG(loan_amnt), 2) AS average_loan
FROM bank_data
GROUP BY grade
ORDER BY grade;

-- 9.Loan Status Analysis(loan payment status)
USE bank_analytics;

SELECT
    loan_status,
    COUNT(*) AS total_loans,
    SUM(loan_amnt) AS total_loan_amount
FROM bank_data
GROUP BY loan_status
ORDER BY total_loans DESC;

-- 10. Home ownership Analysis(find how manycustomers belong to each home ownership category n their total loan amount)
USE bank_analytics;

SELECT
    home_ownership,
    COUNT(*) AS total_customers,
    SUM(loan_amnt) AS total_loan_amount,
    ROUND(AVG(loan_amnt), 2) AS average_loan
FROM bank_data
GROUP BY home_ownership
ORDER BY total_customers DESC;

-- 11. Verification status Analysis(how many customers belong to each verification status)
USE bank_analytics;

SELECT
    verification_status,
    COUNT(*) AS total_customers,
    SUM(loan_amnt) AS total_loan_amount,
    ROUND(AVG(loan_amnt), 2) AS average_loan
FROM bank_data
GROUP BY verification_status
ORDER BY total_customers DESC;

-- 12.Loan Term Analysis(find how many customers hv 36 month n 60 month)
USE bank_analytics;

SELECT
    term,
    COUNT(*) AS total_loans,
    SUM(loan_amnt) AS total_loan_amount,
    ROUND(AVG(loan_amnt), 2) AS average_loan
FROM bank_data
GROUP BY term
ORDER BY total_loans DESC;
 
 -- 13.Employment Length  Analysis(how many customers belong to each employment experience category)
 USE bank_analytics;

SELECT
    emp_length,
    COUNT(*) AS total_customers,
    SUM(loan_amnt) AS total_loan_amount,
    ROUND(AVG(loan_amnt), 2) AS average_loan
FROM bank_data
GROUP BY emp_length
ORDER BY total_customers DESC;

-- 14.Loan Purpose Analysis(how many customers took loans for each purpose and the total loan amount)
USE bank_analytics;

SELECT
    purpose,
    COUNT(*) AS total_customers,
    SUM(loan_amnt) AS total_loan_amount,
    ROUND(AVG(loan_amnt), 2) AS average_loan
FROM bank_data
GROUP BY purpose
ORDER BY total_customers DESC;

 -- 15.Revolving Balance Analysis
USE bank_analytics;

SELECT
    ROUND(AVG(revol_bal), 2) AS average_revolving_balance,
    MIN(revol_bal) AS minimum_revolving_balance,
    MAX(revol_bal) AS maximum_revolving_balance,
    SUM(revol_bal) AS total_revolving_balance
FROM bank_data;

-- 16. Final Loan Portfolio Summary

USE bank_analytics;

SELECT
    COUNT(*) AS total_customers,
    SUM(loan_amnt) AS total_loan_amount,
    ROUND(AVG(loan_amnt), 2) AS average_loan_amount,
    SUM(total_pymnt) AS total_payment_received,
    ROUND(AVG(revol_bal), 2) AS average_revolving_balance
FROM bank_data;
-- NOT REQUIRED JOINS BCZ ITS MERGE DATA
 USE bank_analytics;
 SHOW TABLES;






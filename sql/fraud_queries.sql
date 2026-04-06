-- Financial Fraud Detection - SQL Analysis
-- Dataset: Kaggle Credit Card Fraud Detection

-- Q1: Transaction Distribution
SELECT 
    CASE WHEN Class = 1 THEN 'Fraud' ELSE 'Legit' END AS Transaction_Type,
    COUNT(*) AS Total_Count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM transactions), 4) AS Percentage
FROM transactions
GROUP BY Class;

-- Q2: Fraud Rate by Amount Range
SELECT 
    CASE 
        WHEN Amount < 10 THEN 'Under €10'
        WHEN Amount BETWEEN 10 AND 50 THEN '€10 - €50'
        WHEN Amount BETWEEN 50 AND 100 THEN '€50 - €100'
        WHEN Amount BETWEEN 100 AND 500 THEN '€100 - €500'
        ELSE 'Above €500'
    END AS Amount_Range,
    COUNT(*) AS Total_Transactions,
    SUM(Class) AS Fraud_Count,
    ROUND(SUM(Class) * 100.0 / COUNT(*), 2) AS Fraud_Rate_Pct
FROM transactions
GROUP BY Amount_Range
ORDER BY Fraud_Rate_Pct DESC;

-- Q3: Peak Fraud Hours
SELECT 
    Hour,
    COUNT(*) AS Total_Transactions,
    SUM(Class) AS Fraud_Count,
    ROUND(SUM(Class) * 100.0 / COUNT(*), 4) AS Fraud_Rate_Pct
FROM transactions
GROUP BY Hour
ORDER BY Fraud_Count DESC
LIMIT 10;

-- Q4: Top 10 Highest Value Fraud Transactions
SELECT 
    ROUND(Amount, 2) AS Amount,
    ROUND(Hour, 0) AS Hour,
    Class
FROM transactions
WHERE Class = 1
ORDER BY Amount DESC
LIMIT 10;

-- ============================================================
-- CUSTOMER CHURN ANALYSIS
-- Database: Oracle Database XE 21c
-- Schema: CHURN_USER
-- Table: CUSTOMER_CHURN
-- Dataset: IBM Telco Customer Churn
-- Total records: 7,032
--
-- Purpose:
-- Analyse customer churn patterns using Oracle SQL.
-- ============================================================


-- 1. OVERALL CHURN DISTRIBUTION
-- Calculate the number and percentage of churned and retained customers.

SELECT Churn, COUNT(*) AS customer_count, ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM CUSTOMER_CHURN), 2) AS percentage
FROM CUSTOMER_CHURN
GROUP BY Churn
ORDER BY Churn;


-- 2. CHURN BY CONTRACT TYPE
-- Compare churn rates across different contract durations.

SELECT Contract, COUNT(*) AS total_customers, SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers, ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate
FROM CUSTOMER_CHURN
GROUP BY Contract
ORDER BY churn_rate DESC;


-- 3. CHURN BY PAYMENT METHOD
-- Examine the relationship between payment method and churn.

SELECT PaymentMethod, COUNT(*) AS total_customers, SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers, ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate
FROM CUSTOMER_CHURN
GROUP BY PaymentMethod
ORDER BY churn_rate DESC;


-- 4. CHURN BY SENIOR CITIZEN STATUS
-- Compare churn rates between senior and non-senior customers.

SELECT SeniorCitizen, COUNT(*) AS total_customers, SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers, ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate
FROM CUSTOMER_CHURN
GROUP BY SeniorCitizen
ORDER BY SeniorCitizen;


-- 5. CHURN BY TENURE GROUP
-- Analyse how customer tenure is associated with churn.

SELECT CASE WHEN Tenure <= 12 THEN '0-12 Months' WHEN Tenure <= 24 THEN '13-24 Months' WHEN Tenure <= 48 THEN '25-48 Months' ELSE '49-72 Months' END AS tenure_group, COUNT(*) AS total_customers, SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers, ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate
FROM CUSTOMER_CHURN
GROUP BY CASE WHEN Tenure <= 12 THEN '0-12 Months' WHEN Tenure <= 24 THEN '13-24 Months' WHEN Tenure <= 48 THEN '25-48 Months' ELSE '49-72 Months' END
ORDER BY MIN(Tenure);


-- 6. MONTHLY AND TOTAL CHARGES BY CHURN STATUS
-- Compare average and range of charges for churned and retained customers.

SELECT Churn, COUNT(*) AS customer_count, ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charges, ROUND(MIN(MonthlyCharges), 2) AS min_monthly_charges, ROUND(MAX(MonthlyCharges), 2) AS max_monthly_charges, ROUND(AVG(TotalCharges), 2) AS avg_total_charges
FROM CUSTOMER_CHURN
GROUP BY Churn
ORDER BY Churn;


-- 7. MONTHLY REVENUE ASSOCIATED WITH CHURN
-- Calculate monthly billing associated with churned and retained accounts.

SELECT Churn, COUNT(*) AS customer_count, ROUND(SUM(MonthlyCharges), 2) AS monthly_revenue, ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_revenue_per_customer
FROM CUSTOMER_CHURN
GROUP BY Churn
ORDER BY Churn;


-- 8. CHURN BY INTERNET SERVICE
-- Compare churn rates across internet service categories.

SELECT InternetService, COUNT(*) AS total_customers, SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers, ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate
FROM CUSTOMER_CHURN
GROUP BY InternetService
ORDER BY churn_rate DESC;


-- 9. CHURN BY TECHNICAL SUPPORT
-- Examine whether technical support subscription is associated with churn.

SELECT TechSupport, COUNT(*) AS total_customers, SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers, ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate
FROM CUSTOMER_CHURN
GROUP BY TechSupport
ORDER BY churn_rate DESC;


-- 10. CHURN BY CONTRACT AND INTERNET SERVICE
-- Examine the interaction of contract type and internet service.

SELECT Contract, InternetService, COUNT(*) AS total_customers, SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers, ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate
FROM CUSTOMER_CHURN
GROUP BY Contract, InternetService
ORDER BY churn_rate DESC;


-- 11. CHURN BY ONLINE SECURITY
-- Examine whether online security subscription is associated with churn.

SELECT OnlineSecurity, COUNT(*) AS total_customers, SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers, ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate
FROM CUSTOMER_CHURN
GROUP BY OnlineSecurity
ORDER BY churn_rate DESC;


-- 12. HIGH-PRIORITY CUSTOMER SEGMENT
-- Quantify churn among customers with multiple high-risk characteristics:
-- Month-to-month contract, fiber-optic internet,
-- no technical support and no online security.

SELECT COUNT(*) AS total_customers, SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers, SUM(CASE WHEN Churn = 'No' THEN 1 ELSE 0 END) AS retained_customers, ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate
FROM CUSTOMER_CHURN
WHERE Contract = 'Month-to-month'
AND InternetService = 'Fiber optic'
AND TechSupport = 'No'
AND OnlineSecurity = 'No';


-- ============================================================
-- END OF CUSTOMER CHURN ANALYSIS
-- ============================================================

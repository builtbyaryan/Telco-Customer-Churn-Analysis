-- ============================================================================
-- IBM Telco Customer Churn Analysis - Structured SQL Portfolio Script
-- Dataset: telco_churn (7,043 records, 21 columns)
-- Note: 11 records with blank TotalCharges retained (all have tenure = 0)
-- ============================================================================

-- ----------------------------------------------------------------------------
-- LEVEL 1: BASIC DATA EXPLORATION
-- ----------------------------------------------------------------------------

-- Q1. How many total customers are in the dataset?
SELECT 
    COUNT(DISTINCT customerID) AS total_customers
FROM telco_churn;

-- Q2. How many customers left the company (churned) and how many stayed (retained)?
SELECT 
    Churn,
    COUNT(*) AS customer_count
FROM telco_churn
GROUP BY Churn
ORDER BY customer_count DESC;

-- Q3. What is the overall customer churn rate?
SELECT 
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS overall_churn_rate_pct
FROM telco_churn;

-- Q4. How many male and female customers are in the dataset?
SELECT 
    gender,
    COUNT(*) AS customer_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM telco_churn), 2) AS pct_share
FROM telco_churn
GROUP BY gender
ORDER BY customer_count DESC;

-- Q5. What is the average customer tenure (in months)?
SELECT 
    ROUND(AVG(tenure), 2) AS avg_tenure_months,
    MIN(tenure) AS min_tenure_months,
    MAX(tenure) AS max_tenure_months
FROM telco_churn;

-- ----------------------------------------------------------------------------
-- LEVEL 2: CUSTOMER CHURN ANALYSIS
-- ----------------------------------------------------------------------------

-- Q6. Which gender (Male or Female) has a higher churn rate?
SELECT 
    gender,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM telco_churn
GROUP BY gender
ORDER BY churn_rate_pct DESC;

-- Q7. Who has a higher churn rate: senior citizens or non-senior citizens?
SELECT 
    CASE WHEN SeniorCitizen = 1 THEN 'Yes' ELSE 'No' END AS is_senior_citizen,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM telco_churn
GROUP BY SeniorCitizen
ORDER BY churn_rate_pct DESC;

-- Q8. What is the churn rate across different contract types (Month-to-month, One year, Two year)?
SELECT 
    Contract,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM telco_churn
GROUP BY Contract
ORDER BY churn_rate_pct DESC;

-- Q9. What is the churn rate across different Internet Services (DSL, Fiber optic, No)?
SELECT 
    InternetService,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM telco_churn
GROUP BY InternetService
ORDER BY churn_rate_pct DESC;

-- Q10. What is the churn rate for customers with Tech Support versus those without it?
SELECT 
    TechSupport,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM telco_churn
GROUP BY TechSupport
ORDER BY churn_rate_pct DESC;

-- ----------------------------------------------------------------------------
-- LEVEL 3: BUSINESS ANALYSIS
-- ----------------------------------------------------------------------------

-- Q11. Which payment method has the highest churn rate?
SELECT 
    PaymentMethod,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM telco_churn
GROUP BY PaymentMethod
ORDER BY churn_rate_pct DESC;

-- Q12. How many short-tenure customers (0-12 months) churned, and what is their churn rate?
SELECT 
    '0-12 months' AS tenure_group,
    COUNT(*) AS total_short_tenure_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM telco_churn
WHERE tenure BETWEEN 0 AND 12;

-- Q13. Compare the average MonthlyCharges of churned versus retained customers.
SELECT 
    Churn,
    COUNT(*) AS customers,
    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charges,
    ROUND(SUM(MonthlyCharges), 2) AS total_monthly_revenue
FROM telco_churn
GROUP BY Churn
ORDER BY avg_monthly_charges DESC;

-- Q14. Which customer segment has the highest churn rate? (Multi-factor risk segmentation)
SELECT 
    Contract,
    InternetService,
    PaymentMethod,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM telco_churn
GROUP BY Contract, InternetService, PaymentMethod
HAVING COUNT(*) >= 50
ORDER BY churn_rate_pct DESC
LIMIT 5;

-- ----------------------------------------------------------------------------
-- Q15. Business Recommendations to Improve Customer Retention
-- ----------------------------------------------------------------------------
-- 1. Migrate Month-to-Month Users to Annual Contracts:
--    Offer targeted discounts or loyalty perks to move Month-to-month customers
--    (42.71% churn) onto 1-year (11.27%) or 2-year (2.83%) contracts.
-- 2. Strengthen First-Year Onboarding (0-12 Months):
--    Launch proactive check-ins and early support during the first 12 months,
--    where 1,037 of 2,186 new customers (47.44%) churn.
-- 3. Bundle Tech Support & Audit Fiber Optic Value:
--    Address high churn among Fiber optic users (41.89%) and customers without
--    Tech Support (41.64%) by bundling support into higher-tier plans.
-- 4. Incentivize Automatic Payments:
--    Encourage Electronic check users (45.29% churn) to switch to auto-pay
--    methods (15.24%-16.71% churn) via small billing credits.
-- 5. Simplify Billing & Support for Senior Citizens:
--    Provide clearer bill breakdowns and dedicated support flows for senior
--    citizens, who churn at nearly double the rate of non-seniors (41.68% vs. 23.61%).

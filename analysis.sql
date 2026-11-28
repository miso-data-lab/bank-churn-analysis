-- Bank customer churn analysis (DuckDB)
-- Table: customers (loaded from Churn_Modelling.csv)

-- 1. Overall churn rate
SELECT ROUND(100.0 * SUM(Exited) / COUNT(*), 1) AS churn_rate_pct
FROM customers;

-- 2. Churn rate: active vs inactive members
SELECT IsActiveMember,
       COUNT(*) AS customers,
       ROUND(100.0 * SUM(Exited) / COUNT(*), 1) AS churn_rate_pct
FROM customers
GROUP BY IsActiveMember;

-- 3. Churn rate by number of products
SELECT NumOfProducts,
       COUNT(*) AS customers,
       ROUND(100.0 * SUM(Exited) / COUNT(*), 1) AS churn_rate_pct
FROM customers
GROUP BY NumOfProducts
ORDER BY NumOfProducts;

-- 3b. WRONG version (kept as a lesson): divides by ALL churners, not group size
-- SELECT NumOfProducts,
--        ROUND(100.0 * SUM(Exited) / (SELECT SUM(Exited) FROM customers), 1) AS churn_pct
-- FROM customers GROUP BY NumOfProducts;

-- 4. Profile of each product group: age and activity
SELECT NumOfProducts,
       COUNT(*) AS customers,
       ROUND(AVG(Age), 1) AS avg_age,
       ROUND(100.0 * AVG(IsActiveMember), 1) AS active_pct
FROM customers
GROUP BY NumOfProducts
ORDER BY NumOfProducts;

-- 5. Churn rate by age group
SELECT CASE WHEN Age < 30 THEN '1) under 30'
            WHEN Age < 40 THEN '2) 30-39'
            WHEN Age < 50 THEN '3) 40-49'
            WHEN Age < 60 THEN '4) 50-59'
            ELSE '5) 60+' END AS age_group,
       COUNT(*) AS customers,
       ROUND(100.0 * SUM(Exited) / COUNT(*), 1) AS churn_rate_pct
FROM customers
GROUP BY age_group
ORDER BY age_group;

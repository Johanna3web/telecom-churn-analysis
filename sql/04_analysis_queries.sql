-- Q1. Overall churn
SELECT count(*) AS customers,
       count(*) FILTER (WHERE churned) AS churned_customers,
       round(100.0 * avg(churned::int), 1) AS churn_rate_pct
FROM clean.customers;

-- Q2. Churn by contract type
SELECT contract, count(*) AS customers,
       round(100.0 * avg(churned::int), 1) AS churn_rate_pct
FROM clean.customers
GROUP BY 1 ORDER BY churn_rate_pct DESC;

-- Q3. Churn by tenure group
SELECT tenure_group, count(*) AS customers,
       round(100.0 * avg(churned::int), 1) AS churn_rate_pct
FROM clean.customers
GROUP BY 1 ORDER BY min(tenure_months);

-- Q4. Churn by internet service
SELECT internet_service, count(*) AS customers,
       round(100.0 * avg(churned::int), 1) AS churn_rate_pct
FROM clean.customers
GROUP BY 1 ORDER BY churn_rate_pct DESC;

-- Q5. Churn by payment method
SELECT payment_method, count(*) AS customers,
       round(100.0 * avg(churned::int), 1) AS churn_rate_pct
FROM clean.customers
GROUP BY 1 ORDER BY churn_rate_pct DESC;

-- Q6. Churn by monthly charge band
SELECT CASE WHEN monthly_charges < 35 THEN '1. Under 35'
            WHEN monthly_charges < 70 THEN '2. 35 to 70'
            WHEN monthly_charges < 90 THEN '3. 70 to 90'
            ELSE '4. 90 and over' END AS charge_band,
       count(*) AS customers,
       round(100.0 * avg(churned::int), 1) AS churn_rate_pct
FROM clean.customers
GROUP BY 1 ORDER BY 1;

-- Q7. Does tech support reduce churn?
SELECT tech_support, count(*) AS customers,
       round(100.0 * avg(churned::int), 1) AS churn_rate_pct
FROM clean.customers
GROUP BY 1 ORDER BY churn_rate_pct DESC;

-- Q8. Monthly revenue lost to churn
SELECT round(sum(monthly_charges) FILTER (WHERE churned), 0) AS monthly_revenue_lost,
       round(sum(monthly_charges), 0) AS total_monthly_revenue,
       round(100.0 * sum(monthly_charges) FILTER (WHERE churned)
             / sum(monthly_charges), 1) AS pct_revenue_lost
FROM clean.customers;

-- Q9. A high-risk segment
SELECT count(*) AS customers,
       round(100.0 * avg(churned::int), 1) AS churn_rate_pct
FROM clean.customers
WHERE contract = 'Month-to-month'
  AND internet_service = 'Fiber optic'
  AND payment_method = 'Electronic check';

-- Q10. Churn for senior citizens vs others
SELECT senior_citizen, count(*) AS customers,
       round(100.0 * avg(churned::int), 1) AS churn_rate_pct
FROM clean.customers
GROUP BY 1 ORDER BY 1;
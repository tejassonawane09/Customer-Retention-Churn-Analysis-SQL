-- ========================================================
-- 03_business_queries.sql
-- Business Questions & Analysis for Customer Retention & Churn Analysis
-- Author: Tejas Sonawane
-- ========================================================

USE Customer_Retention_Churn_Analysis;

-- ========================================================
-- 1. How many customers left (churned)?
-- Customers whose subscription ended and did not renew after 30 days
-- ========================================================
SELECT 
    c.customer_id,
    s.subscription_id,
    s.status,
    CASE
        WHEN s.status = 'Cancelled' AND DATEDIFF(CURDATE(), s.end_date) > 30
        THEN 'Churned'
        ELSE 'Retained'
    END AS Churn_Label
FROM customers c
INNER JOIN subscriptions s 
    ON c.customer_id = s.customer_id;

-- ========================================================
-- 2. How many customers stayed (retained) each month?
-- Count of active subscriptions month by month
-- ========================================================
SELECT 
    COUNT(c.customer_id) AS Total_Count,
    MONTH(s.start_date) AS Month_Number
FROM customers c
INNER JOIN subscriptions s 
    ON c.customer_id = s.customer_id
WHERE s.status = 'Active'
GROUP BY MONTH(s.start_date)
ORDER BY Month_Number;

-- ========================================================
-- 3. Which subscription plan loses the most customers?
-- Compare churn for Basic vs Premium plans
-- ========================================================
SELECT 
    COUNT(DISTINCT customer_id) AS Total_Count,
    plan_type
FROM subscriptions
WHERE status = 'Cancelled'
GROUP BY plan_type
ORDER BY Total_Count DESC;

-- ========================================================
-- 4. Who are high-risk customers likely to leave?
-- Customers with low activity (<5 sessions) or failed payments
-- ========================================================
SELECT 
    s.customer_id,
    u.total_sessions,
    p.payment_status,
    s.status
FROM subscriptions s
LEFT JOIN usage_activity u 
    ON s.customer_id = u.customer_id
LEFT JOIN payments p
    ON s.customer_id = p.customer_id
WHERE s.status = 'Active'
  AND (u.total_sessions < 5 OR p.payment_status = 'Failed');

-- ========================================================
-- 5. How much money is lost because of churned customers?
-- Sum of payments from churned customers
-- ========================================================
SELECT 
    SUM(p.amount) AS Total_Amt,
    s.status
FROM subscriptions s 
INNER JOIN payments p ON s.customer_id = p.customer_id
GROUP BY s.status
HAVING s.status = 'Cancelled';

-- ========================================================
-- 6. Which country has the highest churn rate?
-- Churn percentage by country
-- ========================================================
SELECT
    c.country,
    COUNT(DISTINCT c.customer_id) AS Total_Cnt,
    COUNT(DISTINCT CASE WHEN s.status = 'Cancelled' THEN c.customer_id END) AS churned_customers,
    (COUNT(DISTINCT CASE WHEN s.status = 'Cancelled' THEN c.customer_id END)*100.0 / COUNT(DISTINCT c.customer_id)) AS Churn_Rate
FROM customers c
INNER JOIN subscriptions s 
    ON c.customer_id = s.customer_id
GROUP BY c.country;

-- ========================================================
-- 7. Does subscription duration affect churn?
-- Average subscription length by status
-- ========================================================
SELECT 
    status,
    AVG(DATEDIFF(end_date,start_date)) AS Avg_Subscription_Days
FROM subscriptions
GROUP BY status;

-- ========================================================
-- 8. How does customer activity affect churn?
-- Compare total sessions and last login of churned vs retained customers
-- ========================================================
SELECT 
    s.status,
    AVG(u.total_sessions) AS avg_sessions,
    MAX(u.last_login_date) AS last_login
FROM subscriptions s
JOIN usage_activity u
    ON s.customer_id = u.customer_id
GROUP BY s.status;

-- ========================================================
-- 9. Which month has the highest churn?
-- Count churned customers by month of subscription end date
-- ========================================================
SELECT 
    MONTH(end_date) AS churn_month,
    COUNT(customer_id) AS churned_customers
FROM subscriptions
WHERE status = 'Cancelled'
GROUP BY MONTH(end_date)
ORDER BY churned_customers DESC;

-- ========================================================
-- 10. Average revenue lost per churned customer
-- Total revenue lost divided by number of churned customers
-- ========================================================
SELECT 
    SUM(p.amount)/COUNT(DISTINCT s.customer_id) AS avg_revenue_lost
FROM subscriptions s
JOIN payments p
    ON s.customer_id = p.customer_id
WHERE s.status = 'Cancelled';

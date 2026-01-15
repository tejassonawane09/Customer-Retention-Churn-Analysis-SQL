-- ========================================================
-- 02_insert_data.sql
-- Sample Data Insertion for Customer Retention & Churn Analysis
-- Author: Tejas Sonawane
-- ========================================================

USE Customer_Retention_Churn_Analysis;

-- -------------------------
-- Customers Table Sample Data
-- -------------------------
INSERT INTO customers (customer_id, signup_date, country) VALUES
(1, '2025-01-10', 'India'),
(2, '2025-02-15', 'USA'),
(3, '2025-03-20', 'UK'),
(4, '2025-01-25', 'Canada'),
(5, '2025-02-28', 'India');

-- -------------------------
-- Subscriptions Table Sample Data
-- -------------------------
INSERT INTO subscriptions (subscription_id, customer_id, plan_type, start_date, end_date, status) VALUES
(101, 1, 'Basic', '2025-01-10', '2025-02-09', 'Cancelled'),
(102, 1, 'Basic', '2025-02-15', '2025-03-16', 'Active'),
(103, 2, 'Premium', '2025-02-15', '2025-03-14', 'Active'),
(104, 3, 'Basic', '2025-03-20', '2025-04-19', 'Cancelled'),
(105, 4, 'Premium', '2025-01-25', '2025-02-24', 'Cancelled'),
(106, 5, 'Basic', '2025-02-28', '2025-03-29', 'Active');

-- -------------------------
-- Payments Table Sample Data
-- -------------------------
INSERT INTO payments (payment_id, customer_id, payment_date, amount, payment_status) VALUES
(201, 1, '2025-01-10', 10.00, 'Completed'),
(202, 1, '2025-02-15', 10.00, 'Completed'),
(203, 2, '2025-02-15', 20.00, 'Completed'),
(204, 3, '2025-03-20', 10.00, 'Completed'),
(205, 4, '2025-01-25', 20.00, 'Failed'),
(206, 5, '2025-02-28', 10.00, 'Completed');

-- -------------------------
-- Usage Activity Table Sample Data
-- -------------------------
INSERT INTO usage_activity (customer_id, last_login_date, total_sessions) VALUES
(1, '2025-03-10', 12),
(2, '2025-03-12', 20),
(3, '2025-04-10', 5),
(4, '2025-02-15', 3),
(5, '2025-03-25', 8);

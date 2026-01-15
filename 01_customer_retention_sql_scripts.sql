-- ========================================================
-- 01_create_tables.sql
-- Database & Table Creation for Customer Retention & Churn Analysis
-- Author: Tejas Sonawane
-- ========================================================

-- Create database
CREATE DATABASE IF NOT EXISTS Customer_Retention_Churn_Analysis;
USE Customer_Retention_Churn_Analysis;

-- -------------------------
-- Customers Table
-- Tracks customer details for churn analysis
-- -------------------------
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    signup_date DATE NOT NULL,
    country VARCHAR(50)
);

-- -------------------------
-- Subscriptions Table
-- Tracks subscription plans, duration, and status
-- -------------------------
CREATE TABLE subscriptions (
    subscription_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    plan_type VARCHAR(20),
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(20) CHECK (status IN ('Active','Cancelled')),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- -------------------------
-- Payments Table
-- Tracks revenue and payment behavior
-- -------------------------
CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    payment_date DATE NOT NULL,
    amount DECIMAL(10,2),
    payment_status VARCHAR(20) CHECK (payment_status IN ('Completed','Failed')),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- -------------------------
-- Usage Activity Table
-- Tracks engagement metrics: total sessions & last login
-- -------------------------
CREATE TABLE usage_activity (
    customer_id INT NOT NULL,
    last_login_date DATE,
    total_sessions INT DEFAULT 0,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

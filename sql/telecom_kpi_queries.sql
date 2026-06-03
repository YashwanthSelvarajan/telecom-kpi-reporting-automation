-- Telecom KPI Queries
-- This SQL uses synthetic sample data.

-- 1. Executive KPI summary
SELECT
    COUNT(customer_id) AS total_customers,
    SUM(CASE WHEN churned = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(SUM(CASE WHEN churned = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate_pct,
    ROUND(AVG(monthly_charge), 2) AS avg_monthly_charge,
    ROUND(AVG(network_uptime_pct), 2) AS avg_network_uptime_pct,
    SUM(billing_issue_count) AS total_billing_issues,
    SUM(service_issue_count) AS total_service_issues
FROM sample_telecom_kpi_data;

-- 2. Churn by region
SELECT
    region,
    COUNT(customer_id) AS total_customers,
    SUM(CASE WHEN churned = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(SUM(CASE WHEN churned = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM sample_telecom_kpi_data
GROUP BY region
ORDER BY churn_rate_pct DESC;

-- 3. Billing issues by plan
SELECT
    plan_type,
    SUM(billing_issue_count) AS total_billing_issues,
    ROUND(AVG(billing_issue_count), 2) AS avg_billing_issues
FROM sample_telecom_kpi_data
GROUP BY plan_type
ORDER BY total_billing_issues DESC;

-- 4. Network uptime by region
SELECT
    region,
    ROUND(AVG(network_uptime_pct), 2) AS avg_network_uptime_pct,
    SUM(service_issue_count) AS total_service_issues
FROM sample_telecom_kpi_data
GROUP BY region
ORDER BY avg_network_uptime_pct ASC;

-- 5. Risk segment summary
SELECT
    risk_segment,
    COUNT(customer_id) AS customer_count,
    ROUND(AVG(monthly_charge), 2) AS avg_monthly_charge,
    SUM(service_issue_count) AS total_service_issues
FROM sample_telecom_kpi_data
GROUP BY risk_segment
ORDER BY customer_count DESC;

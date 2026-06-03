-- Telecom Data Validation Checks

-- 1. Duplicate customer records by reporting month
SELECT
    customer_id,
    report_month,
    COUNT(*) AS duplicate_count
FROM sample_telecom_kpi_data
GROUP BY customer_id, report_month
HAVING COUNT(*) > 1;

-- 2. Missing region or plan type
SELECT *
FROM sample_telecom_kpi_data
WHERE region IS NULL OR region = ''
   OR plan_type IS NULL OR plan_type = '';

-- 3. Invalid churn values
SELECT *
FROM sample_telecom_kpi_data
WHERE churned NOT IN ('Yes', 'No');

-- 4. Negative billing or service issue counts
SELECT *
FROM sample_telecom_kpi_data
WHERE billing_issue_count < 0
   OR service_issue_count < 0;

-- 5. Invalid network uptime percentages
SELECT *
FROM sample_telecom_kpi_data
WHERE network_uptime_pct < 0
   OR network_uptime_pct > 100;

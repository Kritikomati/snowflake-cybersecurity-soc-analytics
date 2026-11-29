USE ROLE ACCOUNTADMIN;
USE WAREHOUSE cyber_wh;
USE DATABASE cybersecurity_db;

CREATE OR REPLACE SCHEMA gold_layer;
USE SCHEMA gold_layer;

CREATE OR REPLACE TABLE gold_soc_kpis AS
SELECT
    CURRENT_DATE() AS report_date,

    (SELECT COUNT(*) FROM silver_layer.silver_employees) AS total_employees,

    (SELECT COUNT(*) FROM silver_layer.silver_devices) AS total_devices,

    (SELECT COUNT(*) 
     FROM silver_layer.silver_devices
     WHERE device_risk_level = 'High') AS high_risk_devices,

    (SELECT COUNT(*) 
     FROM silver_layer.silver_login_activity
     WHERE login_status = 'Failed') AS failed_logins,

    (SELECT COUNT(*) 
     FROM silver_layer.silver_login_activity
     WHERE is_suspicious = TRUE) AS suspicious_logins,

    (SELECT COUNT(*) 
     FROM silver_layer.silver_threat_events
     WHERE severity = 'Critical') AS critical_threats,

    (SELECT COUNT(*) 
     FROM silver_layer.silver_threat_events
     WHERE status = 'Open') AS open_threat_cases;


     SELECT * FROM gold_soc_kpis;

     CREATE OR REPLACE TABLE gold_threat_summary AS
SELECT
    threat_type,
    severity,
    status,
    COUNT(*) AS total_threats,
    ROUND(AVG(risk_score), 2) AS avg_risk_score,
    MAX(risk_score) AS max_risk_score
FROM silver_layer.silver_threat_events
GROUP BY threat_type, severity, status;

CREATE OR REPLACE TABLE gold_failed_login_summary AS
SELECT
    country,
    failure_reason,
    COUNT(*) AS failed_login_count
FROM silver_layer.silver_login_activity
WHERE login_status = 'Failed'
GROUP BY country, failure_reason;

CREATE OR REPLACE TABLE gold_device_risk_summary AS
SELECT
    device_risk_level,
    device_type,
    COUNT(*) AS device_count
FROM silver_layer.silver_devices
GROUP BY device_risk_level, device_type;


SELECT * FROM gold_threat_summary LIMIT 10;
SELECT * FROM gold_failed_login_summary LIMIT 10;
SELECT * FROM gold_device_risk_summary LIMIT 10;


CREATE OR REPLACE TABLE gold_department_threat_summary AS
SELECT
    e.department,
    t.threat_type,
    t.severity,
    COUNT(*) AS total_threats,
    ROUND(AVG(t.risk_score),2) AS avg_risk_score
FROM silver_layer.silver_threat_events t
JOIN silver_layer.silver_employees e
    ON t.employee_id = e.employee_id
GROUP BY
    e.department,
    t.threat_type,
    t.severity;

    SELECT * 
FROM gold_department_threat_summary
LIMIT 10;
USE ROLE ACCOUNTADMIN;
USE WAREHOUSE cyber_wh;
USE DATABASE cybersecurity_db;

CREATE OR REPLACE SCHEMA silver_layer;
USE SCHEMA silver_layer;

CREATE OR REPLACE TABLE silver_employees AS
SELECT DISTINCT
    employee_id,
    employee_name,
    department,
    role,
    location,
    email,
    employment_status,
    created_date
FROM raw_layer.bronze_employees
WHERE employee_id IS NOT NULL;

CREATE OR REPLACE TABLE silver_devices AS
SELECT DISTINCT
    device_id,
    employee_id,
    device_type,
    operating_system,
    device_location,
    is_managed,
    last_patch_date,
    device_risk_level
FROM raw_layer.bronze_devices
WHERE device_id IS NOT NULL;

CREATE OR REPLACE TABLE silver_login_activity AS
SELECT DISTINCT
    login_id,
    employee_id,
    login_timestamp,
    login_status,
    failure_reason,
    source_ip,
    country,
    mfa_used,
    is_suspicious
FROM raw_layer.bronze_login_activity
WHERE login_id IS NOT NULL;


CREATE OR REPLACE TABLE silver_firewall_logs AS
SELECT
    raw_data:event_id::STRING AS event_id,
    raw_data:event_timestamp::TIMESTAMP_NTZ AS event_timestamp,
    raw_data:employee_id::STRING AS employee_id,
    raw_data:device_id::STRING AS device_id,
    raw_data:source_ip::STRING AS source_ip,
    raw_data:destination_ip::STRING AS destination_ip,
    raw_data:destination_port::NUMBER AS destination_port,
    raw_data:protocol::STRING AS protocol,
    raw_data:action::STRING AS action,
    raw_data:traffic_mb::FLOAT AS traffic_mb,
    raw_data:geo.country::STRING AS country,
    raw_data:geo.city::STRING AS city
FROM raw_layer.bronze_firewall_logs;

CREATE OR REPLACE TABLE silver_threat_events AS
SELECT
    raw_data:threat_id::STRING AS threat_id,
    raw_data:detected_timestamp::TIMESTAMP_NTZ AS detected_timestamp,
    raw_data:employee_id::STRING AS employee_id,
    raw_data:device_id::STRING AS device_id,
    raw_data:threat_type::STRING AS threat_type,
    raw_data:severity::STRING AS severity,
    raw_data:risk_score::NUMBER AS risk_score,
    raw_data:status::STRING AS status,
    raw_data:recommended_action::STRING AS recommended_action,
    raw_data:ioc.ip::STRING AS ioc_ip,
    raw_data:ioc.domain::STRING AS ioc_domain,
    raw_data:ioc.file_hash::STRING AS ioc_file_hash
FROM raw_layer.bronze_threat_events;

SELECT * FROM silver_firewall_logs LIMIT 10;

SELECT * FROM silver_threat_events LIMIT 10;
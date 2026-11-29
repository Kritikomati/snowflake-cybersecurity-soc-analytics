USE ROLE ACCOUNTADMIN;
USE WAREHOUSE cyber_wh;
USE DATABASE cybersecurity_db;
USE SCHEMA raw_layer;

CREATE OR REPLACE FILE FORMAT csv_file_format
TYPE = CSV
FIELD_DELIMITER = ','
SKIP_HEADER = 1
FIELD_OPTIONALLY_ENCLOSED_BY = '"'
NULL_IF = ('NULL', 'null', '');

CREATE OR REPLACE TABLE bronze_employees (
    employee_id STRING,
    employee_name STRING,
    department STRING,
    role STRING,
    location STRING,
    email STRING,
    employment_status STRING,
    created_date DATE
);

CREATE OR REPLACE TABLE bronze_devices (
    device_id STRING,
    employee_id STRING,
    device_type STRING,
    operating_system STRING,
    device_location STRING,
    is_managed BOOLEAN,
    last_patch_date DATE,
    device_risk_level STRING
);

CREATE OR REPLACE TABLE bronze_login_activity (
    login_id STRING,
    employee_id STRING,
    login_timestamp TIMESTAMP_NTZ,
    login_status STRING,
    failure_reason STRING,
    source_ip STRING,
    country STRING,
    mfa_used BOOLEAN,
    is_suspicious BOOLEAN
);


COPY INTO bronze_employees
FROM @cybersec_external_stage/employees.csv
FILE_FORMAT = (FORMAT_NAME = csv_file_format);

COPY INTO bronze_devices
FROM @cybersec_external_stage/devices.csv
FILE_FORMAT = (FORMAT_NAME = csv_file_format);

COPY INTO bronze_login_activity
FROM @cybersec_external_stage/login_activity.csv
FILE_FORMAT = (FORMAT_NAME = csv_file_format);

SELECT COUNT(*) FROM bronze_employees;

SELECT COUNT(*) FROM bronze_devices;

SELECT COUNT(*) FROM bronze_login_activity;

SELECT * FROM bronze_employees LIMIT 10;
SELECT * FROM bronze_devices LIMIT 10;
SELECT * FROM bronze_login_activity LIMIT 10;



CREATE OR REPLACE FILE FORMAT json_file_format
TYPE = JSON
STRIP_OUTER_ARRAY = FALSE;

CREATE OR REPLACE TABLE bronze_firewall_logs (
    raw_data VARIANT
);

CREATE OR REPLACE TABLE bronze_threat_events (
    raw_data VARIANT
);

COPY INTO bronze_firewall_logs
FROM @cybersec_external_stage/network_firewall_logs.json
FILE_FORMAT = (FORMAT_NAME = json_file_format);

COPY INTO bronze_threat_events
FROM @cybersec_external_stage/threat_events.json
FILE_FORMAT = (FORMAT_NAME = json_file_format);

SELECT COUNT(*) FROM bronze_firewall_logs;

SELECT COUNT(*) FROM bronze_threat_events;

SELECT raw_data FROM bronze_firewall_logs LIMIT 5;

SELECT raw_data FROM bronze_threat_events LIMIT 5;
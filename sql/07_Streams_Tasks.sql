USE ROLE ACCOUNTADMIN;
USE WAREHOUSE cyber_wh;
USE DATABASE cybersecurity_db;
USE SCHEMA silver_layer;

CREATE OR REPLACE STREAM threat_events_stream
ON TABLE silver_threat_events;

SHOW STREAMS;

USE SCHEMA gold_layer;

CREATE OR REPLACE TASK refresh_threat_summary_task
WAREHOUSE = cyber_wh
SCHEDULE = '5 MINUTE'
AS

CREATE OR REPLACE TABLE gold_threat_summary AS
SELECT
    threat_type,
    severity,
    status,
    COUNT(*) AS total_threats,
    ROUND(AVG(risk_score), 2) AS avg_risk_score,
    MAX(risk_score) AS max_risk_score
FROM silver_layer.silver_threat_events
GROUP BY
    threat_type,
    severity,
    status;

    ALTER TASK refresh_threat_summary_task RESUME;

    SHOW TASKS;
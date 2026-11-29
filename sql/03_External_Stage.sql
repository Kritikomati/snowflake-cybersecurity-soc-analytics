USE ROLE ACCOUNTADMIN;
USE WAREHOUSE cyber_wh;
USE DATABASE cybersecurity_db;
USE SCHEMA raw_layer;

CREATE OR REPLACE STAGE cybersec_external_stage
URL = 'azure://<your-storage-account>.blob.core.windows.net/cybersecurity-raw-data'
STORAGE_INTEGRATION = azure_cybersec_integration;

LIST @cybersec_external_stage;
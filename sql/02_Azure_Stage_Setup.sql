USE ROLE ACCOUNTADMIN;
USE WAREHOUSE cyber_wh;
USE DATABASE cybersecurity_db;
USE SCHEMA raw_layer;

CREATE OR REPLACE STORAGE INTEGRATION azure_cybersec_integration
TYPE = EXTERNAL_STAGE
STORAGE_PROVIDER = AZURE
ENABLED = TRUE
AZURE_TENANT_ID = '<your-tenant-id>'
STORAGE_ALLOWED_LOCATIONS = (
  'azure://<your-storage-account>.blob.core.windows.net/cybersecurity-raw-data'
);

DESC STORAGE INTEGRATION azure_cybersec_integration;


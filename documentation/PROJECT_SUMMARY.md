# Project documentation

The original report describes a simulated SOC analytics platform using Azure storage, Snowflake and Power BI. The project aims to identify threat patterns, failed login activity, device risk and department-level vulnerability.

## Implementation stages
1. Azure storage: upload structured CSV and semi-structured JSON data to a raw container.
2. Snowflake setup: create a virtual warehouse, database and layer-specific schemas.
3. Integration: configure Azure storage integration and an external stage.
4. Bronze: load employee, device, login, firewall and threat data.
5. Silver: remove duplicate structured records, filter null identifiers and extract typed JSON fields.
6. Gold: calculate SOC metrics and aggregate threat, login, device and department data.
7. Automation: create a threat stream and scheduled summary refresh task. The supplied task performs a full refresh rather than consuming stream changes.
8. Reporting: the report describes connecting Power BI to Snowflake and presenting KPI cards and charts.

## Challenges described in the report
- Azure IAM permissions for storage integration.
- CSV and JSON file format configuration.
- JSON parsing and nested field extraction.
- Dashboard formatting and visual design.

This summary replaces the original PDF in the portfolio package to avoid exposing environment information in screenshots. The original report remains unchanged in the source ZIP.

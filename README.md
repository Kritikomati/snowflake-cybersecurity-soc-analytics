# Cybersecurity Threat Intelligence & SOC Analytics | Snowflake

## Overview
Data engineering bootcamp project using simulated enterprise cybersecurity data, Azure Blob Storage, Snowflake SQL and Medallion Architecture. The original report also documents Power BI reporting.

## Architecture
```mermaid
flowchart LR
 A[CSV and JSON] --> B[Azure Blob Storage]
 B --> C[Snowflake External Stage]
 C --> D[Bronze]
 D --> E[Silver]
 E --> F[Gold]
 F --> G[Power BI]
```

## Technology stack
| Technology | Role |
|---|---|
| Azure Blob Storage | Source data landing zone |
| Snowflake | Storage, compute and SQL ELT |
| VARIANT | Semi-structured JSON ingestion |
| Streams and Tasks | Change tracking and scheduled refresh demonstration |
| Power BI | Reporting documented in original report |

## Implementation
- Bronze: CSV ingestion and JSON ingestion into VARIANT columns using COPY INTO.
- Silver: deduplication, non-null identifier filtering and typed JSON field extraction.
- Gold: SOC KPIs, threat summaries, failed login analysis, device risk and department-level threat analysis.
- Automation: a stream on the Silver threat table and a five-minute task that rebuilds the Gold threat summary. The task does not consume the stream; incremental processing is not implemented by that task.

## Datasets
| File | Records |
|---|---:|
| employees.csv | 150 |
| devices.csv | 220 |
| login_activity.csv | 2500 |
| network_firewall_logs.json | 1800 |
| threat_events.json | 800 |

The original report describes these datasets as simulated. Example email addresses, IP addresses and domains are illustrative, not verified indicators of compromise. Do not contact or block them based on this project.

## Repository structure
- `sql/`: seven original SQL scripts with Azure identifiers replaced by placeholders.
- `datasets/`: original simulated datasets, unchanged.
- `documentation/`: text-only project summary.

## Getting started
1. Use a dedicated Snowflake sandbox account and Azure storage container. Review privileges and costs before running scripts.
2. Upload the datasets to the container.
3. Replace `<your-tenant-id>` and `<your-storage-account>` locally in scripts 02 and 03. Configure Azure consent and storage permissions for the integration.
4. Run scripts 01 through 06 in order. These scripts use CREATE OR REPLACE, which can overwrite existing objects; use an isolated environment.
5. Run script 07 if scheduled refresh is desired. Suspend the task when finished to avoid ongoing compute costs.

## Scope and limitations
The SQL has not been executed as part of packaging. Power BI files are not included in the source archive. The original screenshot-based report is retained separately, not published here. Dataset redistribution permission must be confirmed before public release.

## Author
Kriti Komati — Data Engineering Bootcamp Project

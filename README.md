# Data Platform Proof of Concept

This repository provides a minimal ingestion-to-vault template for a modern data platform using Snowflake, Snowpipe, dbt staging, and AutomatedDV-based raw vault modeling.

## Implemented Scope

- **Snowflake ingestion objects** under `snowflake/`:
  - JSON file format and stage
  - Landing tables: `LANDING_USERS`, `LANDING_POSTS`
  - Entity pipes: `PIPE_INGEST_USERS`, `PIPE_INGEST_POSTS`
- **dbt project** under `dbt/`:
  - `dbt_project.yml` and `profiles.yml.example`
  - Source definitions and staging models (`stg_users`, `stg_posts`)
  - Raw Vault models (`hub_user`, `hub_post`, `link_user_post`, `sat_user`, `sat_post`)
  - Schema tests for key constraints and relationships
- **Metadata-driven onboarding starter** in `metadata/entities.yml`
- **Optional orchestration scaffold** in `orchestration/airflow/dags/data_platform_ingestion_dag.py`

## Architecture

```text
API (JSON)
   ↓
Cloud Storage (GCS)
   ↓
Snowflake Stage
   ↓
Snowpipe Pipes
   ↓
Landing Tables (VARIANT)
   ↓
dbt Staging Models
   ↓
AutomatedDV (Raw Vault)
```

## Naming Conventions

- **Database**: `PLATFORM_DB`
- **Schemas**: `INGESTION`, `LANDING`, `STAGING`, `DV_RAW`, `METADATA`
- **Pipes**: `PIPE_INGEST_<ENTITY>`
- **Landing tables**: `LANDING_<ENTITY>`

## Next Steps

1. Create external stage integration and notifications for auto-ingest.
2. Configure `profiles.yml` from `profiles.yml.example`.
3. Run Snowflake SQL scripts in order:
   - `01_file_formats_and_stage.sql`
   - `02_landing_tables.sql`
   - `03_pipes.sql`
4. Run dbt workflow:
   - `dbt deps`
   - `dbt build`

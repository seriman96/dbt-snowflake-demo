# DBT Snowflake Demo – End-to-End Data Transformation Project

## 1. Project Overview

This project demonstrates an end-to-end data transformation workflow using **dbt (Data Build Tool) and Snowflake**.

The objective was to understand how dbt works in a modern data warehouse environment, from source data ingestion and transformation to testing, snapshots, orchestration, and deployment.

The project was developed using dbt Cloud Studio and Snowflake, with GitHub used for version control.

## 2. Technology Stack

| Technology | Purpose |
|---|---|
| dbt Cloud | Data transformation and orchestration |
| Snowflake | Cloud data warehouse |
| SQL | Data querying and transformation |
| Jinja | Dynamic SQL generation |
| YAML | Source and model configurations |
| GitHub | Version control and project backup |
| CSV | Seed data and data exports |

## 3. Project Architecture

The project follows a typical dbt transformation architecture:

```text
             Source Data
                  |
                  v
              Snowflake
                  |
                  v
             dbt Sources
                  |
                  v
          Staging Models
                  |
                  v
           Intermediate
             Models
                  |
                  v
             Mart Models
                  |
                  v
          Data Tests / QA
                  |
                  v
          Final Snowflake
             Tables
```

## 4. Implemented dbt Concepts

The following dbt functionalities were explored and implemented:

### Models and Materializations
- Creating SQL models.
- Model dependencies using `ref()`.
- Source references using `source()`.
- Table materialization.
- View materialization.
- Incremental materialization.
- Ephemeral materialization.
- Model configurations using YAML and `dbt_project.yml`.

### Seeds
- Loading CSV files into Snowflake.
- Configuring seed files.
- Referencing seeds using `ref()`.
- Understanding the difference between `dbt seed` and `dbt run`.

### Jinja and Macros
- Using Jinja templating.
- Creating reusable macros.
- Implementing a `discounted_fee` macro.
- Passing model columns as macro arguments.

### Testing
- Generic tests.
- Singular SQL tests.
- `not_null` validation.
- Implementing a business rule to validate discounted amounts.

### Snapshots and Slowly Changing Dimensions (SCD)

Implemented dbt snapshots using the timestamp strategy to track historical changes in customer records.

Snapshot configuration:
- Unique key: `CUSTOMER_ID`
- Strategy: `timestamp`
- Updated timestamp: `UPDATED_AT`
- Target schema: `snapshots`

The project explored two approaches to consuming snapshot data.

**1. SCD Type 2 – Historical Data Preservation**

```sql
with customer as (
    select *
    from {{ ref('customers_snapshot') }}
),
final as (
    select *
    from customer
)
select * from final
```

This approach retrieves all snapshot records, including historical and current customer versions.

When customer information changes, dbt preserves the previous version and creates a new version, allowing historical changes to be tracked.

**2. Current-State Representation – SCD Type 1-like Consumption**

```sql
with customer as (
    select *
    from {{ ref('customers_snapshot') }}
),
final as (
    select *
    from customer
    where DBT_VALID_TO is null
)
select * from final
```

This approach filters the snapshot to return only currently valid customer records.

Historical records remain preserved in the underlying snapshot, but they are excluded from this downstream model.

The underlying dbt snapshot implements SCD Type 2 by maintaining historical records. Filtering with `DBT_VALID_TO IS NULL` provides a current-state representation similar to the reporting outcome of SCD Type 1, without physically overwriting historical records.

This demonstrates how one SCD Type 2 snapshot can support both historical analysis and current-state reporting.

### Hooks
- Implementing pre-hooks and post-hooks.
- Creating reusable audit logging macros.
- Recording model execution start and end timestamps.

### Incremental Models
- Exploring incremental data transformation concepts.
- Working with customer data and incremental model configurations.

### Defer
- Understanding dbt defer.
- Exploring reuse of existing production relations.
- Understanding environment dependencies and state-based deferral.

### Orchestration
- Configuring dbt Cloud deployment environments.
- Creating orchestration jobs.
- Configuring Snowflake connections.
- Running dbt seeds, models, and tests through jobs.

## 5. Data Sources

The project used multiple Snowflake source schemas.

| Source | Database | Schema |
|---|---|---|
| TPCH | DBT_LEARNING | DBT_DEV |
| HELLO | DBT_LEARNING | DBT_SRC_FILES_DATA |
| DBTPCH | DBT_LEARNING | DBT_DEV |

Examples of source tables include:

- SEED_ORDERS
- SEED_REF_ORDERS
- LINEITEM
- ORDERS
- DIM_CUSTOMER
- DIM_DATE
- DIM_PRODUCT
- DIM_STORE
- SALES_ORDERS
- V_INCR_CUSTOMER

## 6. Important Project Models and Files

Some of the main models and supporting files developed include:

- `stg_orders.sql`
- `lineitem.sql`
- `order_items.sql`
- `seed_ref_orders.sql`
- `dbt_defer.sql`
- `discounted_amount.sql` (macro)
- `o_generic_test.yml`
- `assert_disc_is_reasonable.sql`
- Customer snapshot SQL files
- Source configuration YAML files

## 7. Running the Project

The following commands are useful when working with the project locally.

Install dependencies:

```bash
dbt deps
```

Load CSV seeds:

```bash
dbt seed
```

Run models:

```bash
dbt run
```

Run tests:

```bash
dbt test
```

Run a specific model:

```bash
dbt run --select order_items
```

Run a specific seed:

```bash
dbt seed --select SEED_ORDERS
```

Run a snapshot:

```bash
dbt snapshot
```

Execute the complete workflow:

```bash
dbt build
```

## 8. Snowflake Data Backup

The Snowflake data used during the project was exported to preserve the work beyond the dbt Cloud subscription period.

The exported data should be maintained separately from the dbt source code, with the original database and schema information documented.

**Important:** Never commit Snowflake passwords, private keys, authentication tokens, or other credentials to GitHub.

## 9. Version Control

GitHub repository:

https://github.com/seriman96/dbt-snowflake-demo

The repository serves as the permanent version-controlled backup of the dbt project.

## 10. Key Learning Outcomes

By completing this project, I gained practical experience in:

- Building data transformation pipelines using dbt.
- Connecting dbt to Snowflake.
- Organizing models into transformation layers.
- Managing dependencies between models.
- Implementing reusable SQL logic using macros.
- Validating data quality using tests.
- Tracking historical changes using snapshots.
- Implementing audit logging using hooks.
- Understanding incremental processing.
- Exploring dbt defer and deployment environments.
- Orchestrating dbt workflows.
- Managing code through GitHub.

## 11. Future Improvements

Potential enhancements include:

- Implementing a complete production-style medallion architecture.
- Adding more comprehensive data quality tests.
- Improving incremental loading strategies.
- Implementing automated CI/CD workflows.
- Adding dbt documentation and lineage visualizations.
- Integrating reporting tools such as Power BI.
- Implementing more advanced Snowflake performance optimizations.

---

**Project Status:** Core learning and implementation completed. Source code committed to GitHub and Snowflake data exports preserved.

**Repository:** DBT Snowflake Demo  
**Warehouse:** Snowflake  
**Transformation Framework:** dbt

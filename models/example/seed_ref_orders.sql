select * from {{ ref("SEED_ORDERS") }}

-- here we need to use dbt seed -s seed_ref_orders.sql to loads CSV into Snowflake
-- then dbt run --s seed_ref_orders.sql
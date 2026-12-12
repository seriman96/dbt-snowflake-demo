/*
{{ config(
    materialized='table',
    pre_hook= [
        "INSERT INTO DBT_LEARNING.DBT_SCHEMA.AUDIT_TABLE (MODEL_NAME, RUN_TYPE,RUN_TIMESTAMP) VALUES ('{{ this.identifier  }}', 'start', current_timestamp() )"
    ],
    post_hook= [
        "INSERT INTO DBT_LEARNING.DBT_SCHEMA.AUDIT_TABLE (MODEL_NAME, RUN_TYPE,RUN_TIMESTAMP) VALUES ('{{ this.identifier  }}', 'end', current_timestamp() )"
    ]
) }}
*/
-- Below we used hook with macro(which simply a function in dbt) 
{{ config(
    materialized='table',
    pre_hook= "{{ log_start_time(this.identifier)}}",
    post_hook="{{ log_end_time(this.identifier) }}" 
) }}
select 
    ORDER_SK as order_key,
    CUSTOMER_SK as customer_key,
    ORDER_STATUS as status_code,
    ORDER_AMOUNT as total_price,
    ORDER_DATE as order_date
from {{ source('tpch', 'SEED_ORDERS') }} --DBT_LEARNING.DBT_DEV.SEED_ORDERS

---The file is not part of my recent update meaning it was run as materialized table as defined above.
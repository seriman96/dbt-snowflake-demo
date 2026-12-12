select 
    ORDER_SK as order_key,
    CUSTOMER_SK as customer_key,
    ORDER_STATUS as status_code,
    ORDER_AMOUNT as total_price,
    ORDER_DATE as order_date
from {{ source('tpch', 'SEED_ORDERS') }}

-- here we just compile it, no need to run to get another materialize table or view
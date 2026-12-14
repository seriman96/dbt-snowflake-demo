select 
    order_key as order_k,
    customer_key as customer_k,
    status_code as status_cde,
    total_price as total_prce,
    order_date as order_dte 
from {{source('dbtpch', 'ORDERS')}}
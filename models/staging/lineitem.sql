select 
    order_sk as order_key,
    product_id as part_key,
    line_number as line_nber,
    quantity as qty,
    extended_price as extended_prce,
    discount as  discount_percentage,
    tax as tax_rate
from {{source('dbtpch', 'LINEITEM')}}
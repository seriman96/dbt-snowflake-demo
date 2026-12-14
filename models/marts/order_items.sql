select 
    line_item.part_key,
    line_item.line_nber,
    line_item.extended_prce,
    orders.order_k,
    orders.customer_k,
    orders.order_dte,
    {{ discounted_fee('line_item.extended_prce', 'line_item.discount_percentage') }} as item_discount_amount
from 
    {{ref('stg_orders')}} as orders
join 
    {{ref('lineitem')}} as line_item
        on orders.order_k = line_item.order_key
order by 
    orders.order_dte
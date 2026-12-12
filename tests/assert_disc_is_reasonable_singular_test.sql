select 
order_k,
line_nber,
extended_prce,
item_discount_amount
from {{ref ('order_items') }}
where abs(item_discount_amount) > extended_prce
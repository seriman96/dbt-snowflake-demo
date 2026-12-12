--reference customers_snapshot snapshot file
with customer as (
    select * from {{ ref('customers_snapshot') }}
),
final as (
    --select * from customer --leaving like this will fall on SCD_TYPE2 created by ref customers_snapshot no overiding, or it's keeping or appending table with it old record  
    select * from customer where DBT_VALID_TO is null -- will give SCD_TYPE1 overriding, no keeping old record
)
select * from final
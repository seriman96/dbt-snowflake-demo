{{ config(
    materialized="table",
    cluster_by=['ORDER_DATE']
) }}

--ctas(create-table-as-select) statement create new physical table and populate it with the result of a select query in a single cmd.
-- cte(common table expression) in sql is a temporary, named result set that you define within a single query using the WITH keyword. 
-- It acts like a virtual table that exists only while that specific query runs, helping break down complex logic into readable, modular steps
-- dbt Defer: A technique that allows your development environment to reuse existing production models instead of rebuilding every upstream model locally.
-- Demonstrating dbt defer
with orders as (
    select * from {{ source('tpch', 'SEED_ORDERS') }}
),
lineitem as (
    select * from {{ source('tpch', 'LINEITEM') }}
),
final as ( ---o.*, l.* bcs of duplicate column issue we replace it with below
    select 
        o.ORDER_SK,
        o.ORDER_ID,
        o.CUSTOMER_SK,
        o.ORDER_DATE,
        o.ORDER_AMOUNT,
        o.ORDER_STATUS,
        o.STORE_ID,

        l.PRODUCT_ID,
        l.LINE_NUMBER,
        l.QUANTITY,
        l.EXTENDED_PRICE,
        l.DISCOUNT,
        l.TAX
    from orders o 
    join lineitem l on o.ORDER_SK = l.ORDER_SK
) 
select * from final

--Here to run our dbt defer sample, we change the env mode to PROD simply dbt default behavior mode
-- to make the return result as view using example folder here which is configured as materialize table in yml file, we use config for that like below.
{{ config(materialized='view')}}

with stg_customers AS (
    SELECT 
        CUSTOMER_ID,
        CONCAT(FIRST_NAME, ' ', LAST_NAME) as customer_name,
        EMAIL as email_address,
        PHONE as home_phone
    FROM DBT_LEARNING.DBT_SRC_FILES_DATA.DIM_CUSTOMER    

)

select * from stg_customers
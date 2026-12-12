with stg_customers AS (
    SELECT 
        CUSTOMER_ID,
        CONCAT(FIRST_NAME, ' ', LAST_NAME) as customer_name,
        EMAIL as email_address,
        PHONE as home_phone
    FROM {{ source('HELLO', 'DIM_CUSTOMER') }} 

)

select * from stg_customers
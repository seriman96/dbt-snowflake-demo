
{{
    config(
        materialized='incremental',
        unique_key='CUSTOMER_ID'
    )
}}

SELECT *
FROM DBT_LEARNING.DBT_SRC_FILES_DATA.DIM_CUSTOMER

{% if is_incremental() %}

WHERE UPDATED_AT >= (
    SELECT COALESCE(MAX(UPDATED_AT), '1900-01-01'::TIMESTAMP_NTZ)
    FROM {{ this }}
)

{% endif %}

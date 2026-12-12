{{ config(materialized='ephemeral')}}

SELECT * FROM DBT_LEARNING.DBT_SRC_FILES_DATA.DIM_CUSTOMER

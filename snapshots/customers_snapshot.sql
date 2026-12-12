-- {% %} called code template
{% snapshot customers_snapshot %}
{{ 
    config(
        target_schema='snapshots',
        unique_key='CUSTOMER_ID',
        strategy='timestamp',
        updated_at='UPDATED_AT'
    )
}} 

select * from {{source('HELLO', 'DIM_CUSTOMER')}}

{% endsnapshot %}

--We use this dbt snapshot -s selected_file.sql to run a snapshot
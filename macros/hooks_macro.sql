{% macro log_start_time(model_ref)%}
INSERT INTO DBT_LEARNING.DBT_SCHEMA.AUDIT_TABLE (MODEL_NAME, RUN_TYPE,RUN_TIMESTAMP) VALUES ('{{ model_ref  }}', 'start', current_timestamp() )
{%endmacro%}

{% macro log_end_time(model_ref)%}
INSERT INTO DBT_LEARNING.DBT_SCHEMA.AUDIT_TABLE (MODEL_NAME, RUN_TYPE,RUN_TIMESTAMP) VALUES ('{{ model_ref  }}', 'end', current_timestamp() )
{%endmacro%}

--used in orders.sql file in models/staging/
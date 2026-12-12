-- dbt tests: we've 2 generic and singular test, generic test for 
-- data schema checking(unique, not null constraint, accepted  values, relationships)
-- singular test are more of custom tests, which we create under the test folder
-- to dbt tests, we type in console, dbt test but to run a model, we pass
-- dbt run -s model_name.sql -> to run that specific file, otherwise
-- dbt run model_name.sql -> to run with all remaining model file
select * from {{ ref("STG_ORDERS") }}
where UNIT_PRICE < 0 AND SHIPPING_COST < 0
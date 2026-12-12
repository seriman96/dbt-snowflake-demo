{% macro discounted_fee(extended_prce, discount_percentage, scale=2)%}
(-1 * {{extended_prce}} * {{discount_percentage}})::decimal(16, {{scale}})
{% endmacro %}
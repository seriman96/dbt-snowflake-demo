-- define variable 
{% set pay = ["bank_transfer", "credit_card","gifts"] %}

select 
    A, 
    {% for py in pay %}
    case when py = '{{py}}' then amount end as {{py}}_amount
        {% if not loop.last %}, {% endif %}
    {% endfor %} 
    from Hello
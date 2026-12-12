select 
*,
{{ get_date_part('SIGNUP_DATE') }}
from {{source('HELLO', 'DIM_CUSTOMER')}};
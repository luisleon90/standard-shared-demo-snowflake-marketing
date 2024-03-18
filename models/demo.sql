select 
* 
from {{ ref('analytics', 'dim_customers', v=1) }} customers 
left join {{ ref('analytics', 'fct_order_items') }} order_items on customers.customer_key = order_items.customer_key

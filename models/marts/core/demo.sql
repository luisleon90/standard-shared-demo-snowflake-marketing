select * from {{ ref('acme_sales', 'dim_customers', v=1) }}
where region ILIKE 'europe'
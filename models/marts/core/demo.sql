 {{
    config(
        materialized='table'
    )
 }}
 select * from {{ ref('acme_sales','dim_customers',v=1) }}
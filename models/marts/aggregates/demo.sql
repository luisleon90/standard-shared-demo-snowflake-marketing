{{
    config(
        materialized='table'
    )
}}

select * from {{ ref('acme_sales', 'dim_customers') }}
where region ILIKE 'europe'
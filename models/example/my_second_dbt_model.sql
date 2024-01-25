{{
    config(
        materialized='table'
    )
}}

with source_data as (
    select *
    from {{ ref('my_first_dbt_model') }}
    
    where id = 1

)

, transformed_data as (

    select 
        *
        ,'Hey UBS team' as my_new_columns
    from source_data
            
)

select *
from transformed_data

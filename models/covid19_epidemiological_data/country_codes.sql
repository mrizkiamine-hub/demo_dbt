{{ config(materialized='view') }}

select
    country_code as country_code,
    country_name
from {{ ref('data') }}

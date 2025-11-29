{{ config(materialized='view') }}

select
    country_code,
    country_name
from {{ ref('data') }}

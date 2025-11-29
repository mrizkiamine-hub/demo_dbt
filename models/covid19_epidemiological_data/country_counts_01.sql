{%- set countries = ["France", "Spain", "Germany"] -%}

select
{%- for country in countries %}
    count(case when COUNTRY_NAME = '{{ country }}' then COUNTRY_NAME end) as {{ country }}_amount
    {%- if not loop.last %},{% endif -%}
{%- endfor %}
from {{ ref('covid_demographics_enriched') }}


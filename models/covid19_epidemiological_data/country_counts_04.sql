select
{%- for country in var('countries') %}
    {%- if ' ' not in country %}
        count(case when COUNTRY_NAME = '{{ country }}' then COUNTRY_NAME end) as {{ country }}_amount
    {%- else %}
        {% set country_underscore = country.replace(' ', '_') -%}
        count(case when COUNTRY_NAME = '{{ country }}' then COUNTRY_NAME end) as {{ country_underscore }}_amount
    {%- endif -%}
    {%- if not loop.last %},{% endif -%}
{%- endfor %}
from {{ ref('covid_demographics_enriched') }}




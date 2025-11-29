with demographics as (
    select * from {{ source('COVID19_Epidemiological_Data', 'DEMOGRAPHICS') }}
),
country_codes as (
    select * from {{ ref('country_codes') }}
),
final as (
    select
        demographics.total_population,
        country_codes.country_name
    from demographics
    left join country_codes
        on country_codes.country_code = demographics.ISO3166_1
)
select * from final
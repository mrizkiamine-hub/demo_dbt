{{ config(materialized = 'table', schema = 'STAR_SCHEMA',tags = ['star_schema']) }}

with source as (
    select
        GenreId,
        Name
    from {{ source('music_raw', 'GENRE') }}
),

final as (
    select
        GenreId as GENRE_ID,
        Name    as NAME
    from source
)

select *
from final
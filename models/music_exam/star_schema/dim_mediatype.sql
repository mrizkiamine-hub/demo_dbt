{{ config(materialized = 'table', schema = 'STAR_SCHEMA',tags = ['star_schema']) }}

with source as (
    select
        MediaTypeId,
        Name
    from {{ source('music_raw', 'MEDIATYPE') }}
),

final as (
    select
        MediaTypeId as MEDIA_TYPE_ID,
        Name        as MEDIA_NAME
    from source
)

select *
from final
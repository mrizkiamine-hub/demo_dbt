{{ config(materialized = 'view', schema = 'STAR_SCHEMA', tags = ['exam_queries']) }}

with src as (
    select
        ARTIST_NAME,
        ALBUM_ID
    from {{ ref('dim_album') }}
),

agg as (
    select
        ARTIST_NAME,
        count(*) as ALBUM_NUMBER
    from src
    group by ARTIST_NAME
),

final as (
    select
        ARTIST_NAME,
        ALBUM_NUMBER
    from agg
    order by ALBUM_NUMBER desc
)

select *
from final

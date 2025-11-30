{{ config(materialized = 'view', schema = 'STAR_SCHEMA', tags = ['exam_queries']) }}


with src_track as (
    select
        TRACK_NAME,
        ALBUM_ID
    from {{ ref('fact_track') }}
),

src_album as (
    select
        ALBUM_ID,
        PRODUCTION_YEAR
    from {{ ref('dim_album') }}
),

joined as (
    select
        t.TRACK_NAME,
        a.PRODUCTION_YEAR
    from src_track t
    left join src_album a
        using (ALBUM_ID)
),

final as (
    select
        TRACK_NAME,
        PRODUCTION_YEAR
    from joined
    where PRODUCTION_YEAR in (2000, 2002)
)

select *
from final

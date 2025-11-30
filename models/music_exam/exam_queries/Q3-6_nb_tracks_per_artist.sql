{{ config(materialized = 'view', schema = 'STAR_SCHEMA', tags = ['exam_queries']) }}

with src_track as (
    select
        TRACK_ID,
        ALBUM_ID
    from {{ ref('fact_track') }}
),

src_album as (
    select
        ALBUM_ID,
        ARTIST_NAME
    from {{ ref('dim_album') }}
),

joined as (
    select
        a.ARTIST_NAME,
        t.TRACK_ID
    from src_track t
    left join src_album a
        using (ALBUM_ID)
),

agg as (
    select
        ARTIST_NAME,
        count(TRACK_ID) as TRACKS_NUMBER
    from joined
    group by ARTIST_NAME
),

final as (
    select
        ARTIST_NAME,
        TRACKS_NUMBER
    from agg
    order by TRACKS_NUMBER desc
)

select *
from final

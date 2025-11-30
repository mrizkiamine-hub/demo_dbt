{{ config(materialized = 'view', schema = 'STAR_SCHEMA', tags = ['exam_queries']) }}

with src_track as (
    select
        TRACK_ID,
        MILLISECONDS
    from {{ ref('fact_track') }}
),

src_playlist as (
    select
        PLAYLIST_NAME,
        TRACK_ID
    from {{ ref('dim_playlist') }}
),

joined as (
    select
        p.PLAYLIST_NAME
    from src_track t
    left join src_playlist p
        using (TRACK_ID)
    where t.MILLISECONDS > 240000  -- 4 min
),

final as (
    select distinct
        PLAYLIST_NAME
    from joined
    order by PLAYLIST_NAME desc
)

select *
from final

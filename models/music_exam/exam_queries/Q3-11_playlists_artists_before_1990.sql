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
        BIRTH_YEAR
    from {{ ref('dim_album') }}
),

src_playlist as (
    select
        PLAYLIST_NAME,
        TRACK_ID
    from {{ ref('dim_playlist') }}
),

joined as (
    select
        p.PLAYLIST_NAME,
        a.BIRTH_YEAR
    from src_track t
    left join src_album a
        using (ALBUM_ID)
    left join src_playlist p
        using (TRACK_ID)
),

final as (
    select distinct
        PLAYLIST_NAME
    from joined
    where BIRTH_YEAR < 1990
    order by PLAYLIST_NAME desc
)

select *
from final

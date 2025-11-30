{{ config(materialized = 'view', schema = 'STAR_SCHEMA', tags = ['exam_queries']) }}

with src_track as (
    select
        TRACK_ID,
        TRACK_NAME,
        GENRE_ID,
        ALBUM_ID
    from {{ ref('fact_track') }}
),

src_album as (
    select
        ALBUM_ID,
        COUNTRY
    from {{ ref('dim_album') }}
),

src_genre as (
    select
        GENRE_ID,
        NAME
    from {{ ref('dim_genre') }}
),

joined as (
    select
        t.TRACK_ID,
        t.TRACK_NAME,
        g.NAME    as GENRE_NAME,
        a.COUNTRY as ARTIST_COUNTRY
    from src_track t
    left join src_album a
        using (ALBUM_ID)
    left join src_genre g
        using (GENRE_ID)
),

final as (
    select
        TRACK_ID,
        TRACK_NAME,
        GENRE_NAME,
        ARTIST_COUNTRY
    from joined
    where GENRE_NAME = 'Rock'
      and upper(ARTIST_COUNTRY) = 'FRANCE'
    order by TRACK_NAME
)

select *
from final

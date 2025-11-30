{{ config(materialized = 'view', schema = 'STAR_SCHEMA', tags = ['exam_queries']) }}

with src_track as (
    select
        TRACK_NAME,
        COMPOSER,
        GENRE_ID
    from {{ ref('fact_track') }}
),

src_genre as (
    select
        GENRE_ID,
        NAME
    from {{ ref('dim_genre') }}
),

joined as (
    select
        t.TRACK_NAME,
        t.COMPOSER,
        g.NAME as GENRE_NAME
    from src_track t
    left join src_genre g
        using (GENRE_ID)
),

final as (
    select
        TRACK_NAME,
        COMPOSER,
        GENRE_NAME
    from joined
    where GENRE_NAME in ('Rock', 'Jazz')
)

select *
from final

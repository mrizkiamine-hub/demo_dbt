{{ config(materialized = 'view', schema = 'STAR_SCHEMA', tags = ['exam_queries']) }}

with src_track as (
    select
        GENRE_ID,
        ALBUM_ID
    from {{ ref('fact_track') }}
),

src_album as (
    select
        ALBUM_ID,
        PRODUCTION_YEAR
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
        g.NAME as GENRE_NAME,
        t.GENRE_ID
    from src_track t
    left join src_album a
        using (ALBUM_ID)
    left join src_genre g
        using (GENRE_ID)
    where a.PRODUCTION_YEAR between 2000 and 2009
),

agg as (
    select
        GENRE_NAME,
        count(*) as TOTAL
    from joined
    group by GENRE_NAME
),

final as (
    select
        GENRE_NAME,
        TOTAL
    from agg
    order by TOTAL desc
    limit 1
)

select *
from final

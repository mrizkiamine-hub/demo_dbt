{{ config(materialized = 'view', schema = 'STAR_SCHEMA', tags = ['exam_queries']) }}

with src_track as (
    select
        ALBUM_ID,
        MILLISECONDS
    from {{ ref('fact_track') }}
),

src_album as (
    select
        ALBUM_ID,
        ALBUM_TITLE
    from {{ ref('dim_album') }}
),

agg as (
    select
        a.ALBUM_TITLE,
        sum(t.MILLISECONDS) as ALBUM_DURATION_MS
    from src_track t
    left join src_album a
        using (ALBUM_ID)
    group by
        a.ALBUM_TITLE
),

final as (
    select
        ALBUM_TITLE,
        ALBUM_DURATION_MS
    from agg
    order by ALBUM_DURATION_MS desc
    limit 10
)

select *
from final

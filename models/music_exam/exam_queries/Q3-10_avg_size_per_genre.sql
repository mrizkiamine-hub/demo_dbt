{{ config(materialized = 'view', schema = 'STAR_SCHEMA', tags = ['exam_queries']) }}

with src_track as (
    select
        GENRE_ID,
        BYTES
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
        g.NAME as GENRE_NAME,
        t.BYTES
    from src_track t
    left join src_genre g
        using (GENRE_ID)
),

agg as (
    select
        GENRE_NAME,
        round(avg(BYTES), 2) as AVG_SIZE
    from joined
    group by GENRE_NAME
),

final as (
    select
        GENRE_NAME,
        AVG_SIZE
    from agg
    order by AVG_SIZE desc
)

select *
from final

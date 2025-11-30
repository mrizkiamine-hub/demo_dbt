{{ config(materialized = 'view', schema = 'STAR_SCHEMA', tags = ['exam_queries']) }}

with src as (
    select
        ALBUM_TITLE,
        CD_QTY
    from {{ ref('dim_album') }}
),

final as (
    select
        ALBUM_TITLE,
        CD_QTY
    from src
    where CD_QTY > 1
)

select *
from final

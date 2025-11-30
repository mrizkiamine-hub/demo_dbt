{{ config(materialized = 'table', schema = 'STAR_SCHEMA',tags = ['star_schema']) }}

with source as (
    select
        TrackId,
        Name,
        MediaTypeId,
        GenreId,
        AlbumId,
        Composer,
        Milliseconds,
        Bytes,
        UnitPrice
    from {{ source('music_raw', 'TRACK') }}
),

final as (
    select
        TrackId      as TRACK_ID,
        Name         as TRACK_NAME,
        MediaTypeId  as MEDIA_TYPE_ID,
        GenreId      as GENRE_ID,
        AlbumId      as ALBUM_ID,
        Composer     as COMPOSER,
        Milliseconds as MILLISECONDS,
        Bytes        as BYTES,
        UnitPrice    as UNITPRICE
    from source
)

select *
from final
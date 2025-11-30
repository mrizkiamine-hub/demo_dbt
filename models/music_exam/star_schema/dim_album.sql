{{ config(materialized = 'table', schema = 'STAR_SCHEMA',tags = ['star_schema']) }}

with src_album as (
    select
        AlbumId,
        Title,
        Prod_year,
        Cd_year,
        ArtistId
    from {{ source('music_raw', 'ALBUM') }}
),

src_artist as (
    select
        ArtistId,
        Name      as ARTIST_NAME,
        Birthyear,
        Country
    from {{ source('music_raw', 'ARTIST') }}
),

joined as (
    select
        al.AlbumId   as ALBUM_ID,
        al.Title     as ALBUM_TITLE,
        al.Prod_year as PRODUCTION_YEAR,
        al.Cd_year   as CD_QTY,
        ar.ARTIST_NAME,
        ar.Birthyear as BIRTH_YEAR,
        ar.Country   as COUNTRY
    from src_album as al
    left join src_artist as ar
        using (ArtistId)
),

final as (
    select *
    from joined
)

select *
from final
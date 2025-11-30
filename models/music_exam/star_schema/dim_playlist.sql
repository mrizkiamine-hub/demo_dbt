{{ config(materialized = 'table', schema = 'STAR_SCHEMA',tags = ['star_schema']) }}

with src_playlist as (
    select
        PlaylistId,
        Name as PLAYLIST_NAME
    from {{ source('music_raw', 'PLAYLIST') }}
),

src_playlisttrack as (
    select
        PlaylistId,
        TrackId
    from {{ source('music_raw', 'PLAYLISTTRACK') }}
),

joined as (
    select
        pt.PlaylistId     as PLAYLIST_ID,
        p.PLAYLIST_NAME   as PLAYLIST_NAME,
        pt.TrackId        as TRACK_ID
    from src_playlisttrack as pt
    join src_playlist as p
        using (PlaylistId)
),

final as (
    select *
    from joined
)

select *
from final
USE SpotifyDW;
GO

CREATE VIEW dbo.vwTrackSummary
AS
SELECT
    ft.TrackID,
    ft.TrackName,
    ar.ArtistName,
    al.AlbumName,
    g.GenreName,
    ft.Popularity,
    ft.DurationMinutes,
    ft.Explicit,
    ft.Danceability,
    ft.Energy,
    ft.Tempo
FROM dbo.FactTrack ft
INNER JOIN dbo.DimArtist ar
    ON ft.ArtistKey = ar.ArtistKey
INNER JOIN dbo.DimAlbum al
    ON ft.AlbumKey = al.AlbumKey
INNER JOIN dbo.DimGenre g
    ON ft.GenreKey = g.GenreKey;
GO
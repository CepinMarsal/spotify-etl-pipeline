USE SpotifyDW;
GO

SELECT COUNT(*) AS TotalArtists
FROM dbo.DimArtist;
GO

SELECT COUNT(*) AS TotalAlbums
FROM dbo.DimAlbum;
GO

SELECT COUNT(*) AS TotalGenres
FROM dbo.DimGenre;
GO

SELECT COUNT(*) AS TotalTracks
FROM dbo.FactTrack;
GO

SELECT TOP (10)
    *
FROM dbo.vwTrackSummary;
GO
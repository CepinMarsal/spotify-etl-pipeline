USE SpotifyDW;
GO

CREATE INDEX IX_FactTrack_Artist
ON dbo.FactTrack (ArtistKey);
GO

CREATE INDEX IX_FactTrack_Album
ON dbo.FactTrack (AlbumKey);
GO

CREATE INDEX IX_FactTrack_Genre
ON dbo.FactTrack (GenreKey);
GO

CREATE INDEX IX_FactTrack_Date
ON dbo.FactTrack (DateKey);
GO

CREATE INDEX IX_FactTrack_Popularity
ON dbo.FactTrack (Popularity);
GO
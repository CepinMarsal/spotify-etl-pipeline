USE SpotifyDW;
GO

CREATE TABLE dbo.StgTrack
(
    TrackID NVARCHAR(100),
    TrackName NVARCHAR(255),
    Artists NVARCHAR(255),
    AlbumName NVARCHAR(255),
    TrackGenre NVARCHAR(100),

    Popularity INT,
    DurationMS INT,
    DurationMinutes DECIMAL(8,2),

    Explicit BIT,

    Danceability DECIMAL(8,4),
    Energy DECIMAL(8,4),
    [Key] TINYINT,
    Loudness DECIMAL(8,4),
    Mode BIT,
    Speechiness DECIMAL(8,4),
    Acousticness DECIMAL(8,4),
    Instrumentalness DECIMAL(8,4),
    Liveness DECIMAL(8,4),
    Valence DECIMAL(8,4),
    Tempo DECIMAL(8,2),
    TimeSignature TINYINT
);
GO
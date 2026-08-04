CREATE TABLE dbo.DimArtist(
    ArtistKey INT IDENTITY(1,1) PRIMARY KEY,
    ArtistName NVARCHAR(255) NOT NULL UNIQUE
);
GO

CREATE TABLE dbo.DimAlbum(
    AlbumKey INT IDENTITY(1,1) PRIMARY KEY,
    AlbumName NVARCHAR(255) NOT NULL
);
GO

CREATE TABLE dbo.DimGenre(
    GenreKey INT IDENTITY(1,1) PRIMARY KEY,
    GenreName NVARCHAR(100) NOT NULL UNIQUE
);
GO

CREATE TABLE dbo.DimDate(
    DateKey INT PRIMARY KEY,
    FullDate DATE NOT NULL,
    DayNumber TINYINT,
    MonthNumber TINYINT,
    MonthName NVARCHAR(20),
    QuarterNumber TINYINT,
    YearNumber SMALLINT
);
GO

CREATE TABLE dbo.FactTrack(
    TrackKey INT IDENTITY(1,1) PRIMARY KEY,
    TrackID NVARCHAR(100) NOT NULL,
    TrackName NVARCHAR(255) NOT NULL,
    ArtistKey INT NOT NULL,
    AlbumKey INT NOT NULL,
    GenreKey INT NOT NULL,
    DateKey INT NOT NULL,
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
    TimeSignature TINYINT,
    PopularityLevel NVARCHAR(20),
    EnergyLevel NVARCHAR(20),
    TempoCategory NVARCHAR(20),
    LoudnessLevel NVARCHAR(20),
    ExplicitLabel NVARCHAR(20),

    CONSTRAINT FK_FactTrack_Artist
        FOREIGN KEY (ArtistKey)
        REFERENCES dbo.DimArtist(ArtistKey),

    CONSTRAINT FK_FactTrack_Album
        FOREIGN KEY (AlbumKey)
        REFERENCES dbo.DimAlbum(AlbumKey),

    CONSTRAINT FK_FactTrack_Genre
        FOREIGN KEY (GenreKey)
        REFERENCES dbo.DimGenre(GenreKey),

    CONSTRAINT FK_FactTrack_Date
        FOREIGN KEY (DateKey)
        REFERENCES dbo.DimDate(DateKey)
);
GO
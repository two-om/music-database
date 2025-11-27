CREATE TABLE genres (
    genre_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE
);

CREATE TABLE artists (
    artist_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL
);

CREATE TABLE albums (
    album_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    release_year INTEGER NOT NULL
);

CREATE TABLE tracks (
    track_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    duration INTEGER NOT NULL,
    album_id INTEGER NOT NULL
);

CREATE TABLE compilations (
    compilation_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    release_year INTEGER NOT NULL
);

CREATE TABLE artist_genres (
    artist_genre_id SERIAL PRIMARY KEY,
    artist_id INTEGER NOT NULL,
    genre_id INTEGER NOT NULL
);

CREATE TABLE album_artists (
    album_artist_id SERIAL PRIMARY KEY,
    album_id INTEGER NOT NULL,
    artist_id INTEGER NOT NULL
);

CREATE TABLE compilation_tracks (
    comp_track_id SERIAL PRIMARY KEY,
    compilation_id INTEGER NOT NULL,
    track_id INTEGER NOT NULL
);

ALTER TABLE tracks
ADD CONSTRAINT fk_tracks_album
FOREIGN KEY (album_id) REFERENCES albums(album_id);

ALTER TABLE artist_genres
ADD CONSTRAINT fk_artist_genres_artist
FOREIGN KEY (artist_id) REFERENCES artists(artist_id);

ALTER TABLE artist_genres
ADD CONSTRAINT fk_artist_genres_genre
FOREIGN KEY (genre_id) REFERENCES genres(genre_id);

ALTER TABLE album_artists
ADD CONSTRAINT fk_album_artists_album
FOREIGN KEY (album_id) REFERENCES albums(album_id);

ALTER TABLE album_artists
ADD CONSTRAINT fk_album_artists_artist
FOREIGN KEY (artist_id) REFERENCES artists(artist_id);

ALTER TABLE compilation_tracks
ADD CONSTRAINT fk_comp_tracks_compilation
FOREIGN KEY (compilation_id) REFERENCES compilations(compilation_id);

ALTER TABLE compilation_tracks
ADD CONSTRAINT fk_comp_tracks_track
FOREIGN KEY (track_id) REFERENCES tracks(track_id);
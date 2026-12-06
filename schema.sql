-- Movie Database Schema (SQLite)
PRAGMA foreign_keys = ON;

CREATE TABLE directors (
    director_id INTEGER PRIMARY KEY AUTOINCREMENT,
    first_name  TEXT NOT NULL,
    last_name   TEXT NOT NULL,
    birth_year  INTEGER
);

CREATE TABLE movies (
    movie_id        INTEGER PRIMARY KEY AUTOINCREMENT,
    title           TEXT NOT NULL,
    release_year    INTEGER NOT NULL CHECK (release_year >= 1888),
    runtime_minutes INTEGER CHECK (runtime_minutes > 0),
    mpaa_rating     TEXT CHECK (mpaa_rating IN ('G','PG','PG-13','R','NC-17')),
    director_id     INTEGER NOT NULL,
    FOREIGN KEY (director_id) REFERENCES directors(director_id)
);

CREATE TABLE actors (
    actor_id    INTEGER PRIMARY KEY AUTOINCREMENT,
    first_name  TEXT NOT NULL,
    last_name   TEXT NOT NULL
);

CREATE TABLE genres (
    genre_id    INTEGER PRIMARY KEY AUTOINCREMENT,
    name        TEXT UNIQUE NOT NULL
);

-- Many-to-many: movies <-> actors (with the character played)
CREATE TABLE movie_cast (
    movie_id    INTEGER NOT NULL,
    actor_id    INTEGER NOT NULL,
    character_name TEXT NOT NULL,
    PRIMARY KEY (movie_id, actor_id, character_name),
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id) ON DELETE CASCADE,
    FOREIGN KEY (actor_id) REFERENCES actors(actor_id) ON DELETE CASCADE
);

-- Many-to-many: movies <-> genres
CREATE TABLE movie_genres (
    movie_id    INTEGER NOT NULL,
    genre_id    INTEGER NOT NULL,
    PRIMARY KEY (movie_id, genre_id),
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id) ON DELETE CASCADE,
    FOREIGN KEY (genre_id) REFERENCES genres(genre_id) ON DELETE CASCADE
);

CREATE TABLE users (
    user_id     INTEGER PRIMARY KEY AUTOINCREMENT,
    username    TEXT UNIQUE NOT NULL,
    email       TEXT UNIQUE NOT NULL
);

CREATE TABLE reviews (
    review_id   INTEGER PRIMARY KEY AUTOINCREMENT,
    movie_id    INTEGER NOT NULL,
    user_id     INTEGER NOT NULL,
    rating      INTEGER NOT NULL CHECK (rating BETWEEN 1 AND 5),
    review_text TEXT,
    review_date TEXT NOT NULL DEFAULT (date('now')),
    UNIQUE (movie_id, user_id),  -- one review per user per movie
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id) ON DELETE CASCADE,
    FOREIGN KEY (user_id)  REFERENCES users(user_id)   ON DELETE CASCADE
);

# Movie Database

A relational database for tracking movies, directors, actors, genres, and user reviews.
Built with SQLite for [Course Name] — [Your Name], [Semester].

## Tables
| Table | Purpose |
|---|---|
| `directors` | Directors (one director per movie) |
| `movies` | Movie catalog (title, year, runtime, MPAA rating) |
| `actors` | Actors |
| `genres` | Genre list |
| `movie_cast` | Junction table: movies ↔ actors, with character name |
| `movie_genres` | Junction table: movies ↔ genres |
| `users` | People who write reviews |
| `reviews` | 1–5 star ratings with optional text; one review per user per movie |

## Relationships
- directors → movies: one-to-many
- movies ↔ actors: many-to-many (via `movie_cast`)
- movies ↔ genres: many-to-many (via `movie_genres`)
- movies → reviews and users → reviews: one-to-many

## How to run
```bash
sqlite3 movies.db < schema.sql
sqlite3 movies.db < data.sql
sqlite3 movies.db < queries.sql
```
Or open `movies.db` in [DB Browser for SQLite](https://sqlitebrowser.org/).

## Files
- `schema.sql` – table definitions and constraints
- `data.sql` – sample data (10 movies, 18 actors, 14 reviews)
- `queries.sql` – 7 example queries (joins, aggregates, GROUP BY/HAVING, LEFT JOIN)
- `movies.db` – the ready-to-use database

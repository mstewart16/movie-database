-- 1. All movies with their director, newest first
SELECT m.title, m.release_year, d.first_name || ' ' || d.last_name AS director
FROM movies m
JOIN directors d ON m.director_id = d.director_id
ORDER BY m.release_year DESC;

-- 2. Full cast of a specific movie (Django Unchained)
SELECT a.first_name || ' ' || a.last_name AS actor, mc.character_name
FROM movie_cast mc
JOIN actors a ON mc.actor_id = a.actor_id
JOIN movies m ON mc.movie_id = m.movie_id
WHERE m.title = 'Django Unchained';

-- 3. Average rating and number of reviews per movie (best first)
SELECT m.title, ROUND(AVG(r.rating), 2) AS avg_rating, COUNT(r.review_id) AS num_reviews
FROM movies m
JOIN reviews r ON m.movie_id = r.movie_id
GROUP BY m.movie_id
ORDER BY avg_rating DESC, num_reviews DESC;

-- 4. Number of movies in each genre
SELECT g.name AS genre, COUNT(mg.movie_id) AS num_movies
FROM genres g
LEFT JOIN movie_genres mg ON g.genre_id = mg.genre_id
GROUP BY g.genre_id
ORDER BY num_movies DESC;

-- 5. Actors who appear in more than one movie
SELECT a.first_name || ' ' || a.last_name AS actor, COUNT(DISTINCT mc.movie_id) AS num_movies
FROM actors a
JOIN movie_cast mc ON a.actor_id = mc.actor_id
GROUP BY a.actor_id
HAVING num_movies > 1;

-- 6. Directors ranked by the average rating of their movies
SELECT d.first_name || ' ' || d.last_name AS director, ROUND(AVG(r.rating), 2) AS avg_rating
FROM directors d
JOIN movies m ON d.director_id = m.director_id
JOIN reviews r ON m.movie_id = r.movie_id
GROUP BY d.director_id
ORDER BY avg_rating DESC;

-- 7. Movies that have not been reviewed yet
SELECT m.title
FROM movies m
LEFT JOIN reviews r ON m.movie_id = r.movie_id
WHERE r.review_id IS NULL;

INSERT INTO directors (first_name, last_name, birth_year) VALUES
('Christopher','Nolan',1970),('Quentin','Tarantino',1963),('Greta','Gerwig',1983),
('Steven','Spielberg',1946),('Denis','Villeneuve',1967);

INSERT INTO movies (title, release_year, runtime_minutes, mpaa_rating, director_id) VALUES
('Inception',2010,148,'PG-13',1),
('The Dark Knight',2008,152,'PG-13',1),
('Interstellar',2014,169,'PG-13',1),
('Pulp Fiction',1994,154,'R',2),
('Barbie',2023,114,'PG-13',3),
('Lady Bird',2017,94,'R',3),
('Jurassic Park',1993,127,'PG-13',4),
('Dune',2021,155,'PG-13',5),
('Arrival',2016,116,'PG-13',5),
('Django Unchained',2012,165,'R',2);

INSERT INTO actors (first_name, last_name) VALUES
('Leonardo','DiCaprio'),('Christian','Bale'),('Heath','Ledger'),
('Matthew','McConaughey'),('Anne','Hathaway'),('John','Travolta'),
('Samuel L.','Jackson'),('Uma','Thurman'),('Margot','Robbie'),
('Ryan','Gosling'),('Saoirse','Ronan'),('Sam','Neill'),
('Laura','Dern'),('Timothée','Chalamet'),('Zendaya','Coleman'),
('Amy','Adams'),('Jamie','Foxx'),('Christoph','Waltz');

INSERT INTO genres (name) VALUES
('Sci-Fi'),('Action'),('Drama'),('Comedy'),('Crime'),('Adventure'),('Thriller');

INSERT INTO movie_cast (movie_id, actor_id, character_name) VALUES
(1,1,'Dom Cobb'),
(2,2,'Bruce Wayne'),(2,3,'The Joker'),
(3,4,'Cooper'),(3,5,'Brand'),
(4,6,'Vincent Vega'),(4,7,'Jules Winnfield'),(4,8,'Mia Wallace'),
(5,9,'Barbie'),(5,10,'Ken'),
(6,11,'Lady Bird'),
(7,12,'Alan Grant'),(7,13,'Ellie Sattler'),
(8,14,'Paul Atreides'),(8,15,'Chani'),
(9,16,'Louise Banks'),
(10,17,'Django'),(10,18,'Dr. King Schultz'),(10,1,'Calvin Candie'),(10,7,'Stephen');

INSERT INTO movie_genres (movie_id, genre_id) VALUES
(1,1),(1,2),(1,7),
(2,2),(2,5),(2,7),
(3,1),(3,3),(3,6),
(4,5),(4,3),
(5,4),(5,6),
(6,3),(6,4),
(7,1),(7,6),
(8,1),(8,6),(8,3),
(9,1),(9,3),
(10,2),(10,3),(10,6);

INSERT INTO users (username, email) VALUES
('filmfan01','filmfan01@example.com'),('cinephile_amy','amy@example.com'),
('popcorn_pete','pete@example.com'),('reel_deal','reel@example.com');

INSERT INTO reviews (movie_id, user_id, rating, review_text, review_date) VALUES
(1,1,5,'Mind-bending and beautifully shot.','2026-01-12'),
(1,2,4,'Great concept, a little confusing.','2026-01-20'),
(2,1,5,'Ledger''s Joker is unforgettable.','2026-02-02'),
(2,3,5,'Best superhero movie ever made.','2026-02-14'),
(3,2,4,'Emotional and visually stunning.','2026-03-05'),
(4,3,5,'A classic with amazing dialogue.','2026-03-18'),
(4,4,4,'Stylish and clever.','2026-03-22'),
(5,2,3,'Fun and colorful, but uneven.','2026-04-01'),
(5,4,4,'Smarter than I expected.','2026-04-03'),
(6,1,4,'Honest and charming.','2026-05-10'),
(7,3,5,'Still holds up after all these years.','2026-06-15'),
(8,4,4,'Epic scale, great soundtrack.','2026-07-04'),
(9,1,5,'Thoughtful sci-fi at its best.','2026-08-09'),
(10,2,4,'Bold and entertaining.','2026-09-01');

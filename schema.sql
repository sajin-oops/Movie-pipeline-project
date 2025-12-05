CREATE TABLE movies (
movie_id INT PRIMARY KEY,
title TEXT,
release_year INT,
imdb_id TEXT,
director TEXT,
plot TEXT,
box_office BIGINT
);

CREATE TABLE genres (
genre_id SERIAL PRIMARY KEY,
genre_name TEXT UNIQUE
);

CREATE TABLE movie_genres (
movie_id INT REFERENCES movies(movie_id),
genre_id INT REFERENCES genres(genre_id),
PRIMARY KEY(movie_id,genre_id)
); 
 

CREATE TABLE ratings(
  
user_id INT,
movie_id INT REFERENCES movies(movie_id),
rating FLOAT,
timestamp BIGINT
);

SELECT * FROM movies;
SELECT * FROM genres;
SELECT * FROM movie_genres;
SELECT * FROM ratings;		


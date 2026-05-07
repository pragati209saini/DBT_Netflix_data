WITH raw_movies AS (
    select * from {{source('netflix_raw_source','r_movies')}}
)
SELECT 
    movieId AS movie_id,
    title,
    genres
FROM raw_movies

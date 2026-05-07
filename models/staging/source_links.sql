WITH raw_links AS (
    select * from {{source('netflix_raw_source','r_links')}}
)

SELECT
  movieId AS movie_id,
  imdbId AS imdb_id,
  tmdbId AS tmdb_id
FROM raw_links
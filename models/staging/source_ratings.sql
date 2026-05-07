
WITH raw_ratings AS (
    select * from {{source('netflix_raw_source','r_ratings')}}
)

SELECT
  userId AS user_id,
  movieId AS movie_id,
  rating,
  TO_TIMESTAMP_LTZ(timestamp) AS rating_timestamp
FROM raw_ratings
{{
  config(
    materialized = 'table',
    )
}}
  WITH raw_tags AS (
    select * from {{source('netflix_raw_source','r_tags')}}
)

SELECT
  userId AS user_id,
  movieId AS movie_id,
  tag,
  TO_TIMESTAMP_LTZ(timestamp) AS tag_timestamp
FROM raw_tags
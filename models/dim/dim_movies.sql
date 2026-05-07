WITH src_movies AS (
    SELECT * FROM {{ ref('source_movies') }}
)
SELECT
    movie_id,
    INITCAP(TRIM(title)) AS movie_title,
    SPLIT(genres, '|') AS genre_array,
    genres
    
FROM src_movies

{{find_nulls(ref("dim_movies"))}}
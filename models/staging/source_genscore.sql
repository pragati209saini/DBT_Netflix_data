WITH raw_genome_scores AS (
    select * from {{source('netflix_raw_source','r_genome_scores')}}
)

SELECT
  movieId AS movie_id,
  tagId AS tag_id,
  relevance
FROM raw_genome_scores
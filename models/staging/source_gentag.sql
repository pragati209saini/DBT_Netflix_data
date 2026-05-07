WITH raw_genome_tags AS (
    select * from {{source('netflix_raw_source','r_genome_tags')}}
)

SELECT
  tagId AS tag_id,
  tag
FROM raw_genome_tags
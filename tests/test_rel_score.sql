SELECT
    movie_id,
    tag_id,
    score
FROM {{ ref('fact_gen_score') }}
WHERE score <= 0
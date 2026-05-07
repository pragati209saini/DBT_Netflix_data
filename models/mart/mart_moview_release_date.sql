{{
  config(
    materialized = 'table'
    )
}}

with fact_rating as(
    SELECT * from {{ ref("fact_rating") }}
),
seed_date as(
    SELECT * from {{ ref('movie_release_date') }}
)

SELECT 
    f.*,
    CASE
        when s.release_date is null then 'UNKNOWN'
        ELSE 'KNOWN'
    END AS release_info
    from fact_rating f
    left  join seed_date s
    on s.movie_id = f.movie_id
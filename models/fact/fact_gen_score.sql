with fact_gen_score as(
    select * from {{ref("source_genscore")}}

)
select 
    movie_id,
    tag_id,
    round(relevance,4) as score
 from fact_gen_score
 where relevance > 0 
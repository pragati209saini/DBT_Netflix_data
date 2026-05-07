with ratings as(
    select distinct user_id from {{ref("source_ratings")}}
),

tags as 

(
    select distinct user_id from {{ref("source_tags")}}
)

select distinct user_id
from (
    SELECT * from ratings
    union
    select * from tags
)
with gen_tag as(
    select * from {{ ref('source_gentag') }}
)

select 
    tag_id,
    INITCAP(TRIM(tag)) AS tag_name
from
gen_tag
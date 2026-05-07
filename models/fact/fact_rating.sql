{{
  config(
    materialized = 'incremental',
    on_schema_change='fail',
    unique_key = 'USER_ID'
  )
}}

WITH source_rating AS (
    SELECT * FROM {{ ref("source_ratings") }}
)

SELECT * FROM source_rating
WHERE rating IS NOT NULL    

{% if is_incremental() %}

  -- FIX: The parenthesis now wraps the entire subquery
  AND rating_timestamp >= (SELECT MAX(rating_timestamp) FROM {{ this }})

{% endif %}
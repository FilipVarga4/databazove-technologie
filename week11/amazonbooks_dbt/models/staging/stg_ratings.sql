SELECT
    ratingid AS rating_id,
    NULLIF(TRIM(isbn), '') AS isbn,
    NULLIF(TRIM(userid), '')::INT AS user_id,
    NULLIF(TRIM(rating), '')::INT AS rating,
    NULLIF(TRIM(datetime), '')::TIMESTAMP AS rated_at
FROM {{ source('bronze', 'ratings') }}

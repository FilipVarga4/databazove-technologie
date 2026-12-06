{{ config(
    indexes=[
        {'columns': ['user_id']},
        {'columns': ['isbn']},
        {'columns': ['date_id']},
        {'columns': ['time_id']}
    ]
) }}

SELECT
    r.rating_id,
    du.user_id,
    db.isbn,
    TO_CHAR(r.rated_at, 'YYYYMMDD')::INT AS date_id,
    TO_CHAR(r.rated_at, 'HH24MISS')::INT AS time_id,
    r.rating,
    COUNT(*) OVER (PARTITION BY r.isbn)::INT AS book_rating_count,
    (r.rating / 5.0 * 100)::INT AS rating_percentage
FROM {{ ref('stg_ratings') }} r
JOIN {{ ref('dim_user') }} du ON du.user_id = r.user_id
JOIN {{ ref('dim_book') }} db ON db.isbn = r.isbn

SELECT DISTINCT ON (NULLIF(TRIM(isbn), ''))
    NULLIF(TRIM(isbn), '') AS isbn,
    NULLIF(TRIM(title), '') AS title,
    COALESCE(NULLIF(TRIM(author), ''), 'Unknown') AS author,
    CASE
        WHEN NULLIF(TRIM(year), '')::INT BETWEEN 1800 AND 2026
            THEN NULLIF(TRIM(year), '')::INT
        ELSE NULL
    END AS release_year,
    COALESCE(NULLIF(TRIM(publisher), ''), 'Unknown') AS publisher
FROM {{ source('bronze', 'books') }}
WHERE NULLIF(TRIM(isbn), '') IS NOT NULL
ORDER BY NULLIF(TRIM(isbn), '')

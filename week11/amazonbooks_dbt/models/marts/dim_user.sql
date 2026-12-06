SELECT
    u.user_id,
    u.first_name,
    u.last_name,
    u.age,
    CASE
        WHEN u.age < 25 THEN '18-24'
        WHEN u.age BETWEEN 25 AND 34 THEN '25-34'
        WHEN u.age BETWEEN 35 AND 49 THEN '35-49'
        WHEN u.age BETWEEN 50 AND 64 THEN '50-64'
        ELSE '65+'
    END AS age_group,
    u.gender,
    COALESCE(o.occupation_name, 'Unknown') AS occupation,
    COALESCE(e.education_name, 'Unknown') AS education_level
FROM {{ ref('stg_users') }} u
LEFT JOIN {{ ref('stg_occupations') }} o ON o.occupation_id = u.occupation_id
LEFT JOIN {{ ref('stg_education_levels') }} e ON e.education_id = u.education_id

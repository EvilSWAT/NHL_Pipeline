SELECT DISTINCT
    CAST(game_datetime AS DATE)                     AS date_day,
    EXTRACT(YEAR FROM game_datetime)::INTEGER       AS year,
    EXTRACT(MONTH FROM game_datetime)::INTEGER      AS month,
    EXTRACT(DAY FROM game_datetime)::INTEGER        AS day,
    EXTRACT(DOW FROM game_datetime)::INTEGER        AS day_of_week,
    EXTRACT(QUARTER FROM game_datetime)::INTEGER    AS quarter
FROM {{ ref('stg_game') }}
WHERE game_datetime IS NOT NULL
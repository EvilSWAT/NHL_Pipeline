SELECT
    player_id::INTEGER          AS player_id,
    firstName::VARCHAR          AS first_name,
    lastName::VARCHAR           AS last_name,
    nationality::VARCHAR        AS nationality,
    birthCity::VARCHAR          AS birth_city,
    primaryPosition::VARCHAR    AS position,
    birthDate::DATE             AS birth_date,
    height_cm::FLOAT             AS height_cm,
    weight::INTEGER             AS weight_lbs
FROM {{ source('raw', 'raw_player_info') }}
SELECT
    player_id,
    first_name,
    last_name,
    nationality,
    birth_city,
    position,
    birth_date,
    height_cm,
    weight_lbs
FROM {{ ref('stg_player_info') }}
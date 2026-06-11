SELECT
    game_id,
    season,
    game_type,
    game_datetime,
    away_team_id,
    home_team_id,
    outcome,
    venue
FROM {{ ref('stg_game') }}
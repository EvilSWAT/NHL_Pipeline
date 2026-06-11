WITH deduped AS (
    SELECT *,
        ROW_NUMBER() OVER (PARTITION BY game_id ORDER BY game_id) AS rn
    FROM {{ source('raw', 'raw_game') }}
)
SELECT
    game_id::INTEGER                AS game_id,
    season::INTEGER                 AS season,
    type::VARCHAR                   AS game_type,
    date_time_GMT::TIMESTAMP        AS game_datetime,
    away_team_id::INTEGER           AS away_team_id,
    home_team_id::INTEGER           AS home_team_id,
    away_goals::INTEGER             AS away_goals,
    home_goals::INTEGER             AS home_goals,
    outcome::VARCHAR                AS outcome,
    home_rink_side_start::VARCHAR   AS home_rink_side_start,
    venue::VARCHAR                  AS venue,
    venue_time_zone_id::VARCHAR     AS venue_tz,
    venue_time_zone_offset::INTEGER AS venue_tz_offset,
    venue_time_zone_tz::VARCHAR     AS venue_tz_abbr
FROM deduped
WHERE rn = 1
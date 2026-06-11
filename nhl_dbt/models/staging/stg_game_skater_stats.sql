WITH deduped AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY game_id, player_id ORDER BY game_id
        ) AS rn
    FROM {{ source('raw', 'raw_game_skater_stats') }}
)
SELECT
    game_id::INTEGER            AS game_id,
    player_id::INTEGER          AS player_id,
    team_id::INTEGER            AS team_id,
    timeOnIce::INTEGER          AS time_on_ice_seconds,
    goals::INTEGER              AS goals,
    assists::INTEGER            AS assists,
    shots::INTEGER              AS shots,
    hits::INTEGER               AS hits,
    penaltyMinutes::INTEGER     AS penalty_minutes,
    plusMinus::INTEGER          AS plus_minus
FROM deduped
WHERE rn = 1
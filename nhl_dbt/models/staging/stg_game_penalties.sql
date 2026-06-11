SELECT
    play_id::VARCHAR            AS play_id,
    penaltySeverity::VARCHAR    AS penalty_severity,
    penaltyMinutes::INTEGER     AS penalty_minutes
FROM {{ source('raw', 'raw_game_penalties') }}
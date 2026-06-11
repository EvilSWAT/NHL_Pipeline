WITH player_stats AS (
    SELECT
        player_id,
        FLOOR(game_id / 10000)::INTEGER             AS season,
        SUM(goals)                                  AS total_goals,
        SUM(assists)                                AS total_assists,
        SUM(goals + assists)                        AS total_points,
        SUM(time_on_ice_seconds) / 60.0             AS total_toi_minutes,
        ROUND(
            SUM(goals + assists)::FLOAT
            / NULLIF(SUM(time_on_ice_seconds), 0) * 3600, 2
        )                                           AS points_per_60,
        COUNT(DISTINCT game_id)                     AS games_played
    FROM {{ ref('stg_game_skater_stats') }} s
    WHERE game_id IN (
        SELECT game_id FROM {{ ref('stg_game') }}
        WHERE game_type = 'R'
    )
    GROUP BY player_id, season
    HAVING COUNT(DISTINCT game_id) >= 5
)
SELECT
    ps.player_id,
    p.first_name || ' ' || p.last_name              AS player_name,
    p.position,
    ps.season,
    ps.total_goals,
    ps.total_assists,
    ps.total_points,
    ps.total_toi_minutes,
    ps.points_per_60,
    ps.games_played,
    CASE
        WHEN ps.points_per_60 > 2.0
             AND ps.total_toi_minutes < 800
        THEN TRUE ELSE FALSE
    END                                             AS is_underused_high_impact
FROM player_stats ps
LEFT JOIN {{ ref('dim_player') }} p ON ps.player_id = p.player_id
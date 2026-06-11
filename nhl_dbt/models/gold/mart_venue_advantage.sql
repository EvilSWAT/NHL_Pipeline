WITH home_games AS (
    SELECT
        home_team_id,
        FLOOR(game_id / 10000)::INTEGER             AS season,
        home_goals,
        away_goals
    FROM {{ ref('stg_game') }}
)
SELECT
    t.team_name,
    h.season,
    COUNT(*)                                        AS total_home_games,
    SUM(CASE WHEN h.home_goals > h.away_goals
             THEN 1 ELSE 0 END)                     AS home_wins,
    SUM(CASE WHEN h.home_goals < h.away_goals
             THEN 1 ELSE 0 END)                     AS home_losses,
    ROUND(
        SUM(CASE WHEN h.home_goals > h.away_goals
                 THEN 1 ELSE 0 END)::FLOAT
        / NULLIF(COUNT(*), 0) * 100, 2
    )                                               AS home_win_pct,
    CASE
        WHEN SUM(CASE WHEN h.home_goals > h.away_goals
                      THEN 1 ELSE 0 END)::FLOAT
             / NULLIF(COUNT(*), 0) > 0.6            THEN 'strong'
        WHEN SUM(CASE WHEN h.home_goals > h.away_goals
                      THEN 1 ELSE 0 END)::FLOAT
             / NULLIF(COUNT(*), 0) > 0.5            THEN 'moderate'
        ELSE 'weak'
    END                                             AS advantage_class
FROM home_games h
LEFT JOIN {{ ref('dim_team') }} t ON h.home_team_id = t.team_id
GROUP BY t.team_name, h.season
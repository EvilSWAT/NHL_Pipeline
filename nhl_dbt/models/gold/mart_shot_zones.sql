SELECT
    FLOOR(game_id / 10000)::INTEGER                 AS season,
    shot_zone,
    COUNT(*)                                        AS total_shot_attempts,
    SUM(CASE WHEN event = 'Goal' THEN 1 ELSE 0 END) AS goals,
    ROUND(
        SUM(CASE WHEN event = 'Goal' THEN 1 ELSE 0 END)::FLOAT
        / NULLIF(COUNT(*), 0) * 100, 2
    )                                               AS conversion_pct,
    SUM(CASE WHEN event = 'Goal'
             AND x IS NULL THEN 1 ELSE 0 END)       AS goals_missing_coords,
    ROUND(
        SUM(CASE WHEN event = 'Goal'
                 AND x IS NULL THEN 1 ELSE 0 END)::FLOAT
        / NULLIF(SUM(CASE WHEN event = 'Goal'
                          THEN 1 ELSE 0 END), 0) * 100, 2
    )                                               AS pct_goals_missing_coords
FROM {{ ref('fact_play') }}
WHERE event IN ('Shot', 'Goal', 'Missed Shot', 'Blocked Shot')
GROUP BY season, shot_zone
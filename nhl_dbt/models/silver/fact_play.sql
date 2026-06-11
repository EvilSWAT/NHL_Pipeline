SELECT
    play_id,
    game_id,
    team_id_for,
    team_id_against,
    event,
    event_subtype,
    x,
    y,
    period,
    period_time_seconds,
    goals_away,
    goals_home,
    (goals_home - goals_away) AS score_differential,
    CASE
        WHEN event IN ('Shot', 'Goal', 'Missed Shot', 'Blocked Shot')
             AND x IS NOT NULL AND y IS NOT NULL
        THEN
            CASE
                WHEN ABS(x) >= 69 AND ABS(y) <= 9             THEN 'Slot'
                WHEN ABS(x) >= 69 AND ABS(y) BETWEEN 9 AND 22 THEN 'Circle'
                WHEN ABS(x) >= 54 AND ABS(x) < 69             THEN 'Off Wing'
                WHEN ABS(x) < 54                              THEN 'Neutral/Perimeter'
                ELSE 'Other'
            END
        ELSE NULL
    END AS shot_zone
FROM {{ ref('stg_game_plays') }}
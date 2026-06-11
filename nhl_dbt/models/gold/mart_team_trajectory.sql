WITH team_seasons AS (
    SELECT
        t.team_name,
        FLOOR(g.game_id / 10000)::INTEGER           AS season,
        SUM(CASE
            WHEN g.home_team_id = t.team_id
                 AND g.home_goals > g.away_goals    THEN 1
            WHEN g.away_team_id = t.team_id
                 AND g.away_goals > g.home_goals    THEN 1
            ELSE 0
        END)                                        AS wins,
        COUNT(DISTINCT g.game_id)                   AS games
    FROM {{ ref('stg_game') }} g
    JOIN {{ ref('dim_team') }} t
        ON g.home_team_id = t.team_id
        OR g.away_team_id = t.team_id
    GROUP BY t.team_name, FLOOR(g.game_id / 10000)::INTEGER
),
with_trend AS (
    SELECT *,
        wins - LAG(wins) OVER (
            PARTITION BY team_name ORDER BY season
        )                                           AS win_delta
    FROM team_seasons
)
SELECT
    team_name,
    season,
    wins,
    games,
    win_delta,
    CASE
        WHEN win_delta > 5  THEN 'rising_strong'
        WHEN win_delta > 0  THEN 'rising_mild'
        WHEN win_delta = 0  THEN 'stable'
        WHEN win_delta < -5 THEN 'falling_strong'
        ELSE 'falling_mild'
    END                                             AS trajectory
FROM with_trend
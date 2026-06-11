WITH penalty_plays AS (
    SELECT
        fp.game_id,
        fp.period,
        fp.score_differential,
        p.penalty_severity,
        p.penalty_minutes,
        FLOOR(fp.game_id / 10000)::INTEGER          AS season
    FROM {{ ref('fact_play') }} fp
    INNER JOIN {{ ref('stg_game_penalties') }} p
        ON fp.play_id = p.play_id
    WHERE fp.event = 'Penalty'
)
SELECT
    season,
    period,
    penalty_severity                                AS severity,
    COUNT(*)                                        AS total_penalties,
    ROUND(AVG(score_differential), 3)               AS avg_score_diff_at_penalty,
    SUM(CASE WHEN score_differential < 0
             THEN 1 ELSE 0 END)                     AS penalties_when_losing
FROM penalty_plays
GROUP BY season, period, penalty_severity
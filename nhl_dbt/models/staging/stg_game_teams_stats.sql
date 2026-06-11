SELECT
    game_id::INTEGER                    AS game_id,
    team_id::INTEGER                    AS team_id,
    HoA::VARCHAR                        AS home_or_away,
    won::BOOLEAN                        AS won,
    goals::INTEGER                      AS goals,
    shots::INTEGER                      AS shots,
    pim::INTEGER                        AS penalty_minutes,
    powerPlayOpportunities::INTEGER     AS pp_opportunities,
    powerPlayGoals::INTEGER             AS pp_goals,
    faceOffWinPercentage::FLOAT         AS faceoff_win_pct
FROM {{ source('raw', 'raw_game_teams_stats') }}
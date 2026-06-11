SELECT
    play_id::VARCHAR            AS play_id,
    game_id::INTEGER            AS game_id,
    team_id_for::INTEGER        AS team_id_for,
    team_id_against::INTEGER    AS team_id_against,
    event::VARCHAR              AS event,
    secondaryType::VARCHAR      AS event_subtype,
    x::FLOAT                    AS x,
    y::FLOAT                    AS y,
    period::INTEGER             AS period,
    periodTime::INTEGER         AS period_time_seconds,
    goals_away::INTEGER         AS goals_away,
    goals_home::INTEGER         AS goals_home
FROM {{ source('raw', 'raw_game_plays') }}
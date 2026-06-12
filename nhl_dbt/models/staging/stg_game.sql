with deduped as (
    select
        *,
        row_number() over (partition by game_id order by game_id) as rn
    from {{ source('raw', 'game') }}
    where type != 'A'
      and outcome not like '%tbc%'
)

select
    cast(game_id as bigint)                                    as game_id,
    cast(season as integer)                                    as season,
    cast(cast(season as integer) / 10000 as integer)           as season_year,
    cast(type as varchar)                                      as game_type,
    cast(date_time_gmt as timestamp)                           as game_timestamp,
    cast(venue as varchar)                                     as venue,
    cast(away_team_id as integer)                              as away_team_id,
    cast(home_team_id as integer)                              as home_team_id,
    cast(away_goals as integer)                                as away_goals,
    cast(home_goals as integer)                                as home_goals,
    split_part(outcome, ' win ', 1)                            as winner,
    split_part(outcome, ' win ', 2)                            as period_type,
    case when outcome like '%tbc%' then true else false end     as is_tbc,
    case when type = 'A' then true else false end               as is_allstar
from deduped
where rn = 1
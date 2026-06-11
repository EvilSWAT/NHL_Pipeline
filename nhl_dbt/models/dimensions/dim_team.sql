SELECT
    team_id,
    franchise_id,
    short_name,
    team_name,
    abbreviation,
    link
FROM {{ ref('stg_team_info') }}
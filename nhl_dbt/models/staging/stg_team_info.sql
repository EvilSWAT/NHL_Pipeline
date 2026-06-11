SELECT
    team_id::INTEGER            AS team_id,
    franchiseId::INTEGER        AS franchise_id,
    shortName::VARCHAR          AS short_name,
    teamName::VARCHAR           AS team_name,
    abbreviation::VARCHAR       AS abbreviation,
    link::VARCHAR               AS link
FROM {{ source('raw', 'raw_team_info') }}
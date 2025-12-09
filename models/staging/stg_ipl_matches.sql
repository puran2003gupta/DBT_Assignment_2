{{ config(
    materialized = 'view'
) }}

select
    match_id,
    city,
    match_date,
    season,
    match_number,
    team1,
    team2,
    venue,
    toss_winner,
    toss_decision,
    super_over,
    winning_team,
    won_by,
    margin,
    method,
    player_of_match,
    team1_players,
    team2_players,
    umpire1,
    umpire2
from {{ source('staging_ipl', 'MY_TABLE') }}

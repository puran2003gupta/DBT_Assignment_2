{{ config(
    materialized = 'ephemeral'
) }}

select
    match_id,
    match_date,
    city,
    venue,
    team1,
    team2,
    winning_team,
    margin_numeric,
    super_over,
    player_of_match
from {{ ref('fct_ipl_matches') }}

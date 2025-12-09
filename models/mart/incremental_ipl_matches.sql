{{ config(
    materialized = 'incremental',
    unique_key = 'match_id'
) }}

with source_data as (
    select
        match_id,
        city,
        match_date,
        match_number,
        team1,
        team2,
        venue,
        toss_winner,
        toss_decision,
        super_over,
        winning_team,
        won_by,
        margin_clean,
        method_clean,
        player_of_match,
        team1_players,
        team2_players,
        umpire1,
        umpire2,
        margin_numeric
    from {{ ref('fct_ipl_matches') }}
    {% if is_incremental() %}
       where match_date>(select max(match_date) from {{this}})
    {% endif %}
)

select * from source_data

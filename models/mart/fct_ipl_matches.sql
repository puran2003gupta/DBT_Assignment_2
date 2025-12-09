{{ config(
    materialized = 'table'
) }}

with cleaned as (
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
        -- example: some matches may have margin or method as NA
        {{ replace_null('margin', "'0'") }}           as margin_clean,
        {{ replace_null('method', "'NONE'") }}        as method_clean,
        player_of_match,
        team1_players,
        team2_players,
        umpire1,
        umpire2,
        -- create a derived numeric margin if possible
        try_to_number(margin) as margin_numeric
    from {{ ref('stg_ipl_matches') }}
)

select * from cleaned

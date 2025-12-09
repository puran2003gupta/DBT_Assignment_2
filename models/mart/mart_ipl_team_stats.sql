{{ config(
    materialized = 'table'
) }}

select
    winning_team as team_name,
    count(*) as matches_won,
    avg(margin_numeric) as avg_win_margin
from {{ ref('eph_ipl_core') }}
where winning_team is not null
group by winning_team

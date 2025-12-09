
  
    

create or replace transient table DBT_A2_DB.mart.mart_ipl_team_stats
    
    
    
    as (

with __dbt__cte__eph_ipl_core as (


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
from DBT_A2_DB.mart.fct_ipl_matches
) select
    winning_team as team_name,
    count(*) as matches_won,
    avg(margin_numeric) as avg_win_margin
from __dbt__cte__eph_ipl_core
where winning_team is not null
group by winning_team
    )
;


  
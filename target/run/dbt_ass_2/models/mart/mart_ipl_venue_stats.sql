
  
    

create or replace transient table DBT_A2_DB.mart.mart_ipl_venue_stats
    
    
    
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
    venue,
    count(*) as matches_played,
    count(case when super_over = 'Y' then 1 end) as super_over_matches
from __dbt__cte__eph_ipl_core
group by venue
    )
;


  
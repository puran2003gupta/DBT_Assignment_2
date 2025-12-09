
  
    

create or replace transient table DBT_A2_DB.mart.fct_ipl_matches_clean
    
    
    
    as (

with base as (
    select
        match_id,
        -- use macro for string column "margin" (treat NA/NULL as '0')
        
    coalesce(
        nullif(margin, 'NA'),
        nullif(margin, 'NULL'),
        '0'
    )
     as margin_clean,

        -- use macro for string column "method" (treat NA/NULL as 'NONE')
        
    coalesce(
        nullif(method, 'NA'),
        nullif(method, 'NULL'),
        'NONE'
    )
  as method_clean,

        -- if you need to clean venue too:
        
    coalesce(
        nullif(venue, 'NA'),
        nullif(venue, 'NULL'),
        'Unknown Venue'
    )
 as venue_clean,

        city
    from DBT_A2_DB.staging.stg_ipl_matches
)

select * from base
    )
;


  
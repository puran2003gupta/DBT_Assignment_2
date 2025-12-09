{{ config(
    materialized = 'table'
) }}

select
    venue,
    count(*) as matches_played,
    count(case when super_over = 'Y' then 1 end) as super_over_matches
from {{ ref('eph_ipl_core') }}
group by venue

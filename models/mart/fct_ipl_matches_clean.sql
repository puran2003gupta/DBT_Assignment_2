{{ config(
    materialized = 'table'
) }}

with base as (
    select
        match_id,
        -- use macro for string column "margin" (treat NA/NULL as '0')
        {{ replace_null('margin', "'0'") }}     as margin_clean,

        -- use macro for string column "method" (treat NA/NULL as 'NONE')
        {{ replace_null('method', "'NONE'") }}  as method_clean,

        -- if you need to clean venue too:
        {{ replace_null('venue', "'Unknown Venue'") }} as venue_clean,

        city
    from {{ ref('stg_ipl_matches') }}
)

select * from base

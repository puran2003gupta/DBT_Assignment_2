

select
    match_id_5digit as invalid_id
from DBT_A2_DB.mart.fct_ipl_matches
where
    match_id_5digit is null
    or length(match_id_5digit::string) != 5


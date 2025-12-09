{% test five_digit_id(model, column_name) %}

select
    {{ column_name }} as invalid_id
from {{ model }}
where
    {{ column_name }} is null
    or length({{ column_name }}::string) != 5

{% endtest %}

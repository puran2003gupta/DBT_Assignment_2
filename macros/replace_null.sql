{% macro replace_null(column_name, default_value) %}
    coalesce(
        nullif({{ column_name }}, 'NA'),
        nullif({{ column_name }}, 'NULL'),
        {{ default_value }}
    )
{% endmacro %}

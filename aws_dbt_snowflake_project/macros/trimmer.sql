-- Reusable macro: trimmer
-- Purpose: Trim and uppercase string values for data cleansing
-- Usage: {{ trimmer('column_name') }}

{% macro trimmer(col_name) %}
    TRIM(UPPER({{ col_name }}))
{% endmacro %}
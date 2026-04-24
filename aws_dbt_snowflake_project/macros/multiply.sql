-- Reusable macro: multiply
-- Purpose: Multiply two numeric values with precision rounding
-- Usage: {{ multiply('column1', 'column2', 2) }}

{% macro multiply(x, y, precision) %}
    ROUND({{ x }} * {{ y }}, {{ precision }})
{% endmacro %}  
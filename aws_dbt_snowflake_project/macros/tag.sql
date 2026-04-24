-- Reusable macro: categorize_fare
-- Purpose: Categorize fare amounts into low/medium/high risk bands
-- Usage: {{ categorize_fare('fare_amount') }}

{% macro tag(col) %}
    CASE 
        WHEN {{ col }} <= 25 THEN 'low'
        WHEN {{ col }} <= 75 THEN 'medium'
        ELSE 'high'
    END
{% endmacro %}
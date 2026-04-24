-- Analysis: Loop through ride-share metrics
-- Purpose: Demonstrate Jinja for-loop patterns in dbt
{% set metrics = ['trip_id', 'driver_id', 'fare_amount', 'distance_km'] %}

SELECT
{% for metric in metrics %}
    {{ metric }}
    {% if not loop.last %},{% endif %}
{% endfor %}
FROM {{ ref('bronze_trips') }}
LIMIT 100;

-- Analysis: Conditional filtering on trip data
-- Purpose: Demonstrate IF/ELSE logic for trip categorization
-- Contributor: Sneha
{% set distance_threshold = 10 %}

SELECT
    trip_id,
    driver_id,
    fare_amount,
    distance_km,
    CASE
        WHEN distance_km >= {{ distance_threshold }} THEN 'Long Ride'
        ELSE 'Short Ride'
    END AS trip_category
FROM {{ ref('bronze_trips') }}
WHERE distance_km IS NOT NULL
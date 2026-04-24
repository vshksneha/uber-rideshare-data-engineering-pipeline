{{ config(materialized='table', cluster_by=['rider_id']) }}

-- Gold layer: Rider dimension for customer analytics
-- Purpose: Rider/customer attributes derived from trip patterns
-- Contributor: Sneha

SELECT
    rider_id,
    COUNT(*) AS total_trips,
    MIN(trip_start_time::date) AS first_trip_date,
    MAX(trip_start_time::date) AS last_trip_date,
    ROUND(AVG(fare_amount), 2) AS avg_fare,
    CASE
        WHEN ROUND(AVG(fare_amount), 2) > 75 THEN 'business'
        WHEN ROUND(AVG(fare_amount), 2) > 35 THEN 'frequent'
        ELSE 'casual'
    END AS rider_segment
FROM {{ ref('silver_trips') }}
GROUP BY rider_id;

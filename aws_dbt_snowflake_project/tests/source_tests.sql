-- Data quality tests for source data
-- Purpose: Flag anomalies in raw trip data
-- Contributor: Sneha
{{ config(severity='warn') }}

SELECT
    trip_id,
    fare_amount,
    distance_km,
    'HIGH_FARE_WARNING' AS anomaly_type
FROM {{ ref('bronze_trips') }}
WHERE fare_amount > 500
   OR distance_km < 0
   OR fare_amount <= 0
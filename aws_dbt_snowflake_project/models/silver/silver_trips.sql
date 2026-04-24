{{ config(materialized='incremental', unique_key='trip_id') }}

-- Silver layer: Cleansed and enriched trip data
-- Purpose: Standardizes trip records with driver and vehicle enrichment
-- Contributor: Sneha

WITH raw_trips AS (
    SELECT
        trip_id,
        driver_id,
        rider_id,
        pickup_location_id,
        dropoff_location_id,
        trip_start_time,
        trip_end_time,
        distance_km,
        fare_amount,
        platform_fee,
        service_fee,
        ROUND(fare_amount + platform_fee + service_fee, 2) AS total_amount,
        vehicle_type,
        trip_status,
        payment_method,
        rider_rating,
        raw_ingestion_time
    FROM {{ ref('bronze_trips') }}
),
trip_duration AS (
    SELECT
        trip_id,
        DATEDIFF('minute', trip_start_time, trip_end_time) AS trip_duration_minutes,
        CASE WHEN distance_km > 0 THEN ROUND(fare_amount / NULLIF(distance_km, 0), 2) ELSE NULL END AS fare_per_km
    FROM raw_trips
)
SELECT
    t.trip_id,
    t.driver_id,
    t.rider_id,
    t.pickup_location_id,
    t.dropoff_location_id,
    t.trip_start_time,
    t.trip_end_time,
    td.trip_duration_minutes,
    t.distance_km,
    t.fare_amount,
    t.platform_fee,
    t.service_fee,
    t.total_amount,
    t.vehicle_type,
    t.trip_status,
    t.payment_method,
    t.rider_rating,
    td.fare_per_km,
    CASE WHEN t.fare_amount <= 0 THEN TRUE ELSE FALSE END AS is_zero_fare,
    CASE WHEN t.distance_km < 0 THEN TRUE ELSE FALSE END AS has_negative_distance,
    CASE WHEN t.fare_amount <= 0 OR t.distance_km < 0 THEN 'ANOMALY' ELSE 'NORMAL' END AS anomaly_flag
FROM raw_trips t
LEFT JOIN trip_duration td ON t.trip_id = td.trip_id

{% if is_incremental() %}
    WHERE t.raw_ingestion_time > (SELECT COALESCE(MAX(raw_ingestion_time), '1900-01-01') FROM {{ this }})
{% endif %}

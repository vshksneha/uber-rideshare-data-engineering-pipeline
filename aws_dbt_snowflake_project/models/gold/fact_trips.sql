{{ config(materialized='table', cluster_by=['trip_start_time','driver_id']) }}

-- Gold fact table: Ride-share trips with dimensional context
-- This is the central fact table in the star schema for analytics
-- Contributor: Sneha

WITH enriched_trips AS (
    SELECT
        t.trip_id,
        t.driver_id,
        t.rider_id,
        t.pickup_location_id,
        t.dropoff_location_id,
        t.trip_start_time,
        t.trip_end_time,
        t.trip_duration_minutes,
        t.distance_km,
        t.fare_amount,
        t.platform_fee,
        t.service_fee,
        t.total_amount,
        t.vehicle_type,
        t.trip_status,
        t.payment_method,
        t.rider_rating,
        t.fare_per_km,
        t.anomaly_flag,
        d.driver_name,
        d.response_quality,
        v.vehicle_make,
        v.vehicle_model,
        v.vehicle_year,
        v.city,
        v.country
    FROM {{ ref('silver_trips') }} t
    LEFT JOIN {{ ref('silver_drivers') }} d ON t.driver_id = d.driver_id
    LEFT JOIN {{ ref('silver_vehicles') }} v ON t.pickup_location_id = v.vehicle_id
)

SELECT
    trip_id,
    driver_id,
    rider_id,
    pickup_location_id,
    dropoff_location_id,
    trip_start_time,
    trip_end_time,
    trip_duration_minutes,
    distance_km,
    fare_amount,
    platform_fee,
    service_fee,
    total_amount,
    vehicle_type,
    trip_status,
    payment_method,
    rider_rating,
    fare_per_km,
    anomaly_flag,
    driver_name,
    response_quality,
    vehicle_make,
    vehicle_model,
    vehicle_year,
    city,
    country,
    CONCAT(TO_CHAR(trip_start_time, 'YYYYMMDD'), '_', LPAD(CAST(DATE_PART('hour', trip_start_time) AS VARCHAR), 2, '0')) AS time_id
FROM enriched_trips;

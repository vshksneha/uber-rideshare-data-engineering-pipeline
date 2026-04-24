{{ config(materialized='incremental', unique_key='trip_id') }}

-- Bronze layer: Raw trip data from Uber platform
-- Source: AWS S3 → Snowflake UBER.STAGING.TRIPS
-- Purpose: Preserve raw trip records for auditability and replay capability
-- Contributor: Sneha

SELECT
    trip_id,
    driver_id,
    pickup_location_id,
    dropoff_location_id,
    trip_start_time,
    trip_end_time,
    distance_km,
    fare_amount,
    platform_fee,
    service_fee,
    vehicle_type,
    trip_status,
    payment_method,
    rider_rating,
    created_at AS raw_ingestion_time
FROM {{ source('staging', 'trips') }}

{% if is_incremental() %}
    WHERE created_at > (SELECT COALESCE(MAX(raw_ingestion_time), '1900-01-01') FROM {{ this }})
{% endif %}

{{ config(materialized='incremental', unique_key='vehicle_id') }}

-- Bronze layer: Raw vehicle and location data
-- Source: AWS S3 → Snowflake UBER.STAGING.VEHICLES
-- Purpose: Preserve raw vehicle and location records
-- Contributor: Sneha

SELECT
    vehicle_id,
    driver_id,
    vehicle_type,
    vehicle_make,
    vehicle_model,
    vehicle_year,
    license_plate,
    city,
    country,
    base_rate_per_km,
    created_at AS raw_ingestion_time
FROM {{ source('staging', 'vehicles') }}

{% if is_incremental() %}
    WHERE created_at > (SELECT COALESCE(MAX(raw_ingestion_time), '1900-01-01') FROM {{ this }})
{% endif %}

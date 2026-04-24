{{ config(materialized='incremental', unique_key='vehicle_id') }}

-- Silver layer: Cleansed vehicle and location dimension
-- Purpose: Prepares vehicle data for analytics consumption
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
    {{ tag('CAST(base_rate_per_km AS INT)') }} AS rate_category,
    CONCAT(city, ', ', country) AS location_description,
    raw_ingestion_time
FROM {{ ref('bronze_vehicles') }}

{% if is_incremental() %}
    WHERE raw_ingestion_time > (SELECT COALESCE(MAX(raw_ingestion_time), '1900-01-01') FROM {{ this }})
{% endif %}

{{ config(materialized='incremental', unique_key='driver_id') }}

-- Bronze layer: Raw driver data
-- Source: AWS S3 → Snowflake UBER.STAGING.DRIVERS
-- Purpose: Preserve raw driver records without transformation


SELECT
    driver_id,
    driver_name,
    driver_since,
    is_premium_driver,
    response_rate,
    license_verified,
    total_trips,
    created_at AS raw_ingestion_time
FROM {{ source('staging', 'drivers') }}

{% if is_incremental() %}
    WHERE created_at > (SELECT COALESCE(MAX(raw_ingestion_time), '1900-01-01') FROM {{ this }})
{% endif %}

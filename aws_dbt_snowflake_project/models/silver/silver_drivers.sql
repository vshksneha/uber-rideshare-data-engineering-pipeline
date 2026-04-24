{{ config(materialized='incremental', unique_key='driver_id') }}

-- Silver layer: Cleansed driver dimension
-- Purpose: Normalizes driver records and calculates quality metrics
-- Contributor: Sneha

WITH driver_source AS (
    SELECT
        driver_id,
        driver_name,
        driver_since,
        is_premium_driver,
        response_rate,
        created_at AS raw_ingestion_time
    FROM {{ ref('bronze_drivers') }}
),
trip_counts AS (
    SELECT
        driver_id,
        COUNT(*) AS total_trips
    FROM {{ ref('silver_trips') }}
    GROUP BY driver_id
)
SELECT
    ds.driver_id,
    REPLACE(ds.driver_name, ' ', '_') AS driver_name,
    ds.driver_since,
    ds.is_premium_driver,
    ds.response_rate,
    CASE
        WHEN ds.response_rate > 95 THEN 'VERY GOOD'
        WHEN ds.response_rate > 80 THEN 'GOOD'
        WHEN ds.response_rate > 60 THEN 'FAIR'
        ELSE 'POOR'
    END AS response_quality,
    COALESCE(tc.total_trips, 0) AS total_trips,
    FLOOR(DATEDIFF('day', ds.driver_since, CURRENT_DATE()) / 365) AS driver_tenure_years,
    ds.raw_ingestion_time
FROM driver_source ds
LEFT JOIN trip_counts tc ON ds.driver_id = tc.driver_id

{% if is_incremental() %}
    WHERE ds.raw_ingestion_time > (SELECT COALESCE(MAX(raw_ingestion_time), '1900-01-01') FROM {{ this }})
{% endif %}

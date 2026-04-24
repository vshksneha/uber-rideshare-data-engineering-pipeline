{{ config(materialized='table', cluster_by=['driver_id']) }}

-- Gold layer: Driver dimension
-- Purpose: Analytics-ready driver attributes for fact table joins
-- Contributor: Sneha

SELECT
    driver_id,
    driver_name,
    driver_since,
    is_premium_driver,
    response_rate,
    license_verified,
    total_trips,
    response_quality,
    driver_tenure_years,
    CURRENT_TIMESTAMP() AS updated_at
FROM {{ ref('silver_drivers') }};

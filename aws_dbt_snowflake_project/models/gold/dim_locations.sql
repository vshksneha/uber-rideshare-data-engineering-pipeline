{{ config(materialized='table', cluster_by=['vehicle_id']) }}

-- Gold layer: Vehicle/Location dimension for analytics
-- Purpose: Analytics-ready vehicle and location attributes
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
    rate_category,
    location_description,
    CURRENT_TIMESTAMP() AS updated_at
FROM {{ ref('silver_vehicles') }};

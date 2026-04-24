-- Analysis: Exploratory data analytics on ride-share trips
-- Purpose: Ad-hoc exploration of ride-share metrics and trends

SELECT
    f.trip_id,
    f.driver_id,
    f.rider_id,
    f.pickup_location_id,
    f.dropoff_location_id,
    f.trip_start_time,
    f.trip_end_time,
    f.trip_status,
    f.fare_amount,
    f.platform_fee,
    f.trip_duration_minutes,
    f.distance_km,
    f.fare_per_km,
    f.anomaly_flag,
    d.driver_name,
    d.response_quality,
    l.vehicle_type,
    l.city,
    l.country
FROM {{ ref('fact_trips') }} f
LEFT JOIN {{ ref('dim_drivers') }} d ON f.driver_id = d.driver_id
LEFT JOIN {{ ref('dim_locations') }} l ON f.pickup_location_id = l.vehicle_id
LIMIT 1000;
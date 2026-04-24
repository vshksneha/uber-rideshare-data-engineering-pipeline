-- One Big Table (OBT) for exploratory analytics
-- Denormalized view combining trips, drivers, and vehicles
-- Contributor: Sneha

SELECT
    t.trip_id,
    t.driver_id,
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
    d.total_trips,
    d.driver_tenure_years,
    v.vehicle_make,
    v.vehicle_model,
    v.vehicle_year,
    v.license_plate,
    v.city,
    v.country,
    v.base_rate_per_km
FROM {{ ref('silver_trips') }} t
LEFT JOIN {{ ref('silver_drivers') }} d ON t.driver_id = d.driver_id
LEFT JOIN {{ ref('silver_vehicles') }} v ON t.pickup_location_id = v.vehicle_id;


{{ config(materialized='table', cluster_by=['driver_id','vehicle_id']) }}

-- Gold layer: Advanced ride-share KPIs and metrics
-- Purpose: Pre-aggregated operational metrics for dashboarding
-- Contributor: Sneha

WITH driver_daily_metrics AS (
    SELECT
        driver_id,
        trip_start_time::date AS trip_date,
        COUNT(*) AS trips_per_day,
        SUM(fare_amount) AS revenue_per_day,
        AVG(distance_km) AS avg_distance_per_trip
    FROM {{ ref('silver_trips') }}
    GROUP BY driver_id, trip_start_time::date
),
vehicle_revenue AS (
    SELECT
        vehicle_id,
        SUM(t.fare_amount) AS total_revenue_per_vehicle,
        COUNT(*) AS trip_count_per_vehicle,
        AVG(t.fare_amount) AS avg_fare_per_vehicle
    FROM {{ ref('silver_trips') }} t
    LEFT JOIN {{ ref('silver_vehicles') }} v ON t.pickup_location_id = v.vehicle_id
    GROUP BY vehicle_id
),
peak_hours AS (
    SELECT
        DATE_PART('hour', trip_start_time) AS peak_hour,
        COUNT(*) AS trip_count_by_hour
    FROM {{ ref('silver_trips') }}
    GROUP BY DATE_PART('hour', trip_start_time)
    ORDER BY trip_count_by_hour DESC
    LIMIT 1
)
SELECT
    f.trip_id,
    f.driver_id,
    f.pickup_location_id AS vehicle_id,
    f.trip_start_time::date AS trip_date,
    d.trips_per_day,
    d.revenue_per_day,
    d.avg_distance_per_trip,
    vr.total_revenue_per_vehicle,
    vr.trip_count_per_vehicle,
    vr.avg_fare_per_vehicle,
    ROUND(d.revenue_per_day / NULLIF(d.trips_per_day, 0), 2) AS revenue_per_trip,
    f.fare_per_km,
    ph.peak_hour,
    CURRENT_TIMESTAMP() AS calculated_at
FROM {{ ref('fact_trips') }} f
LEFT JOIN driver_daily_metrics d ON f.driver_id = d.driver_id AND f.trip_start_time::date = d.trip_date
LEFT JOIN vehicle_revenue vr ON f.pickup_location_id = vr.vehicle_id
CROSS JOIN peak_hours ph
GROUP BY
    f.trip_id,
    f.driver_id,
    f.pickup_location_id,
    f.trip_start_time,
    d.trips_per_day,
    d.revenue_per_day,
    d.avg_distance_per_trip,
    vr.total_revenue_per_vehicle,
    vr.trip_count_per_vehicle,
    vr.avg_fare_per_vehicle,
    f.fare_per_km,
    ph.peak_hour;

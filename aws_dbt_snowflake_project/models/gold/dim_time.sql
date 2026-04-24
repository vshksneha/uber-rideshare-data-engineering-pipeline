{{ config(materialized='table', cluster_by=['date']) }}

-- Gold layer: Time dimension for analytics
-- Purpose: Date and time attributes for fact table joins
-- Contributor: Sneha

SELECT DISTINCT
    CONCAT(TO_CHAR(trip_start_time::date, 'YYYYMMDD'), '_', LPAD(CAST(DATE_PART('hour', trip_start_time) AS VARCHAR), 2, '0')) AS time_id,
    trip_start_time::date AS date,
    DAYNAME(trip_start_time::date) AS day_name,
    DATE_PART('day', trip_start_time::date) AS day,
    DATE_PART('month', trip_start_time::date) AS month,
    DATE_PART('year', trip_start_time::date) AS year,
    DATE_PART('hour', trip_start_time) AS hour,
    CASE WHEN DATE_PART('dayofweek', trip_start_time::date) IN (1, 7) THEN 'Weekend' ELSE 'Weekday' END AS day_type
FROM {{ ref('silver_trips') }};

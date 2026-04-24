-- DDL Script: Uber Ride-Share Platform
-- Contributor: Sneha
-- Purpose: Create staging tables for raw ride-share data ingested from AWS S3

CREATE OR REPLACE TABLE DRIVERS (
    driver_id NUMBER PRIMARY KEY,
    driver_name STRING NOT NULL,
    driver_since DATE NOT NULL,
    is_premium_driver BOOLEAN DEFAULT FALSE,
    response_rate NUMBER DEFAULT 0,
    license_verified BOOLEAN DEFAULT FALSE,
    total_trips NUMBER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP()
);

CREATE OR REPLACE TABLE VEHICLES (
    vehicle_id NUMBER PRIMARY KEY,
    driver_id NUMBER NOT NULL,
    vehicle_type STRING NOT NULL,
    vehicle_make STRING,
    vehicle_model STRING,
    vehicle_year NUMBER,
    license_plate STRING,
    city STRING NOT NULL,
    country STRING NOT NULL,
    base_rate_per_km NUMBER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP(),
    FOREIGN KEY (driver_id) REFERENCES DRIVERS(driver_id)
);

CREATE OR REPLACE TABLE TRIPS (
    trip_id STRING PRIMARY KEY,
    driver_id NUMBER NOT NULL,
    pickup_location_id NUMBER,
    dropoff_location_id NUMBER,
    trip_start_time TIMESTAMP NOT NULL,
    trip_end_time TIMESTAMP,
    distance_km NUMBER,
    fare_amount NUMBER NOT NULL,
    platform_fee NUMBER DEFAULT 0,
    service_fee NUMBER DEFAULT 0,
    vehicle_type STRING,
    trip_status STRING NOT NULL,
    payment_method STRING,
    rider_rating NUMBER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP(),
    FOREIGN KEY (driver_id) REFERENCES DRIVERS(driver_id)
);

-- Create indexes for performance optimization
CREATE INDEX IF NOT EXISTS idx_trips_trip_start_time ON TRIPS(trip_start_time);
CREATE INDEX IF NOT EXISTS idx_trips_driver_id ON TRIPS(driver_id);
CREATE INDEX IF NOT EXISTS idx_vehicles_driver_id ON VEHICLES(driver_id);
CREATE INDEX IF NOT EXISTS idx_vehicles_city ON VEHICLES(city);

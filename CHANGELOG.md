# Changelog

All notable changes to the Uber Ride-Share dbt Pipeline are documented in this file.

## [1.0.0] - 2026-04-24

### Added

- Production-ready Uber ride-share analytics pipeline
- Bronze layer with incremental trip, driver, and location ingestion
- Silver layer with data cleansing and quality checks
- Gold layer star schema with fact_trips and four dimension tables
- Advanced KPI metrics: driver utilization, revenue per location, fare per km, peak demand hours
- Comprehensive dbt tests for data quality validation
- Snowflake clustering recommendations for large datasets
- Macros for reusable SQL functions (multiply, tag, trimmer)
- Ad-hoc analysis queries in analyses folder
- DDL scripts for Snowflake table creation
- Complete project documentation and setup guide

### Changed

- Refactored Airbnb dataset to Uber ride-share semantics
- Updated all model field names from booking/property to trip/vehicle terminology
- Enhanced README with architecture explanation and real-world use case

### Fixed

- Mapped source columns correctly to ride-share context
- Standardized incremental model logic across all layers

## [0.1.0] - Pre-release

### Initial Commit

- Project scaffolding
- Basic medallion architecture setup

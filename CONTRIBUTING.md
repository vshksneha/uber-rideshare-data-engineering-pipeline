# Contributing to Uber Ride-Share dbt Pipeline

## Overview

This document outlines guidelines for contributing to the Uber Ride-Share Data Engineering pipeline built on AWS S3, Snowflake, and dbt.

## Code Style

- **SQL**: Use uppercase keywords, snake_case for identifiers
- **Naming**: Bronze/Silver/Gold layers follow medallion architecture
- **Comments**: Add comments explaining the purpose of each transformation
- **Macros**: Prefix reusable logic with clear documentation

## Model Development

1. **Bronze Layer**: Minimal transformation, preserve source structure
2. **Silver Layer**: Cleanse, standardize, add business logic
3. **Gold Layer**: Aggregate, build dimensions, create analytics-ready datasets

## Testing

- Add `not_null` tests on critical fields
- Add `unique` tests on primary keys
- Add `accepted_values` tests for categorical columns
- Use `dbt test` to validate all models before committing

## Documentation

- Update `schema.yml` with model and column descriptions
- Add comments to complex SQL logic
- Document all macros with usage examples

## Git Workflow

1. Create a feature branch: `git checkout -b feature/ride-metric-enhancements`
2. Make changes and test: `dbt run && dbt test`
3. Commit with clear messages: `git commit -m "Add trip anomaly detection"`
4. Push and create a pull request

## Contributor Attribution

All contributors should be listed in `pyproject.toml` under the `contributors` field.

## Questions?

Please reach out to the data engineering team for guidance.

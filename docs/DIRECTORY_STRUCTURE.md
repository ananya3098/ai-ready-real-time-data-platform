# Directory Structure

This document explains the purpose of each directory and key files in the project.

## Root Level Files

- **README.md** - Main project documentation with overview, architecture, and quick start
- **docker-compose.yml** - Docker Compose configuration for all services (Kafka, PostgreSQL, MinIO, Spark)
- **requirements.txt** - Python package dependencies
- **pyproject.toml** - Modern Python project configuration (black, isort, pytest, mypy)
- **Makefile** - Convenience commands for common operations
- **.gitignore** - Git ignore patterns for Python, data files, logs, etc.
- **.env.example** - Template for environment variables
- **CONTRIBUTING.md** - Contribution guidelines for developers

## Directory Structure

### `/src` - Source Code

Main application code organized by functionality.

#### `/src/producers` - Data Producers
- **kafka_producer.py** - Generic Kafka producer for publishing data to topics
- **postgres_cdc_producer.py** - PostgreSQL Change Data Capture producer
- **Purpose**: Generate and publish data to Kafka for ingestion

#### `/src/streaming` - Stream Processing
- **spark_streaming_job.py** - Main Spark Structured Streaming job
- **stream_processor.py** - Core streaming processing utilities
- **Purpose**: Process real-time data streams from Kafka and write to Iceberg

#### `/src/batch` - Batch Processing
- **batch_processor.py** - Scheduled batch processing jobs
- **backfill_job.py** - Historical data backfill and migration jobs
- **Purpose**: Handle batch analytics, aggregations, and backfills

#### `/src/dbt` - Data Transformations
- **dbt_project.yml** - dbt project configuration
- **profiles.yml** - Database connection profiles
- **models/** - SQL transformation models
  - **staging/** - Raw data cleaning and standardization
  - **marts/** - Analytics tables (facts and dimensions)
  - **features/** - ML feature engineering models
- **macros/** - Reusable SQL macros
- **tests/** - Data quality tests
- **seeds/** - Static reference data
- **Purpose**: SQL-based transformations for analytics and ML features

#### `/src/utils` - Shared Utilities
- **config.py** - Configuration management
- **logger.py** - Structured logging setup
- **iceberg_client.py** - Apache Iceberg client utilities
- **minio_client.py** - MinIO/S3 client utilities
- **Purpose**: Reusable utilities across the platform

### `/config` - Configuration Files

- **dbt_profiles.yml** - dbt connection profiles template
- **spark_config.yaml** - Spark configuration for streaming and batch jobs
- **kafka_config.yaml** - Kafka producer/consumer configuration
- **Purpose**: Centralized configuration management

### `/scripts` - Setup and Utility Scripts

- **init_postgres.sql** - PostgreSQL initialization script (schemas, tables)
- **setup_minio.sh** - MinIO bucket setup script
- **Purpose**: Infrastructure setup and initialization scripts

### `/tests` - Test Suite

- **test_producers.py** - Tests for data producers
- **test_streaming.py** - Tests for streaming jobs
- **test_batch.py** - Tests for batch processing
- **test_utils.py** - Tests for utility functions
- **Purpose**: Unit and integration tests

### `/docs` - Documentation

- **ARCHITECTURE.md** - Detailed architecture documentation
- **SETUP.md** - Setup and configuration guide
- **DIRECTORY_STRUCTURE.md** - This file
- **Purpose**: Project documentation

## Data Zones (Conceptual)

The platform organizes data into zones within the lakehouse:

1. **Raw Zone** (`s3a://lakehouse/raw`)
   - Raw data ingested from Kafka
   - No transformations applied
   - Partitioned by date/source

2. **Processed Zone** (`s3a://lakehouse/processed`)
   - Cleaned and standardized data
   - Basic transformations applied
   - Ready for analytics

3. **Analytics Zone** (`s3a://lakehouse/analytics`)
   - Aggregated analytics tables
   - Fact and dimension tables
   - Optimized for querying

4. **Features Zone** (`s3a://lakehouse/features`)
   - ML feature tables
   - Pre-computed features
   - Ready for model training/serving

## Naming Conventions

- **Python files**: `snake_case.py`
- **SQL files**: `snake_case.sql`
- **Config files**: `snake_case.yaml` or `snake_case.yml`
- **dbt models**: 
  - Staging: `stg_*.sql`
  - Facts: `fct_*.sql`
  - Dimensions: `dim_*.sql`
  - Features: `*_features.sql`

## Best Practices

1. **Separation of Concerns**: Each module has a clear, single responsibility
2. **Configuration Management**: All configs externalized, no hardcoded values
3. **Error Handling**: Comprehensive error handling and logging
4. **Testing**: Unit tests for all critical functionality
5. **Documentation**: Docstrings and comments for maintainability
6. **Idempotency**: Operations can be safely rerun
7. **Scalability**: Designed for horizontal scaling


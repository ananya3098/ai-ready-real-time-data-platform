# Architecture Overview

## System Architecture

The AI-Ready Real-Time Data Platform is built on a modern lakehouse architecture that combines the best of data lakes and data warehouses.

```
┌─────────────────┐
│  Data Sources   │
│  (PostgreSQL,   │
│   IoT, Events)  │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  Kafka Topics   │
│  (Real-time     │
│   Ingestion)    │
└────────┬────────┘
         │
         ▼
┌─────────────────┐      ┌─────────────────┐
│ Spark Streaming │      │  Batch Jobs     │
│   (Real-time)   │      │  (Scheduled)    │
└────────┬────────┘      └────────┬────────┘
         │                        │
         └────────┬───────────────┘
                  ▼
         ┌─────────────────┐
         │ Apache Iceberg  │
         │   (Lakehouse)   │
         └────────┬────────┘
                  │
                  ▼
         ┌─────────────────┐
         │   MinIO (S3)    │
         │   (Storage)     │
         └─────────────────┘
                  │
         ┌────────┴────────┐
         │                │
         ▼                ▼
┌──────────────┐  ┌──────────────┐
│   dbt        │  │  ML Features │
│(Transform)   │  │   (Serving)  │
└──────────────┘  └──────────────┘
```

## Component Details

### 1. Data Ingestion Layer
- **Kafka**: Handles real-time data streams from multiple sources
- **PostgreSQL CDC**: Captures changes from operational database
- **Producers**: Generate and publish data to Kafka topics

### 2. Processing Layer
- **Spark Structured Streaming**: Processes real-time streams with low latency
- **Batch Processing**: Handles historical data and scheduled aggregations
- **Apache Iceberg**: Provides ACID transactions, schema evolution, and time travel

### 3. Storage Layer
- **MinIO**: S3-compatible object storage for the lakehouse
- **Iceberg Tables**: Organized in zones (raw, processed, analytics, features)

### 4. Transformation Layer
- **dbt**: SQL-based transformations for analytics and feature engineering
- **ML Features**: Pre-computed features for model training and serving

## Data Flow

### Real-Time Flow
1. Data sources → Kafka topics
2. Spark Streaming reads from Kafka
3. Transformations applied in real-time
4. Results written to Iceberg tables
5. dbt models process for analytics/features

### Batch Flow
1. Scheduled batch jobs read from Iceberg
2. Aggregations and analytics performed
3. Results written to analytics tables
4. ML features updated for model serving

## AI/ML Support

The platform supports AI/ML use cases through:
- **Feature Store**: Pre-computed features in Iceberg tables
- **Real-time Features**: Streaming features for online serving
- **Historical Data**: Time-travel queries for training data
- **Schema Evolution**: Adapt to changing feature requirements
- **Data Quality**: Built-in validation and monitoring


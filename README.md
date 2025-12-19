# AI-Ready Real-Time Data Platform

A production-grade data engineering platform that supports real-time streaming, batch analytics, and ML feature serving from a single lakehouse architecture.

## 🎯 Problem Statement

Modern data platforms need to handle:
- **Real-time data ingestion** from multiple sources (databases, IoT devices, user events)
- **Streaming processing** with low latency requirements
- **Batch analytics** for historical analysis and reporting
- **ML feature engineering** and serving for AI/ML workloads
- **Schema evolution** as data requirements change
- **ACID transactions** for data consistency
- **Time travel queries** for data lineage and debugging

Traditional architectures separate data lakes (for storage) and data warehouses (for analytics), leading to data silos, duplication, and complexity. This platform unifies these capabilities in a single lakehouse architecture.

## 🏗️ Architecture Overview

The platform follows a modern lakehouse architecture combining the scalability of data lakes with the performance and features of data warehouses.

```
┌─────────────────────────────────────────────────────────────┐
│                    Data Sources Layer                        │
│  PostgreSQL (Operational DB) │ IoT Devices │ User Events   │
└──────────────────────┬──────────────────────────────────────┘
                       │
                       ▼
┌─────────────────────────────────────────────────────────────┐
│                  Ingestion Layer (Kafka)                    │
│         Topics: events, transactions, iot-data              │
└──────────────────────┬──────────────────────────────────────┘
                       │
        ┌──────────────┴──────────────┐
        │                             │
        ▼                             ▼
┌──────────────────┐         ┌──────────────────┐
│ Spark Streaming  │         │  Batch Jobs      │
│  (Real-time)     │         │  (Scheduled)     │
└────────┬─────────┘         └────────┬─────────┘
         │                            │
         └────────────┬───────────────┘
                      ▼
         ┌──────────────────────────┐
         │   Apache Iceberg          │
         │   (Lakehouse Tables)      │
         │  - Raw Zone               │
         │  - Processed Zone         │
         │  - Analytics Zone         │
         │  - Features Zone          │
         └────────────┬──────────────┘
                      ▼
         ┌──────────────────────────┐
         │   MinIO (S3-compatible)   │
         │   (Object Storage)        │
         └────────────┬──────────────┘
                      │
         ┌────────────┴────────────┐
         │                         │
         ▼                         ▼
┌──────────────────┐    ┌──────────────────┐
│   dbt Models     │    │  ML Features     │
│ (Transformations)│    │   (Serving)      │
└──────────────────┘    └──────────────────┘
```

### Key Components

1. **Kafka** - Real-time data ingestion and event streaming
2. **Spark Structured Streaming** - Low-latency stream processing
3. **Apache Iceberg** - Open table format with ACID transactions, schema evolution, and time travel
4. **MinIO** - S3-compatible object storage for the lakehouse
5. **PostgreSQL** - Operational source database with CDC support
6. **dbt** - SQL-based transformations for analytics and feature engineering
7. **Python** - Producers, utilities, and orchestration scripts

## 🛠️ Tech Stack

| Component | Technology | Purpose |
|-----------|-----------|---------|
| **Message Queue** | Apache Kafka | Real-time data ingestion |
| **Stream Processing** | Apache Spark Structured Streaming | Real-time data processing |
| **Lakehouse Format** | Apache Iceberg | Table format with ACID guarantees |
| **Object Storage** | MinIO | S3-compatible storage backend |
| **Source Database** | PostgreSQL | Operational database |
| **Transformations** | dbt | SQL-based data transformations |
| **Language** | Python 3.9+ | Application code |
| **Orchestration** | Docker Compose | Local development environment |

## 📊 Data Flow

### Real-Time Streaming Flow

1. **Data Ingestion**
   - Producers publish data to Kafka topics
   - PostgreSQL CDC captures database changes
   - IoT devices and applications send events

2. **Stream Processing**
   - Spark Structured Streaming reads from Kafka
   - Real-time transformations and validations applied
   - Data written to Iceberg tables in MinIO (Raw Zone)

3. **Downstream Processing**
   - dbt models process raw data (Processed Zone)
   - Analytics tables created (Analytics Zone)
   - ML features computed (Features Zone)

### Batch Processing Flow

1. **Scheduled Jobs**
   - Batch processors read from Iceberg tables
   - Historical aggregations and analytics performed
   - Results written to analytics tables

2. **Backfills**
   - Backfill jobs handle historical data migrations
   - Support incremental and full refresh modes
   - Idempotent operations ensure data consistency

### ML Feature Serving Flow

1. **Feature Engineering**
   - dbt models create feature tables
   - Features stored in Iceberg (Features Zone)
   - Support for both batch and streaming features

2. **Feature Serving**
   - Pre-computed features available for model training
   - Real-time features computed on-demand
   - Time-travel queries for historical feature values

## 🤖 AI/ML Use Cases

This platform supports AI/ML workloads through:

### 1. **Feature Store**
- Pre-computed features stored in Iceberg tables
- Support for batch and real-time features
- Feature versioning and lineage tracking

### 2. **Training Data**
- Time-travel queries for historical data snapshots
- Consistent data for model training
- Support for point-in-time feature values

### 3. **Online Serving**
- Low-latency feature access
- Real-time feature computation
- Integration with ML serving systems

### 4. **Data Quality**
- Built-in data validation
- Schema evolution support
- Monitoring and alerting capabilities

### 5. **Experimentation**
- A/B testing support
- Feature experimentation
- Model performance tracking

## 📁 Project Structure

```
ai-ready-real-time-data-platform/
├── README.md                 # This file
├── docker-compose.yml        # Docker orchestration
├── requirements.txt          # Python dependencies
├── Makefile                  # Convenience commands
├── .gitignore               # Git ignore rules
│
├── src/                     # Source code
│   ├── producers/           # Kafka producers
│   │   ├── kafka_producer.py
│   │   └── postgres_cdc_producer.py
│   ├── streaming/           # Spark streaming jobs
│   │   ├── spark_streaming_job.py
│   │   └── stream_processor.py
│   ├── batch/               # Batch processing jobs
│   │   ├── batch_processor.py
│   │   └── backfill_job.py
│   ├── dbt/                # dbt transformations
│   │   ├── models/
│   │   │   ├── staging/    # Staging models
│   │   │   ├── marts/      # Analytics models
│   │   │   └── features/   # ML feature models
│   │   └── dbt_project.yml
│   └── utils/              # Shared utilities
│       ├── config.py
│       ├── logger.py
│       ├── iceberg_client.py
│       └── minio_client.py
│
├── config/                  # Configuration files
│   ├── dbt_profiles.yml
│   ├── spark_config.yaml
│   └── kafka_config.yaml
│
├── scripts/                 # Setup and utility scripts
│   ├── init_postgres.sql
│   └── setup_minio.sh
│
├── tests/                   # Test suite
│   ├── test_producers.py
│   ├── test_streaming.py
│   ├── test_batch.py
│   └── test_utils.py
│
└── docs/                    # Documentation
    ├── ARCHITECTURE.md
    └── SETUP.md
```

## 🚀 Quick Start

### Prerequisites

- Docker and Docker Compose
- Python 3.9+
- Make (optional)

### Setup

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd ai-ready-real-time-data-platform
   ```

2. **Install dependencies**
   ```bash
   pip install -r requirements.txt
   ```

3. **Start services**
   ```bash
   make up
   ```

4. **Setup MinIO buckets**
   ```bash
   bash scripts/setup_minio.sh
   ```

5. **Verify services**
   - Kafka: `localhost:9092`
   - PostgreSQL: `localhost:5432`
   - MinIO Console: `http://localhost:9001`
   - Spark Master UI: `http://localhost:8080`

For detailed setup instructions, see [docs/SETUP.md](docs/SETUP.md).

## 📚 Documentation

- [Architecture Details](docs/ARCHITECTURE.md) - Detailed architecture documentation
- [Setup Guide](docs/SETUP.md) - Complete setup and configuration guide

## 🔧 Development

### Running Jobs

```bash
# Start data producer
make produce-data

# Run streaming job
make stream-process

# Run batch job
make batch-process

# Run dbt transformations
make dbt-run
```

### Testing

```bash
# Run all tests
make test

# Format code
make format

# Lint code
make lint
```

## 🏭 Production Considerations

This platform is designed with production readiness in mind:

- **Scalability**: Horizontal scaling with Spark and Kafka
- **Reliability**: Checkpointing, idempotent operations, error handling
- **Observability**: Structured logging, metrics, monitoring hooks
- **Data Quality**: Validation, schema evolution, time travel
- **Security**: Configurable authentication, encryption support
- **Maintainability**: Clean code structure, comprehensive tests, documentation

## 📝 License

[Add your license here]

## 🤝 Contributing

[Add contributing guidelines here]

## 📧 Contact

[Add contact information here]

---

**Note**: This is a scaffolded project structure. Implementation code will be added incrementally based on requirements.


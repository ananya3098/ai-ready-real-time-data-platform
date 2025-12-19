# Setup Guide

## Prerequisites

- Docker and Docker Compose
- Python 3.9+
- Make (optional, for convenience commands)

## Quick Start

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd ai-ready-real-time-data-platform
   ```

2. **Install Python dependencies**
   ```bash
   pip install -r requirements.txt
   ```

3. **Start all services**
   ```bash
   make up
   # or
   docker-compose up -d
   ```

4. **Setup MinIO buckets**
   ```bash
   bash scripts/setup_minio.sh
   ```

5. **Verify services are running**
   - Kafka: `localhost:9092`
   - PostgreSQL: `localhost:5432`
   - MinIO Console: `http://localhost:9001` (minioadmin/minioadmin)
   - Spark Master UI: `http://localhost:8080`

## Configuration

1. **Configure dbt profiles**
   - Copy `config/dbt_profiles.yml` to `~/.dbt/profiles.yml`
   - Update connection details as needed

2. **Configure Spark**
   - Update `config/spark_config.yaml` with your settings

3. **Configure Kafka**
   - Update `config/kafka_config.yaml` with topic names and settings

## Running Jobs

- **Start data producer**: `make produce-data`
- **Run streaming job**: `make stream-process`
- **Run batch job**: `make batch-process`
- **Run dbt transformations**: `make dbt-run`

## Development

- **Run tests**: `make test`
- **Format code**: `make format`
- **Lint code**: `make lint`

## Troubleshooting

- Check service logs: `make logs`
- Restart services: `make down && make up`
- Clean everything: `make clean`


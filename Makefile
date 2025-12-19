.PHONY: help up down logs clean test lint format

help: ## Show this help message
	@echo 'Usage: make [target]'
	@echo ''
	@echo 'Available targets:'
	@awk 'BEGIN {FS = ":.*?## "} /^[a-zA-Z_-]+:.*?## / {printf "  %-15s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

up: ## Start all services with Docker Compose
	docker-compose up -d
	@echo "Services started. Waiting for services to be ready..."
	@sleep 10
	@echo "Services are ready!"

down: ## Stop all services
	docker-compose down

logs: ## View logs from all services
	docker-compose logs -f

clean: ## Remove all containers, volumes, and networks
	docker-compose down -v
	docker system prune -f

test: ## Run tests
	pytest tests/ -v --cov=src --cov-report=html

lint: ## Run linter
	flake8 src/ tests/
	mypy src/

format: ## Format code with black
	black src/ tests/
	isort src/ tests/

setup: ## Initial setup - create directories and install dependencies
	pip install -r requirements.txt
	@echo "Setup complete!"

produce-data: ## Run data producer
	python src/producers/kafka_producer.py

stream-process: ## Run Spark Structured Streaming job
	spark-submit src/streaming/spark_streaming_job.py

batch-process: ## Run batch processing job
	python src/batch/batch_processor.py

dbt-run: ## Run dbt transformations
	cd src/dbt && dbt run

dbt-test: ## Run dbt tests
	cd src/dbt && dbt test


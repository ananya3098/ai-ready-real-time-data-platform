#!/bin/bash
# Setup script for MinIO buckets
# Creates necessary buckets for the lakehouse

echo "Setting up MinIO buckets..."

# Wait for MinIO to be ready
until mc alias set minio http://localhost:9000 minioadmin minioadmin; do
  echo "Waiting for MinIO..."
  sleep 2
done

# Create buckets
mc mb minio/lakehouse --ignore-existing
mc mb minio/lakehouse/raw --ignore-existing
mc mb minio/lakehouse/processed --ignore-existing
mc mb minio/lakehouse/analytics --ignore-existing
mc mb minio/lakehouse/features --ignore-existing
mc mb minio/lakehouse/checkpoints --ignore-existing

echo "MinIO buckets created successfully!"


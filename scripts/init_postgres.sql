-- PostgreSQL Initialization Script
-- Creates schemas and sample tables for the operational database

-- Create schemas
CREATE SCHEMA IF NOT EXISTS operational;
CREATE SCHEMA IF NOT EXISTS analytics;

-- Sample operational tables
CREATE TABLE IF NOT EXISTS operational.users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS operational.orders (
    order_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES operational.users(user_id),
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS operational.events (
    event_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES operational.users(user_id),
    event_type VARCHAR(50) NOT NULL,
    event_data JSONB,
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create indexes
CREATE INDEX IF NOT EXISTS idx_orders_user_id ON operational.orders(user_id);
CREATE INDEX IF NOT EXISTS idx_events_user_id ON operational.events(user_id);
CREATE INDEX IF NOT EXISTS idx_events_timestamp ON operational.events(event_timestamp);


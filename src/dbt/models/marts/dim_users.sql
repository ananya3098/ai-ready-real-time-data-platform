-- Dimension table for users
-- TODO: Implement dimension table transformation
-- Create user dimension with SCD Type 2 support

SELECT
    *
FROM {{ ref('stg_users') }}


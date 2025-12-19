-- Fact table for user events
-- TODO: Implement fact table transformation
-- Aggregate and enrich user event data

SELECT
    *
FROM {{ ref('stg_events') }}


-- Staging model for events
-- TODO: Implement staging transformation
-- Clean and standardize raw event data

SELECT
    *
FROM {{ source('raw', 'events') }}


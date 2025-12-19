-- Staging model for users
-- TODO: Implement staging transformation
-- Clean and standardize raw user data

SELECT
    *
FROM {{ source('raw', 'users') }}


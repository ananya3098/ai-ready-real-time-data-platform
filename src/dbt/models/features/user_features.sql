-- ML Feature Table: User Features
-- TODO: Implement feature engineering for ML models
-- Create user-level features for model training and serving

SELECT
    *
FROM {{ ref('fct_user_events') }}


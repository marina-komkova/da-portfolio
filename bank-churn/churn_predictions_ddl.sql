CREATE TABLE IF NOT EXISTS churn_predictions (
    Client_ID String,
    Predicted_Churn_Prob Float32,
    Card_Category LowCardinality(String),
    Income_Category LowCardinality(String),
    Credit_Limit_Change_YoY Float32,
    Customer_Satisfaction_Score Float32,
    created_at DateTime DEFAULT now()
)
ENGINE = MergeTree()
ORDER BY Client_ID;

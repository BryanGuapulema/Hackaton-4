CREATE DATABASE IF NOT EXISTS demo_retail;
USE demo_retail;

CREATE TABLE IF NOT EXISTS retail_transactions (
  transaction_id   VARCHAR(50) PRIMARY KEY,
  category         VARCHAR(100),
  item             VARCHAR(150),
  price_per_unit   DECIMAL(10,2),
  quantity         DECIMAL(10,2),
  total_spent      DECIMAL(10,2),
  payment_method   VARCHAR(50),
  location         VARCHAR(50),
  transaction_date DATE,
  discount_applied INT,
  customer         VARCHAR(120)
);


CREATE PIPELINE pipe_retail AS
LOAD DATA S3 's3://h4-data/Retail_Store_Details_TDP_TDS.csv'
CONFIG '{"region":"us-east-1"}'
CREDENTIALS '{
  "aws_access_key_id":"aws_access_key_id",
  "aws_secret_access_key":"TNSdv6+aws_secret_access_key"
}'
BATCH_INTERVAL 45000
DISABLE OUT_OF_ORDER OPTIMIZATION
DISABLE OFFSETS METADATA GC
SKIP DUPLICATE KEY ERRORS
INTO TABLE retail_transactions
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' 
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(transaction_id, category, item, price_per_unit, quantity, total_spent,
 payment_method, location, @trans_date, discount_applied, customer)
SET transaction_date = STR_TO_DATE(@trans_date, '%Y-%m-%d');

START PIPELINE pipe_retail;


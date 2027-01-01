CREATE DATABASE IF NOT EXISTS sephora_retail;
USE sephora_retail;

DROP TABLE IF EXISTS raw_sephora_products;

CREATE TABLE raw_sephora_products(
    product_id VARCHAR(50),
    product_name TEXT,
    brand_id INT,
    brand_name VARCHAR(255),
    loves_count INT,
    rating VARCHAR(20),
    reviews VARCHAR(20),
    size VARCHAR(100),
    variation_type VARCHAR(100),
    variation_value TEXT,
    variation_desc TEXT,
    ingredients LONGTEXT,
    price_usd DECIMAL(10, 2),
    value_price_usd VARCHAR(20),
    sale_price_usd VARCHAR(20),
    limited_edition INT,
    new_flag INT,
    online_only INT,
    out_of_stock INT,
    sephora_exclusive INT,
    highlights TEXT,
    primary_category VARCHAR(100),
    secondary_category VARCHAR(100),
    tertiary_category VARCHAR(100),
    child_count INT,
    child_max_price VARCHAR(20),
    child_min_price VARCHAR(20)
);

SET GLOBAL local_infile = 1;
LOAD DATA LOCAL INFILE 'path/to/product_info.csv' 
INTO TABLE raw_sephora_products 
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT COUNT(*)
FROM raw_sephora_products;

SELECT * FROM raw_sephora_products LIMIT 10;
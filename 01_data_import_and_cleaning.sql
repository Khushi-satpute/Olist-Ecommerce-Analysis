CREATE DATABASE IF NOT EXISTS ecommerce_analytics;
USE ecommerce_analytics;
CREATE TABLE IF NOT EXISTS olist_customers_dataset (
    customer_id VARCHAR(50),
    customer_unique_id VARCHAR(50),
    customer_zip_code_prefix INT,
    customer_city TEXT,
    customer_state VARCHAR(10)
);

SHOW VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = 1;

LOAD DATA LOCAL INFILE
'C:/Users/ASUS/Desktop/trainlyzeINternship/olist_customers_dataset.csv'
INTO TABLE olist_customers_dataset
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(customer_id, customer_unique_id, customer_zip_code_prefix,
 customer_city, customer_state);
 SELECT COUNT(*)
FROM olist_customers_dataset;
DESCRIBE olist_customers_dataset;
SHOW COLUMNS FROM olist_customers_dataset;
 SELECT COUNT(*) AS total_customers
FROM olist_customers_dataset;
CREATE TABLE  IF NOT EXISTS olist_orders_dataset (
    order_id TEXT,
    customer_id TEXT,
    order_status TEXT,
    order_purchase_timestamp TEXT,
    order_approved_at TEXT,
    order_delivered_carrier_date TEXT,
    order_delivered_customer_date TEXT,
    order_estimated_delivery_date TEXT
);
LOAD DATA LOCAL INFILE
'C:/Users/ASUS/Desktop/trainlyzeINternship/olist_orders_dataset.csv'
INTO TABLE olist_orders_dataset
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(order_id, customer_id, order_status,
 order_purchase_timestamp, order_approved_at,
 order_delivered_carrier_date,
 order_delivered_customer_date,
 order_estimated_delivery_date);
 SELECT COUNT(*) FROM olist_orders_dataset;
 CREATE TABLE IF NOT EXISTS  olist_order_items_dataset (
    order_id TEXT,
    order_item_id INT,
    product_id TEXT,
    seller_id TEXT,
    shipping_limit_date TEXT,
    price DECIMAL(10,2),
    freight_value DECIMAL(10,2)
);
LOAD DATA LOCAL INFILE
'C:/Users/ASUS/Desktop/trainlyzeINternship/olist_order_items_dataset.csv'
INTO TABLE olist_order_items_dataset
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(order_id, order_item_id, product_id, seller_id,
 shipping_limit_date, price, freight_value);
 SELECT COUNT(*) 
FROM olist_order_items_dataset;
CREATE TABLE IF NOT EXISTS olist_products_dataset (
    product_id TEXT,
    product_category_name TEXT,
    product_name_lenght INT,
    product_description_lenght INT,
    product_photos_qty INT,
    product_weight_g INT,
    product_length_cm INT,
    product_height_cm INT,
    product_width_cm INT
);

 SELECT COUNT(*) FROM olist_products_dataset;
 SELECT COUNT(*) AS product_rows
FROM ecommerce_analytics.olist_products_dataset;
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT product_id) AS unique_products
FROM ecommerce_analytics.olist_products_dataset;
SELECT COUNT(*) 
FROM olist_products_dataset;

 SET GLOBAL local_infile = ON;
 SHOW GLOBAL VARIABLES LIKE 'local_infile';
 SELECT @@local_infile;
 LOAD DATA LOCAL INFILE
'C:/Users/ASUS/Desktop/trainlyzeINternship/olist_products_dataset.csv'
INTO TABLE olist_products_dataset
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(product_id, product_category_name,
 product_name_lenght, product_description_lenght,
 product_photos_qty, product_weight_g,
 product_length_cm, product_height_cm,
 product_width_cm);
 CREATE TABLE  IF NOT EXISTS olist_order_payments_dataset (
    order_id TEXT,
    payment_sequential INT,
    payment_type TEXT,
    payment_installments INT,
    payment_value DECIMAL(10,2)
);
LOAD DATA LOCAL INFILE
'C:/Users/ASUS/Desktop/trainlyzeINternship/olist_order_payments_dataset.csv'
INTO TABLE olist_order_payments_dataset
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(order_id, payment_sequential, payment_type,
 payment_installments, payment_value);
 SELECT COUNT(*) FROM olist_order_payments_dataset;
 CREATE TABLE IF NOT EXISTS  olist_order_reviews_dataset (
    review_id TEXT,
    order_id TEXT,
    review_score INT,
    review_comment_title TEXT,
    review_comment_message TEXT,
    review_creation_date TEXT,
    review_answer_timestamp TEXT
);
LOAD DATA LOCAL INFILE
'C:/Users/ASUS/Desktop/trainlyzeINternship/olist_order_reviews_dataset.csv'
INTO TABLE olist_order_reviews_dataset
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(review_id, order_id, review_score,
 review_comment_title, review_comment_message,
 review_creation_date, review_answer_timestamp);
 SELECT COUNT(*) FROM olist_order_reviews_dataset;
 CREATE TABLE IF NOT EXISTS  olist_sellers_dataset (
    seller_id TEXT,
    seller_zip_code_prefix INT,
    seller_city TEXT,
    seller_state TEXT
);
LOAD DATA LOCAL INFILE
'C:/Users/ASUS/Desktop/trainlyzeINternship/olist_sellers_dataset.csv'
INTO TABLE olist_sellers_dataset
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(seller_id, seller_zip_code_prefix, seller_city, seller_state);
SELECT COUNT(*) FROM olist_sellers_dataset;

CREATE TABLE IF NOT EXISTS product_category_name_translation (
    product_category_name TEXT,
    product_category_name_english TEXT
);
LOAD DATA LOCAL INFILE
'C:/Users/ASUS/Desktop/trainlyzeINternship/product_category_name_translation.csv'
INTO TABLE product_category_name_translation
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(product_category_name, product_category_name_english);
SELECT COUNT(*) FROM product_category_name_translation;
CREATE TABLE IF NOT EXISTS olist_geolocation_dataset (
    geolocation_zip_code_prefix INT,
    geolocation_lat DECIMAL(10,7),
    geolocation_lng DECIMAL(10,7),
    geolocation_city TEXT,
    geolocation_state TEXT
);
LOAD DATA LOCAL INFILE
'C:/Users/ASUS/Desktop/trainlyzeINternship/olist_geolocation_dataset.csv'
INTO TABLE olist_geolocation_dataset
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(geolocation_zip_code_prefix, geolocation_lat,
 geolocation_lng, geolocation_city, geolocation_state);
 SELECT COUNT(*) FROM olist_geolocation_dataset;
 SELECT
    COUNT(*) AS total_rows,
    SUM(order_id IS NULL) AS missing_order_id,
    SUM(customer_id IS NULL) AS missing_customer_id,
    SUM(order_status IS NULL) AS missing_status
FROM olist_orders_dataset;
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT order_id) AS unique_order_ids
FROM olist_orders_dataset;
SELECT
    COUNT(*) AS total_rows,
    SUM(customer_id IS NULL) AS missing_customer_id,
    SUM(customer_unique_id IS NULL) AS missing_unique_id,
    SUM(customer_city IS NULL) AS missing_city,
    SUM(customer_state IS NULL) AS missing_state
FROM olist_customers_dataset;
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT customer_id) AS unique_customer_ids
FROM olist_customers_dataset;
SELECT
    COUNT(*) AS total_rows,
    SUM(order_id IS NULL) AS missing_order_id,
    SUM(product_id IS NULL) AS missing_product_id,
    SUM(seller_id IS NULL) AS missing_seller_id,
    SUM(price IS NULL) AS missing_price,
    SUM(freight_value IS NULL) AS missing_freight
FROM olist_order_items_dataset;
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT CONCAT(order_id, '-', order_item_id)) AS unique_order_items
FROM olist_order_items_dataset;
SELECT
    COUNT(*) AS total_rows,
    SUM(product_id IS NULL) AS missing_product_id,
    SUM(product_category_name IS NULL) AS missing_category,
    SUM(product_weight_g IS NULL) AS missing_weight
FROM olist_products_dataset;
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT product_id) AS unique_product_ids
FROM olist_products_dataset;
SELECT
    COUNT(*) AS total_rows,
    SUM(order_id IS NULL) AS missing_order_id,
    SUM(payment_type IS NULL) AS missing_payment_type,
    SUM(payment_value IS NULL) AS missing_payment_value
FROM olist_order_payments_dataset;
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT CONCAT(order_id, '-', payment_sequential)) AS unique_payments
FROM olist_order_payments_dataset;
SELECT
    COUNT(*) AS total_rows,
    SUM(review_id IS NULL) AS missing_review_id,
    SUM(order_id IS NULL) AS missing_order_id,
    SUM(review_score IS NULL) AS missing_review_score
FROM olist_order_reviews_dataset;
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT review_id) AS unique_review_ids
FROM olist_order_reviews_dataset;
SELECT
    review_id,
    COUNT(*) AS occurrences
FROM olist_order_reviews_dataset
GROUP BY review_id
HAVING COUNT(*) > 1
ORDER BY occurrences DESC
LIMIT 10;
SELECT *
FROM olist_order_reviews_dataset
WHERE review_id = 'c444278834184f72b1484dfe47de7f97';
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT CONCAT(review_id, '-', order_id)) AS unique_review_order_pairs
FROM olist_order_reviews_dataset;
SELECT
    COUNT(*) AS total_rows,
    SUM(seller_id IS NULL) AS missing_seller_id,
    SUM(seller_city IS NULL) AS missing_city,
    SUM(seller_state IS NULL) AS missing_state
FROM olist_sellers_dataset;
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT seller_id) AS unique_seller_ids
FROM olist_sellers_dataset;
SELECT
    COUNT(*) AS total_rows,
    SUM(product_category_name IS NULL) AS missing_category,
    SUM(product_category_name_english IS NULL) AS missing_english_name
FROM product_category_name_translation;
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT product_category_name) AS unique_categories
FROM product_category_name_translation;
SELECT
    COUNT(*) AS total_rows,
    SUM(geolocation_zip_code_prefix IS NULL) AS missing_zip,
    SUM(geolocation_lat IS NULL) AS missing_latitude,
    SUM(geolocation_lng IS NULL) AS missing_longitude,
    SUM(geolocation_city IS NULL) AS missing_city,
    SUM(geolocation_state IS NULL) AS missing_state
FROM olist_geolocation_dataset;
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT CONCAT(
        geolocation_zip_code_prefix, '-',
        geolocation_lat, '-',
        geolocation_lng
    )) AS unique_locations
FROM olist_geolocation_dataset;
SELECT
    geolocation_zip_code_prefix,
    geolocation_lat,
    geolocation_lng,
    geolocation_city,
    geolocation_state,
    COUNT(*) AS occurrences
FROM olist_geolocation_dataset
GROUP BY
    geolocation_zip_code_prefix,
    geolocation_lat,
    geolocation_lng,
    geolocation_city,
    geolocation_state
HAVING COUNT(*) > 1
ORDER BY occurrences DESC
LIMIT 10;
SELECT
    geolocation_zip_code_prefix,
    COUNT(DISTINCT CONCAT(
        geolocation_lat, ',',
        geolocation_lng
    )) AS different_coordinates
FROM olist_geolocation_dataset
GROUP BY geolocation_zip_code_prefix
HAVING COUNT(DISTINCT CONCAT(
    geolocation_lat, ',',
    geolocation_lng
)) > 1
ORDER BY different_coordinates DESC
LIMIT 10;
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT CONCAT(
        geolocation_zip_code_prefix, '|',
        geolocation_lat, '|',
        geolocation_lng, '|',
        geolocation_city, '|',
        geolocation_state
    )) AS unique_records
FROM olist_geolocation_dataset;
SELECT COUNT(*) AS unmatched_orders
FROM olist_orders_dataset o
LEFT JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;
SELECT COUNT(*) AS unmatched_order_items
FROM olist_order_items_dataset oi
LEFT JOIN olist_orders_dataset o
    ON oi.order_id = o.order_id
WHERE o.order_id IS NULL;
SELECT COUNT(*) AS unmatched_products
FROM olist_order_items_dataset oi
LEFT JOIN olist_products_dataset p
    ON oi.product_id = p.product_id
WHERE p.product_id IS NULL;
SELECT COUNT(*) AS unmatched_sellers
FROM olist_order_items_dataset oi
LEFT JOIN olist_sellers_dataset s
    ON oi.seller_id = s.seller_id
WHERE s.seller_id IS NULL;
SELECT COUNT(*) AS unmatched_payments
FROM olist_order_payments_dataset p
LEFT JOIN olist_orders_dataset o
    ON p.order_id = o.order_id
WHERE o.order_id IS NULL;
SELECT COUNT(*) AS unmatched_reviews
FROM olist_order_reviews_dataset r
LEFT JOIN olist_orders_dataset o
    ON r.order_id = o.order_id
WHERE o.order_id IS NULL;
SELECT COUNT(*) AS unmatched_categories
FROM olist_products_dataset p
LEFT JOIN product_category_name_translation t
    ON p.product_category_name = t.product_category_name
WHERE p.product_category_name IS NOT NULL
  AND p.product_category_name <> ''
  AND t.product_category_name IS NULL;
  SELECT DISTINCT p.product_category_name
FROM olist_products_dataset p
LEFT JOIN product_category_name_translation t
    ON p.product_category_name = t.product_category_name
WHERE p.product_category_name IS NOT NULL
  AND p.product_category_name <> ''
  AND t.product_category_name IS NULL;
SELECT
    product_category_name,
    COUNT(*) AS product_count
FROM olist_products_dataset
WHERE product_category_name IN (
    'pc_gamer',
    'portateis_cozinha_e_preparadores_de_alimentos'
)
GROUP BY product_category_name;
SELECT
    COUNT(*) AS total_rows,
    COUNT(customer_id) AS non_null_ids,
    COUNT(DISTINCT customer_id) AS unique_ids
FROM olist_customers_dataset;
SELECT
    COUNT(*) AS total_rows,
    COUNT(order_id) AS non_null_ids,
    COUNT(DISTINCT order_id) AS unique_ids
FROM olist_orders_dataset;
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT CONCAT(order_id, '-', order_item_id)) AS unique_combinations
FROM olist_order_items_dataset;
SELECT
    COUNT(*) AS total_rows,
    COUNT(product_id) AS non_null_ids,
    COUNT(DISTINCT product_id) AS unique_ids
FROM olist_products_dataset;
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT CONCAT(order_id, '-', payment_sequential)) AS unique_combinations
FROM olist_order_payments_dataset;
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT CONCAT(review_id, '-', order_id)) AS unique_combinations
FROM olist_order_reviews_dataset;
SELECT
    COUNT(*) AS total_rows,
    COUNT(seller_id) AS non_null_ids,
    COUNT(DISTINCT seller_id) AS unique_ids
FROM olist_sellers_dataset;
SELECT
    COUNT(*) AS total_rows,
    COUNT(product_category_name) AS non_null_ids,
    COUNT(DISTINCT product_category_name) AS unique_ids
FROM product_category_name_translation;
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT CONCAT(
        geolocation_zip_code_prefix, '|',
        geolocation_lat, '|',
        geolocation_lng, '|',
        geolocation_city, '|',
        geolocation_state
    )) AS unique_rows
FROM olist_geolocation_dataset;
ALTER TABLE olist_customers_dataset
MODIFY customer_id VARCHAR(50) NOT NULL;
ALTER TABLE olist_customers_dataset
ADD PRIMARY KEY (customer_id);
DESCRIBE olist_orders_dataset;
ALTER TABLE olist_orders_dataset
MODIFY order_id VARCHAR(50) NOT NULL;
ALTER TABLE olist_orders_dataset
ADD PRIMARY KEY (order_id);
DESCRIBE olist_order_items_dataset;
ALTER TABLE olist_order_items_dataset
MODIFY order_id VARCHAR(50) NOT NULL;
ALTER TABLE olist_order_items_dataset
MODIFY order_item_id INT NOT NULL;
ALTER TABLE olist_order_items_dataset
ADD PRIMARY KEY (order_id, order_item_id);
DESCRIBE olist_products_dataset;
ALTER TABLE olist_products_dataset
MODIFY product_id VARCHAR(50) NOT NULL;
ALTER TABLE olist_products_dataset
ADD PRIMARY KEY (product_id);
DESCRIBE olist_order_payments_dataset;
ALTER TABLE olist_order_payments_dataset
MODIFY order_id VARCHAR(50) NOT NULL;
ALTER TABLE olist_order_payments_dataset
MODIFY payment_sequential INT NOT NULL;
ALTER TABLE olist_order_payments_dataset
ADD PRIMARY KEY (order_id, payment_sequential);
DESCRIBE olist_order_reviews_dataset;
ALTER TABLE olist_order_reviews_dataset
MODIFY review_id VARCHAR(50) NOT NULL;
ALTER TABLE olist_order_reviews_dataset
MODIFY order_id VARCHAR(50) NOT NULL;
ALTER TABLE olist_order_reviews_dataset
ADD PRIMARY KEY (review_id, order_id);
DESCRIBE olist_sellers_dataset;
ALTER TABLE olist_sellers_dataset
MODIFY seller_id VARCHAR(50) NOT NULL;
ALTER TABLE olist_sellers_dataset
ADD PRIMARY KEY (seller_id);
DESCRIBE product_category_name_translation;
ALTER TABLE product_category_name_translation
MODIFY product_category_name VARCHAR(100) NOT NULL;
ALTER TABLE olist_orders_dataset
MODIFY customer_id VARCHAR(50) NOT NULL;
ALTER TABLE olist_orders_dataset
ADD CONSTRAINT fk_orders_customers
FOREIGN KEY (customer_id)
REFERENCES olist_customers_dataset(customer_id);
DESCRIBE olist_order_items_dataset;
ALTER TABLE olist_order_items_dataset
ADD CONSTRAINT fk_items_orders
FOREIGN KEY (order_id)
REFERENCES olist_orders_dataset(order_id);
DESCRIBE olist_order_items_dataset;
ALTER TABLE olist_order_items_dataset
MODIFY product_id VARCHAR(50) NOT NULL;
ALTER TABLE olist_order_items_dataset
ADD CONSTRAINT fk_items_products
FOREIGN KEY (product_id)
REFERENCES olist_products_dataset(product_id);
DESCRIBE olist_order_items_dataset;
ALTER TABLE olist_order_items_dataset
MODIFY seller_id VARCHAR(50) NOT NULL;
ALTER TABLE olist_order_items_dataset
ADD CONSTRAINT fk_items_sellers
FOREIGN KEY (seller_id)
REFERENCES olist_sellers_dataset(seller_id);
DESCRIBE olist_order_payments_dataset;
ALTER TABLE olist_order_payments_dataset
ADD CONSTRAINT fk_payments_orders
FOREIGN KEY (order_id)
REFERENCES olist_orders_dataset(order_id);
DESCRIBE olist_order_reviews_dataset;
ALTER TABLE olist_order_reviews_dataset
ADD CONSTRAINT fk_reviews_orders
FOREIGN KEY (order_id)
REFERENCES olist_orders_dataset(order_id);
DESCRIBE olist_products_dataset;
ALTER TABLE olist_products_dataset
MODIFY product_category_name VARCHAR(100) NULL;
SELECT DISTINCT p.product_category_name
FROM olist_products_dataset p
LEFT JOIN product_category_name_translation t
    ON p.product_category_name = t.product_category_name
WHERE p.product_category_name IS NOT NULL
  AND p.product_category_name <> ''
  AND t.product_category_name IS NULL;
  INSERT INTO product_category_name_translation
(product_category_name, product_category_name_english)
VALUES
('pc_gamer', 'pc_gamer'),
('portateis_cozinha_e_preparadores_de_alimentos',
 'portateis_cozinha_e_preparadores_de_alimentos');
SHOW CREATE TABLE product_category_name_translation;
ALTER TABLE product_category_name_translation
ADD PRIMARY KEY (product_category_name);
INSERT INTO product_category_name_translation
(product_category_name, product_category_name_english)
VALUES
('', 'Unknown');
ALTER TABLE olist_products_dataset
ADD CONSTRAINT fk_products_category
FOREIGN KEY (product_category_name)
REFERENCES product_category_name_translation(product_category_name);
SELECT
    p.product_category_name,
    COUNT(*) AS product_count
FROM olist_products_dataset p
LEFT JOIN product_category_name_translation t
    ON p.product_category_name = t.product_category_name
WHERE t.product_category_name IS NULL
GROUP BY p.product_category_name;
SELECT
    COUNT(*) AS total_products,
    SUM(product_category_name IS NULL) AS null_categories,
    SUM(product_category_name = '') AS blank_categories
FROM olist_products_dataset;
SELECT
    TABLE_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'ecommerce_analytics'
AND REFERENCED_TABLE_NAME IS NOT NULL;
DESCRIBE olist_orders_dataset;
SELECT
    order_purchase_timestamp,
    order_approved_at,
    order_delivered_carrier_date,
    order_delivered_customer_date,
    order_estimated_delivery_date
FROM olist_orders_dataset
LIMIT 5;
SELECT
    COUNT(*) AS total_rows,
    SUM(order_purchase_timestamp IS NOT NULL
        AND STR_TO_DATE(order_purchase_timestamp, '%Y-%m-%d %H:%i:%s') IS NULL) AS invalid_purchase_dates,
    SUM(order_approved_at IS NOT NULL
        AND STR_TO_DATE(order_approved_at, '%Y-%m-%d %H:%i:%s') IS NULL) AS invalid_approval_dates
FROM olist_orders_dataset;
SELECT
    COUNT(*) AS total_rows,
    SUM(order_approved_at IS NULL) AS null_approval_dates,
    SUM(order_approved_at = '') AS blank_approval_dates
FROM olist_orders_dataset;
SELECT
    COUNT(*) AS total_rows,
    SUM(order_delivered_carrier_date = '') AS blank_carrier_dates,
    SUM(order_delivered_customer_date = '') AS blank_customer_dates,
    SUM(order_estimated_delivery_date = '') AS blank_estimated_dates
FROM olist_orders_dataset;
SELECT
    SUM(order_delivered_carrier_date <> ''
        AND STR_TO_DATE(order_delivered_carrier_date, '%Y-%m-%d %H:%i:%s') IS NULL) AS invalid_carrier_dates,

    SUM(order_delivered_customer_date <> ''
        AND STR_TO_DATE(order_delivered_customer_date, '%Y-%m-%d %H:%i:%s') IS NULL) AS invalid_customer_dates,

    SUM(order_estimated_delivery_date <> ''
        AND STR_TO_DATE(order_estimated_delivery_date, '%Y-%m-%d %H:%i:%s') IS NULL) AS invalid_estimated_dates
FROM olist_orders_dataset;

CREATE TABLE IF NOT EXISTS ecommerce_analytics.orders_cleaned AS
SELECT *
FROM ecommerce_analytics.olist_orders_dataset;
SELECT COUNT(*) AS total_rows
FROM ecommerce_analytics.orders_cleaned;
DESCRIBE orders_cleaned;
ALTER TABLE orders_cleaned
ADD PRIMARY KEY (order_id);
SET SQL_SAFE_UPDATES = 0;
UPDATE orders_cleaned
SET
    order_approved_at = NULLIF(order_approved_at, ''),
    order_delivered_carrier_date = NULLIF(order_delivered_carrier_date, ''),
    order_delivered_customer_date = NULLIF(order_delivered_customer_date, ''),
    order_estimated_delivery_date = NULLIF(order_estimated_delivery_date, ''),
    order_purchase_timestamp = NULLIF(order_purchase_timestamp, '');
SET SQL_SAFE_UPDATES = 1;
SELECT
    SUM(order_approved_at IS NULL) AS null_approval_dates,
    SUM(order_delivered_carrier_date IS NULL) AS null_carrier_dates,
    SUM(order_delivered_customer_date IS NULL) AS null_customer_dates
FROM orders_cleaned;

ALTER TABLE orders_cleaned
MODIFY order_purchase_timestamp DATETIME NULL,
MODIFY order_approved_at DATETIME NULL,
MODIFY order_delivered_carrier_date DATETIME NULL,
MODIFY order_delivered_customer_date DATETIME NULL,
MODIFY order_estimated_delivery_date DATETIME NULL;
DESCRIBE orders_cleaned;
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT order_id) AS unique_orders
FROM orders_cleaned;
DESCRIBE olist_customers_dataset;
DESCRIBE olist_order_reviews_dataset;
SELECT
    review_creation_date,
    review_answer_timestamp
FROM olist_order_reviews_dataset
LIMIT 5;
SELECT
    COUNT(*) AS total_rows,
    SUM(review_creation_date IS NULL) AS null_creation_dates,
    SUM(review_creation_date = '') AS blank_creation_dates,
    SUM(review_answer_timestamp IS NULL) AS null_answer_dates,
    SUM(review_answer_timestamp = '') AS blank_answer_dates
FROM olist_order_reviews_dataset;
SELECT
    SUM(STR_TO_DATE(review_creation_date, '%Y-%m-%d %H:%i:%s') IS NULL) AS invalid_creation_dates,
    SUM(STR_TO_DATE(review_answer_timestamp, '%Y-%m-%d %H:%i:%s') IS NULL) AS invalid_answer_dates
FROM olist_order_reviews_dataset;
SELECT
    review_id,
    order_id,
    review_creation_date,
    review_answer_timestamp
FROM olist_order_reviews_dataset
WHERE STR_TO_DATE(review_creation_date, '%Y-%m-%d %H:%i:%s') IS NULL
   OR STR_TO_DATE(review_answer_timestamp, '%Y-%m-%d %H:%i:%s') IS NULL;

   
SELECT *
FROM olist_order_reviews_dataset
WHERE review_id = '636b237e87574ba29654deaba9eb9797';
CREATE TABLE IF NOT EXISTS reviews_cleaned AS
SELECT *
FROM olist_order_reviews_dataset;
ALTER TABLE reviews_cleaned
ADD PRIMARY KEY (review_id, order_id);
UPDATE reviews_cleaned
SET
    review_creation_date = NULL,
    review_answer_timestamp = NULL
WHERE review_id = '636b237e87574ba29654deaba9eb9797'
AND order_id = 'd7361a834a2dd8db2f6f133ce291ab6b';
ALTER TABLE reviews_cleaned
MODIFY review_creation_date DATETIME NULL,
MODIFY review_answer_timestamp DATETIME NULL;
DESCRIBE reviews_cleaned;
SELECT
    COUNT(*) AS total_rows,
    SUM(review_creation_date IS NULL) AS null_creation_dates,
    SUM(review_answer_timestamp IS NULL) AS null_answer_dates
FROM reviews_cleaned;
SELECT
    COUNT(*) AS total_products,
    SUM(product_weight_g < 0) AS negative_weights,
    SUM(product_length_cm < 0) AS negative_lengths,
    SUM(product_height_cm < 0) AS negative_heights,
    SUM(product_width_cm < 0) AS negative_widths
FROM olist_products_dataset;

SELECT
    COUNT(*) AS total_products,
    SUM(product_weight_g IS NULL) AS missing_weight,
    SUM(product_length_cm IS NULL) AS missing_length,
    SUM(product_height_cm IS NULL) AS missing_height,
    SUM(product_width_cm IS NULL) AS missing_width
FROM olist_products_dataset;
SELECT
    COUNT(*) AS total_items,
    SUM(price < 0) AS negative_prices,
    SUM(freight_value < 0) AS negative_freight,
    SUM(price = 0) AS zero_prices,
    SUM(freight_value = 0) AS zero_freight
FROM olist_order_items_dataset;
SELECT
    COUNT(*) AS total_payments,
    SUM(payment_value < 0) AS negative_payments,
    SUM(payment_value = 0) AS zero_payments,
    SUM(payment_installments < 0) AS negative_installments
FROM olist_order_payments_dataset;
SELECT *
FROM olist_order_payments_dataset
WHERE payment_value = 0;
SELECT
    COUNT(*) AS total_payments,
    SUM(payment_type IS NULL) AS null_payment_types,
    SUM(payment_type = '') AS blank_payment_types,
    SUM(payment_type = 'not_defined') AS undefined_payment_types
FROM olist_order_payments_dataset;
SELECT
    COUNT(*) AS total_reviews,
    SUM(review_score < 1 OR review_score > 5) AS invalid_scores,
    SUM(review_score IS NULL) AS missing_scores
FROM olist_order_reviews_dataset;
SELECT
    order_status,
    COUNT(*) AS total_orders
FROM olist_orders_dataset
GROUP BY order_status
ORDER BY total_orders DESC;
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT order_id) AS unique_orders
FROM orders_cleaned;
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT CONCAT(review_id, '-', order_id)) AS unique_reviews
FROM reviews_cleaned;
SELECT
    COUNT(*) AS total_customers,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM olist_customers_dataset;
SELECT
    COUNT(*) AS total_items,
    COUNT(DISTINCT CONCAT(order_id, '-', order_item_id)) AS unique_items
FROM olist_order_items_dataset;
SELECT
    COUNT(*) AS total_products,
    COUNT(DISTINCT product_id) AS unique_products
FROM olist_products_dataset;
SELECT
    COUNT(*) AS total_sellers,
    COUNT(DISTINCT seller_id) AS unique_sellers
FROM olist_sellers_dataset;
SELECT
    COUNT(*) AS total_payments,
    COUNT(DISTINCT CONCAT(order_id, '-', payment_sequential)) AS unique_payments
FROM olist_order_payments_dataset;
SELECT
    COUNT(*) AS total_categories,
    COUNT(DISTINCT product_category_name) AS unique_categories
FROM product_category_name_translation;
SELECT
    COUNT(*) AS total_rows,
    SUM(geolocation_zip_code_prefix IS NULL) AS missing_zip,
    SUM(geolocation_lat IS NULL) AS missing_latitude,
    SUM(geolocation_lng IS NULL) AS missing_longitude,
    SUM(geolocation_city IS NULL) AS missing_city,
    SUM(geolocation_state IS NULL) AS missing_state
FROM olist_geolocation_dataset;
SELECT
    COUNT(*) AS total_rows,
    SUM(geolocation_lat < -90 OR geolocation_lat > 90) AS invalid_latitudes,
    SUM(geolocation_lng < -180 OR geolocation_lng > 180) AS invalid_longitudes
FROM olist_geolocation_dataset;
SELECT
    COUNT(*) AS total_customers,
    SUM(TRIM(customer_city) = '') AS blank_cities,
    SUM(TRIM(customer_state) = '') AS blank_states
FROM olist_customers_dataset;
SELECT
    COUNT(*) AS total_sellers,
    SUM(TRIM(seller_city) = '') AS blank_cities,
    SUM(TRIM(seller_state) = '') AS blank_states
FROM olist_sellers_dataset;
SELECT
    COUNT(*) AS total_products,
    SUM(product_category_name IS NULL) AS null_categories,
    SUM(TRIM(product_category_name) = '') AS blank_categories
FROM olist_products_dataset;
SELECT *
FROM product_category_name_translation
WHERE product_category_name = '';
SELECT
    COUNT(*) AS total_products,
    SUM(product_id IS NULL) AS null_product_ids,
    SUM(TRIM(product_id) = '') AS blank_product_ids
FROM olist_products_dataset;
SELECT
    COUNT(*) AS total_orders,
    SUM(TRIM(order_id) = '') AS blank_order_ids,
    SUM(TRIM(customer_id) = '') AS blank_customer_ids
FROM olist_orders_dataset;
SELECT
    COUNT(*) AS total_items,
    SUM(TRIM(order_id) = '') AS blank_order_ids,
    SUM(TRIM(product_id) = '') AS blank_product_ids,
    SUM(TRIM(seller_id) = '') AS blank_seller_ids
FROM olist_order_items_dataset;
SELECT
    COUNT(*) AS total_payments,
    SUM(TRIM(order_id) = '') AS blank_order_ids,
    SUM(TRIM(payment_type) = '') AS blank_payment_types
FROM olist_order_payments_dataset;
SELECT
    COUNT(*) AS total_reviews,
    SUM(TRIM(review_id) = '') AS blank_review_ids,
    SUM(TRIM(order_id) = '') AS blank_order_ids
FROM olist_order_reviews_dataset;
SELECT
    COUNT(*) AS total_items,
    SUM(order_item_id < 1) AS invalid_item_numbers
FROM olist_order_items_dataset;
SELECT
    COUNT(*) AS total_payments,
    SUM(payment_installments < 1) AS invalid_installments
FROM olist_order_payments_dataset;
SELECT *
FROM olist_order_payments_dataset
WHERE payment_installments < 1;

CREATE TABLE IF NOT EXISTS  payments_cleaned AS
SELECT *
FROM olist_order_payments_dataset;
ALTER TABLE payments_cleaned
ADD PRIMARY KEY (order_id, payment_sequential);
UPDATE payments_cleaned
SET payment_installments = NULL
WHERE (order_id = '1a57108394169c0b47d8f876acc9ba2d'
       AND payment_sequential = 2)
   OR (order_id = '744bade1fcf9ff3f31d860ace076d422'
       AND payment_sequential = 2);
       SELECT
    order_id,
    payment_sequential,
    payment_type,
    payment_installments,
    payment_value
FROM payments_cleaned
WHERE payment_installments IS NULL;
DESCRIBE payments_cleaned;
SELECT
    COUNT(*) AS total_payments,
    SUM(payment_installments < 1) AS invalid_installments,
    SUM(payment_installments IS NULL) AS missing_installments
FROM payments_cleaned;
SELECT
    COUNT(*) AS total_payments,
    SUM(payment_value < 0) AS negative_values,
    SUM(payment_value = 0) AS zero_values
FROM payments_cleaned;
SELECT
    COUNT(*) AS total_payments,
    SUM(payment_type IS NULL) AS null_types,
    SUM(TRIM(payment_type) = '') AS blank_types,
    SUM(payment_type = 'not_defined') AS undefined_types
FROM payments_cleaned;
SELECT
    COUNT(*) AS total_payments,
    COUNT(DISTINCT CONCAT(order_id, '-', payment_sequential)) AS unique_payments
FROM payments_cleaned;
SELECT 'orders_cleaned' AS table_name, COUNT(*) AS total_rows
FROM orders_cleaned

UNION ALL

SELECT 'reviews_cleaned', COUNT(*)
FROM reviews_cleaned

UNION ALL

SELECT 'payments_cleaned', COUNT(*)
FROM payments_cleaned;
SELECT
    'Orders → Customers' AS relationship,
    COUNT(*) AS unmatched_records
FROM orders_cleaned o
LEFT JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL

UNION ALL

SELECT
    'Reviews → Orders' AS relationship,
    COUNT(*) AS unmatched_records
FROM reviews_cleaned r
LEFT JOIN orders_cleaned o
    ON r.order_id = o.order_id
WHERE o.order_id IS NULL

UNION ALL

SELECT
    'Payments → Orders' AS relationship,
    COUNT(*) AS unmatched_records
FROM payments_cleaned p
LEFT JOIN orders_cleaned o
    ON p.order_id = o.order_id
WHERE o.order_id IS NULL;
SHOW TABLES;

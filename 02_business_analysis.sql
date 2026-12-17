USE ecommerce_analytics;
-- 1. Total Sales Revenue

SELECT
    ROUND(SUM(oi.price), 2) AS total_sales_revenue
FROM olist_order_items_dataset oi
JOIN orders_cleaned o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered';
-- 2. Orders by Status

SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders_cleaned
GROUP BY order_status
ORDER BY total_orders DESC;
-- 3. Average Order Value

SELECT
    ROUND(SUM(oi.price) / COUNT(DISTINCT o.order_id), 2)
        AS average_order_value
FROM olist_order_items_dataset oi
JOIN orders_cleaned o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered';
-- 4. Top 10 Product Categories by Revenue

SELECT
    COALESCE(t.product_category_name_english, 'Unknown') AS category,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM olist_order_items_dataset oi
JOIN orders_cleaned o
    ON oi.order_id = o.order_id
JOIN olist_products_dataset p
    ON oi.product_id = p.product_id
LEFT JOIN product_category_name_translation t
    ON p.product_category_name = t.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY category
ORDER BY total_revenue DESC
LIMIT 10;
-- 5. Revenue by Customer State

SELECT
    c.customer_state,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM olist_order_items_dataset oi
JOIN orders_cleaned o
    ON oi.order_id = o.order_id
JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
ORDER BY total_revenue DESC;
-- 6. Orders by Payment Type

SELECT
    payment_type,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(payment_value), 2) AS total_payment_value
FROM payments_cleaned
GROUP BY payment_type
ORDER BY total_orders DESC;
SELECT
    COUNT(*) AS total_items,
    ROUND(SUM(price), 2) AS total_product_price
FROM olist_order_items_dataset;
SELECT
    COUNT(*) AS total_payments,
    ROUND(SUM(payment_value), 2) AS total_payment_value
FROM payments_cleaned;
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT CONCAT(order_id, '-', order_item_id)) AS unique_items,
    ROUND(SUM(price), 2) AS total_product_price
FROM olist_order_items_dataset;
SELECT
    ROUND(SUM(oi.price), 2) AS total_sales_revenue
FROM olist_order_items_dataset oi
JOIN orders_cleaned o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered';
SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders_cleaned
GROUP BY order_status
ORDER BY total_orders DESC;
SELECT
    ROUND(SUM(oi.price) / COUNT(DISTINCT o.order_id), 2)
        AS average_order_value
FROM olist_order_items_dataset oi
JOIN orders_cleaned o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered';
SELECT
    COALESCE(t.product_category_name_english, 'Unknown') AS category,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM olist_order_items_dataset oi
JOIN orders_cleaned o
    ON oi.order_id = o.order_id
JOIN olist_products_dataset p
    ON oi.product_id = p.product_id
LEFT JOIN product_category_name_translation t
    ON p.product_category_name = t.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY category
ORDER BY total_revenue DESC
LIMIT 10;
SELECT
    c.customer_state,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM olist_order_items_dataset oi
JOIN orders_cleaned o
    ON oi.order_id = o.order_id
JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
ORDER BY total_revenue DESC;
SELECT
    payment_type,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(payment_value), 2) AS total_payment_value
FROM payments_cleaned
GROUP BY payment_type
ORDER BY total_orders DESC;
SELECT
    COUNT(*) AS total_items,
    ROUND(SUM(price), 2) AS total_product_price
FROM olist_order_items_dataset;
SELECT
    COUNT(*) AS total_payments,
    ROUND(SUM(payment_value), 2) AS total_payment_value
FROM payments_cleaned;
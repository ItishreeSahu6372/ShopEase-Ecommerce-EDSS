use shopease_edss;

# ********* 1. FOR CUSTOMERS TABLE ***********

# Total Records
SELECT COUNT(*) AS total_customers
FROM customers;

# Missing Values 
SELECT
SUM(customer_id IS NULL) AS customer_id_nulls,
SUM(customer_unique_id IS NULL) AS customer_unique_id_nulls,
SUM(customer_zip_code_prefix IS NULL) AS zip_nulls,
SUM(customer_city IS NULL) AS city_nulls,
SUM(customer_state IS NULL) AS state_nulls
FROM customers;

# Duplicate Primary Key
SELECT customer_id, COUNT(*)
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

# Duplicate Customer Unique ID
SELECT customer_unique_id,
COUNT(*) AS occurrences
FROM customers
GROUP BY customer_unique_id
HAVING COUNT(*) > 1
ORDER BY occurrences DESC;

# Customer Distribution by State
SELECT
customer_state,
COUNT(*) AS customers
FROM customers
GROUP BY customer_state
ORDER BY customers DESC;

# Number of States
SELECT COUNT(DISTINCT customer_state)
FROM customers;

# Number of Cities
SELECT COUNT(DISTINCT customer_city)
FROM customers;

# ************* 2. ORDERS ***************

# Total Records
SELECT COUNT(*) AS total_orders
FROM orders;

# Missing Values
SELECT
SUM(order_id IS NULL) AS order_id_nulls,
SUM(customer_id IS NULL) AS customer_id_nulls,
SUM(order_status IS NULL) AS status_nulls,
SUM(order_purchase_timestamp IS NULL) AS purchase_nulls,
SUM(order_approved_at IS NULL) AS approved_nulls,
SUM(order_delivered_carrier_date IS NULL) AS carrier_nulls,
SUM(order_delivered_customer_date IS NULL) AS delivered_nulls,
SUM(order_estimated_delivery_date IS NULL) AS estimated_nulls
FROM orders;

# Duplicate Primary Key
SELECT order_id,
COUNT(*) AS duplicate_count
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

# Order Status Distribution
SELECT
order_status,
COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

# Purchase Date Range
SELECT
MIN(order_purchase_timestamp) AS first_order,
MAX(order_purchase_timestamp) AS last_order
FROM orders;

# Date Consistency Check
SELECT COUNT(*) AS invalid_orders
FROM orders
WHERE order_delivered_customer_date < order_purchase_timestamp;

SELECT
    order_id,
    order_purchase_timestamp,
    order_delivered_customer_date
FROM orders
WHERE order_delivered_customer_date < order_purchase_timestamp
limit 10;
/*undelivered orders were found to contain 0000-00-00 00:00:00 as the delivery date due to the CSV import process. These values were identified as placeholders for missing dates and were converted to NULL to ensure accurate calculations of delivery performance and transit time.*/


# Average Delivery Time
SELECT
ROUND(
AVG(
DATEDIFF(order_delivered_customer_date,
         order_purchase_timestamp)
),2) AS avg_delivery_days
FROM orders
WHERE order_delivered_customer_date IS NOT NULL;

# Delivery Performance
SELECT
SUM(order_delivered_customer_date <= order_estimated_delivery_date) AS on_time_orders,
SUM(order_delivered_customer_date > order_estimated_delivery_date) AS delayed_orders
FROM orders
WHERE order_delivered_customer_date IS NOT NULL;

# Orders by Year
SELECT
YEAR(order_purchase_timestamp) AS order_year,
COUNT(*) AS total_orders
FROM orders
GROUP BY YEAR(order_purchase_timestamp)
ORDER BY order_year;

# **************** 3. ORDER_ITEMS *******************
# Total Records
SELECT COUNT(*) AS total_order_items
FROM order_items;

# Missing Values
SELECT
SUM(order_id IS NULL) AS order_id_nulls,
SUM(order_item_id IS NULL) AS order_item_id_nulls,
SUM(product_id IS NULL) AS product_id_nulls,
SUM(seller_id IS NULL) AS seller_id_nulls,
#SUM(shipping_limit_date IS NULL) AS shipping_limit_nulls,
SUM(price IS NULL) AS price_nulls,
SUM(freight_value IS NULL) AS freight_nulls
FROM order_items;

# Duplicate Composite Key
# The primary key is: (order_id, order_item_id)

SELECT
order_id,
order_item_id,
COUNT(*) AS duplicate_count
FROM order_items
GROUP BY order_id, order_item_id
HAVING COUNT(*) > 1;

# Multiple Items per Order
SELECT
MAX(item_count) AS maximum_items_in_single_order
FROM
(
    SELECT
    order_id,
    COUNT(*) AS item_count
    FROM order_items
    GROUP BY order_id
) t;

# Product Price Statistics
SELECT
ROUND(MIN(price),2) AS minimum_price,
ROUND(MAX(price),2) AS maximum_price,
ROUND(AVG(price),2) AS average_price
FROM order_items;

# Freight Statistics
SELECT
ROUND(MIN(freight_value),2) AS minimum_freight,
ROUND(MAX(freight_value),2) AS maximum_freight,
ROUND(AVG(freight_value),2) AS average_freight
FROM order_items;

#Products with Zero Price
SELECT COUNT(*) AS zero_price_products
FROM order_items
WHERE price = 0;

# Freight Greater than Product Price
SELECT COUNT(*) AS expensive_shipping
FROM order_items
WHERE freight_value > price;

# Date Range
SELECT
MIN(shipping_limit_date) AS first_shipping_limit,
MAX(shipping_limit_date) AS last_shipping_limit
FROM order_items;

# ***************** 4. PRODUCTS *****************

# Total Records
SELECT COUNT(*) AS total_products
FROM products;

# Missing Values
SELECT
SUM(product_id IS NULL) AS product_id_nulls,
SUM(product_category_name IS NULL) AS category_nulls
FROM products;

# Duplicate Product IDs
SELECT
product_id,
COUNT(*) AS duplicate_count
FROM products
GROUP BY product_id
HAVING COUNT(*) > 1;

# Product Categories
SELECT
COUNT(DISTINCT product_category_name) AS total_categories
FROM products;

# roducts without Category
SELECT COUNT(*) AS uncategorized_products
FROM products
WHERE product_category_name IS NULL;

# Top 10 Largest Categories
SELECT
product_category_name,
COUNT(*) AS total_products
FROM products
GROUP BY product_category_name
ORDER BY total_products DESC
LIMIT 10;

# ******************** 5. PAYMENTS *********************
 
#Total Records
SELECT COUNT(*) AS total_payments
FROM payments;

# Missing Values
SELECT
SUM(order_id IS NULL) AS order_id_nulls,
SUM(payment_sequential IS NULL) AS payment_sequential_nulls,
SUM(payment_type IS NULL) AS payment_type_nulls,
SUM(payment_installments IS NULL) AS installment_nulls,
SUM(payment_value IS NULL) AS payment_value_nulls
FROM payments;

/* Duplicate Composite Key
The primary key is:
(order_id, payment_sequential)*/
SELECT
order_id,
payment_sequential,
COUNT(*) AS duplicate_count
FROM payments
GROUP BY order_id, payment_sequential
HAVING COUNT(*) > 1;

# Payment Method Distribution
SELECT
payment_type,
COUNT(*) AS total_payments
FROM payments
GROUP BY payment_type
ORDER BY total_payments DESC;

# Installment Distribution
SELECT
payment_installments,
COUNT(*) AS total_orders
FROM payments
GROUP BY payment_installments
ORDER BY payment_installments;

# Payment Value Statistics
SELECT
ROUND(MIN(payment_value),2) AS minimum_payment,
ROUND(MAX(payment_value),2) AS maximum_payment,
ROUND(AVG(payment_value),2) AS average_payment
FROM payments;

# Invalid Payment Values
SELECT COUNT(*) AS zero_payment_records
FROM payments
WHERE payment_value <= 0;

# Orders with Multiple Payments
SELECT
MAX(payment_count) AS maximum_payments_for_single_order
FROM
(
    SELECT
        order_id,
        COUNT(*) AS payment_count
    FROM payments
    GROUP BY order_id
) AS t;

# Revenue Validation
SELECT
ROUND(SUM(payment_value),2) AS total_revenue
FROM payments;

#Total Records
SELECT COUNT(*) AS total_reviews
FROM reviews;

# ************************ 6. reviews *************************

#Total Records
SELECT COUNT(*) AS total_reviews
FROM reviews;

# Missing Values
SELECT
SUM(review_id IS NULL) AS review_id_nulls,
SUM(order_id IS NULL) AS order_id_nulls,
SUM(review_score IS NULL) AS review_score_nulls
FROM reviews;

# Duplicate Review IDs
SELECT
review_id,
COUNT(*) AS duplicate_count
FROM reviews
GROUP BY review_id
HAVING COUNT(*) > 1;

# Duplicate Order Reviews
SELECT
order_id,
COUNT(*) AS review_count
FROM reviews
GROUP BY order_id
HAVING COUNT(*) > 1;

# Review Score Distribution
SELECT
review_score,
COUNT(*) AS total_reviews
FROM reviews
GROUP BY review_score
ORDER BY review_score;

# Invalid Review Scores
SELECT COUNT(*) AS invalid_scores
FROM reviews
WHERE review_score NOT BETWEEN 1 AND 5;

# ********************** 7. sellers ***********************

# Total Records
SELECT COUNT(*) AS total_sellers
FROM sellers;

# Missing Values
SELECT
SUM(seller_id IS NULL) AS seller_id_nulls,
SUM(seller_zip_code_prefix IS NULL) AS zip_nulls,
SUM(seller_city IS NULL) AS city_nulls,
SUM(seller_state IS NULL) AS state_nulls
FROM sellers;

# Duplicate Seller IDs
SELECT
seller_id,
COUNT(*) AS duplicate_count
FROM sellers
GROUP BY seller_id
HAVING COUNT(*) > 1;

# Sellers by State
SELECT
seller_state,
COUNT(*) AS total_sellers
FROM sellers
GROUP BY seller_state
ORDER BY total_sellers DESC;

# Number of Unique Cities
SELECT
COUNT(DISTINCT seller_city) AS unique_cities
FROM sellers;

# Invalid State Codes
SELECT DISTINCT seller_state
FROM sellers
WHERE seller_state NOT IN (
'AC','AL','AP','AM','BA','CE','DF','ES','GO',
'MA','MT','MS','MG','PA','PB','PR','PE','PI',
'RJ','RN','RS','RO','RR','SC','SP','SE','TO'
);

# ZIP Code Validation
SELECT COUNT(*) AS invalid_zip_prefix
FROM sellers
WHERE seller_zip_code_prefix <= 0;

# Top 10 Seller Cities
SELECT
seller_city,
COUNT(*) AS total_sellers
FROM sellers
GROUP BY seller_city
ORDER BY total_sellers DESC
LIMIT 10;
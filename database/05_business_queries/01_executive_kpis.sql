/*==============================================================
  File        : 01_executive_kpis.sql
  Project     : Executive Decision Support System (EDSS)
  Company     : ShopEase (Fictional)
  Purpose     : Executive KPI Calculations
  Author      : Itishree Sahu
==============================================================*/

-- KPI 1 : Total Revenue
SELECT
    ROUND(SUM(payment_value), 2) AS total_revenue
FROM payments;
-- output : 16008872.12

-- KPI 2 : Total Orders
SELECT
    COUNT(*) AS total_orders
FROM orders;
-- output : 99441

-- KPI 3 : Active Customers
SELECT
    COUNT(DISTINCT customer_unique_id) AS active_customers
FROM customers;
-- output : 96096

-- KPI 4 : Average Order Value
SELECT
    ROUND(
        SUM(payment_value) /
        (SELECT COUNT(*) FROM orders),
        2
    ) AS average_order_value
FROM payments;
-- output : 160.99

-- KPI 5 : Average Review Score
SELECT
    ROUND(AVG(review_score),2) AS average_review_score
FROM reviews;
-- output : 4.09

-- KPI 6 : On-Time Delivery Rate
SELECT
    ROUND(
        COUNT(
            CASE
                WHEN order_delivered_customer_date <= order_estimated_delivery_date
                THEN 1
            END
        ) * 100.0 /
        COUNT(*),
        2
    ) AS on_time_delivery_rate
FROM orders
WHERE order_status = 'delivered'
AND order_delivered_customer_date IS NOT NULL;
-- output : 91.89

-- KPI 7 : Average Delivery Time
SELECT
    ROUND(
        AVG(
            TIMESTAMPDIFF(
                DAY,
                order_purchase_timestamp,
                order_delivered_customer_date
            )
        ),
        2
    ) AS average_delivery_days
FROM orders
WHERE order_status='delivered'
AND order_delivered_customer_date IS NOT NULL;
-- output : 12.09

-- KPI 8 : Total Sellers
SELECT
    COUNT(*) AS total_sellers
FROM sellers;
-- output : 3059

-- KPI 9 : Total Products
SELECT
    COUNT(*) AS total_products
FROM products;
-- output : 32951

-- KPI 10 : Total Product Categories
SELECT
    COUNT(DISTINCT product_category_name)
    AS total_categories
FROM products;
-- output : 74

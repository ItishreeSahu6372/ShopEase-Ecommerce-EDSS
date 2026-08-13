/*=====================================================================
File Name   : 05_reviews_operations.sql
Module      : Reviews & Operations Analysis
Project     : Executive Decision Support System (EDSS)
Company     : ShopEase (Fictional)
Author      : Micky
=====================================================================*/

-- Query 1 : Review Score Distribution

SELECT
    review_score,
    COUNT(*) AS total_reviews
FROM reviews
GROUP BY review_score
ORDER BY review_score;

-- Query 2 : Average Review Score

SELECT
    ROUND(AVG(review_score),2) AS average_review_score
FROM reviews;

-- Query 3 : Order Status Distribution

SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

-- Query 4 : Delivery Performance

SELECT
    CASE
        WHEN order_delivered_customer_date <= order_estimated_delivery_date
        THEN 'On-Time'
        ELSE 'Delayed'
    END AS delivery_status,

    COUNT(*) AS total_orders

FROM orders

WHERE order_status='delivered'
AND order_delivered_customer_date IS NOT NULL

GROUP BY delivery_status;

-- Query 5 : Average Delivery Time

SELECT

ROUND(
AVG(
TIMESTAMPDIFF(
DAY,
order_purchase_timestamp,
order_delivered_customer_date
)
),2) AS average_delivery_days

FROM orders

WHERE order_status='delivered'
AND order_delivered_customer_date IS NOT NULL;

-- Query 6 : Average Delivery Time by State

SELECT

c.customer_state,

ROUND(
AVG(
TIMESTAMPDIFF(
DAY,
o.order_purchase_timestamp,
o.order_delivered_customer_date
)
),2) AS average_delivery_days

FROM orders o

JOIN customers c
ON o.customer_id=c.customer_id

WHERE o.order_status='delivered'
AND o.order_delivered_customer_date IS NOT NULL

GROUP BY c.customer_state

ORDER BY average_delivery_days DESC;

-- Query 7 : Monthly Customer Satisfaction

SELECT

YEAR(o.order_purchase_timestamp) AS year,
MONTH(o.order_purchase_timestamp) AS month,

ROUND(AVG(r.review_score),2) AS average_review_score

FROM reviews r

JOIN orders o
ON r.order_id=o.order_id

GROUP BY
YEAR(o.order_purchase_timestamp),
MONTH(o.order_purchase_timestamp)

ORDER BY year,month;

-- Query 8 : Delivered vs Other Orders

SELECT

CASE

WHEN order_status='delivered'
THEN 'Delivered'

ELSE 'Other'

END AS order_group,

COUNT(*) AS total_orders

FROM orders

GROUP BY order_group;
/*==============================================================
  File        : 03_customer_analysis.sql
  Project     : Executive Decision Support System (EDSS)
  Company     : ShopEase (Fictional)
  Purpose     : Customer Analysis
  Author      : Itishree Sahu
==============================================================*/

-- Customers by State
SELECT
    customer_state,
    COUNT(DISTINCT customer_unique_id) AS total_customers
FROM customers
GROUP BY customer_state
ORDER BY total_customers DESC;

-- op 10 Customer Cities
SELECT
    customer_city,
    COUNT(DISTINCT customer_unique_id) AS total_customers
FROM customers
GROUP BY customer_city
ORDER BY total_customers DESC
LIMIT 10;

-- Customer Distribution by Year
SELECT
    YEAR(o.order_purchase_timestamp) AS purchase_year,
    COUNT(DISTINCT c.customer_unique_id) AS total_customers
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY YEAR(o.order_purchase_timestamp)
ORDER BY purchase_year;

-- Repeat Customers
SELECT
    COUNT(*) AS repeat_customers
FROM
(
    SELECT
        c.customer_unique_id
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_unique_id
    HAVING COUNT(o.order_id) > 1
) AS repeat_customer;

-- Customer Segmentation
SELECT
    customer_type,
    COUNT(*) AS total_customers
FROM
(
    SELECT
        c.customer_unique_id,
        CASE
            WHEN COUNT(o.order_id) = 1 THEN 'One-Time Customer'
            ELSE 'Repeat Customer'
        END AS customer_type
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_unique_id
) AS customer_segment
GROUP BY customer_type;


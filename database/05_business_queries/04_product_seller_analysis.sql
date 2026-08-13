/*==============================================================
  File        : 04_product_seller_analysis.sql
  Project     : Executive Decision Support System (EDSS)
  Company     : ShopEase (Fictional)
  Purpose     : Product & Seller Performance Analysis
  Author      : Itishree Sahu
==============================================================*/

-- Query 1 : Revenue by Product Category

SELECT
    p.product_category_name,
    ROUND(SUM(oi.price),2) AS total_revenue
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_category_name
ORDER BY total_revenue DESC;

-- Query 2 : Product Category Sales Volume

SELECT
    p.product_category_name,
    COUNT(oi.order_id) AS total_orders
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_category_name
ORDER BY total_orders DESC;

-- Query 3 : Average Product Price

SELECT
    p.product_category_name,
    ROUND(AVG(oi.price),2) AS average_price
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_category_name
ORDER BY average_price DESC;

-- Query 4 : Average Freight Cost

SELECT
    p.product_category_name,
    ROUND(AVG(oi.freight_value),2) AS average_freight
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_category_name
ORDER BY average_freight DESC;

-- Query 5 : Sellers by State

SELECT
    seller_state,
    COUNT(*) AS total_sellers
FROM sellers
GROUP BY seller_state
ORDER BY total_sellers DESC;

-- Query 6 : Top Seller Cities

SELECT
    seller_city,
    COUNT(*) AS total_sellers
FROM sellers
GROUP BY seller_city
ORDER BY total_sellers DESC
LIMIT 10;

-- Query 7 : Seller Distribution Percentage

SELECT
    seller_state,
    COUNT(*) AS total_sellers,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM sellers),
        2
    ) AS percentage_share
FROM sellers
GROUP BY seller_state
ORDER BY percentage_share DESC;
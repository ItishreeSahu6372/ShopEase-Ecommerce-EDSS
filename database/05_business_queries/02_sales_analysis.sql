/*==============================================================
  File        : 02_sales_analysis.sql
  Project     : Executive Decision Support System (EDSS)
  Company     : ShopEase (Fictional)
  Purpose     : Sales Performance Analysis
  Author      : Itishree Sahu
==============================================================*/
-- Query 1 : Monthly Revenue Trend

SELECT
    YEAR(o.order_purchase_timestamp) AS year,
    MONTH(o.order_purchase_timestamp) AS month,
    ROUND(SUM(p.payment_value),2) AS total_revenue
FROM orders o
JOIN payments p
ON o.order_id = p.order_id
GROUP BY
    YEAR(o.order_purchase_timestamp),
    MONTH(o.order_purchase_timestamp)
ORDER BY year, month;

-- Query 2 : Revenue by State

SELECT
    c.customer_state,
    ROUND(SUM(p.payment_value),2) AS total_revenue
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN payments p
ON o.order_id = p.order_id
GROUP BY c.customer_state
ORDER BY total_revenue DESC;

-- Query 3 : Revenue by Product Category

SELECT
    pr.product_category_name,
    ROUND(SUM(oi.price),2) AS total_revenue
FROM order_items oi
JOIN products pr
ON oi.product_id = pr.product_id
GROUP BY pr.product_category_name
ORDER BY total_revenue DESC;

-- Query 4 : Top 10 Product Categories by Revenue

SELECT
    p.product_category_name,
    ROUND(SUM(oi.price),2) AS total_revenue,
    COUNT(DISTINCT oi.order_id) AS total_orders
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY total_revenue DESC
LIMIT 10;

-- Query 5 : Order Status Distribution

SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

-- Query 6 : Average Revenue per Order

SELECT
    ROUND(AVG(order_total),2) AS average_revenue_per_order
FROM
(
    SELECT
        order_id,
        SUM(payment_value) AS order_total
    FROM payments
    GROUP BY order_id
) t;

-- Query 7 : Top 10 Revenue Cities

SELECT
    c.customer_city,
    ROUND(SUM(p.payment_value),2) AS total_revenue
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN payments p
ON o.order_id = p.order_id
GROUP BY c.customer_city
ORDER BY total_revenue DESC
LIMIT 10;


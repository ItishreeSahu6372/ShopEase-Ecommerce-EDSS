# 1. Table: Orders

# convert 0 time to null and validate 
SET SQL_SAFE_UPDATES = 0;
UPDATE orders
SET order_delivered_customer_date = NULL
WHERE YEAR(order_delivered_customer_date) = 0;
SET SQL_SAFE_UPDATES = 1;

SELECT COUNT(*)
FROM orders
WHERE YEAR(order_delivered_customer_date) = 0;




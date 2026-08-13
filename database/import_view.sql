CREATE USER 'excel_user'@'localhost'
IDENTIFIED BY 'Excel@123';

GRANT ALL PRIVILEGES
ON shopease_edss.*
TO 'excel_user'@'localhost';

FLUSH PRIVILEGES;

# creating View table
CREATE OR REPLACE VIEW vw_customer_payment AS
SELECT
    c.customer_id,
    c.customer_unique_id,
    c.customer_city,
    c.customer_state,

    o.order_id,
    o.order_purchase_timestamp,
    o.order_status,

    p.payment_sequential,
    p.payment_type,
    p.payment_installments,
    p.payment_value

FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN payments p
    ON o.order_id = p.order_id;
    
show full tables
where table_type = 'VIEW';

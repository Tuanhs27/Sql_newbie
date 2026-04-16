--Bai1
SELECT oi.order_id, p.product_name, oi.quantity, oi.price
FROM order_items oi
INNER JOIN products p ON oi.product_id = p.product_id;
SELECT c.full_name, o.order_id
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id;
--Bai2
SELECT p.product_name, oi.order_id
FROM order_items oi
RIGHT JOIN products p ON oi.product_id = p.product_id;
SELECT full_name AS ContactName, phone_number AS PhoneNumber
FROM customers
UNION
SELECT supplier_name AS ContactName, contact_phone AS PhoneNumber
FROM suppliers;
--bai3
SELECT product_name, price
FROM products
WHERE supplier_id IN (
    SELECT supplier_id 
    FROM suppliers 
    WHERE supplier_name = 'Công ty Sữa Việt Nam'
);
--bai4
SELECT order_id
FROM (
    SELECT order_id, SUM(quantity * price) AS total_value
    FROM order_items
    GROUP BY order_id
) AS temp_table
WHERE total_value > 50000;

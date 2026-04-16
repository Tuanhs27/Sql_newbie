SELECT 
    o.order_id, 
    c.customer_name, 
    e.employee_name, 
    o.order_date, 
    o.total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN employees e ON o.employee_id = e.employee_id
ORDER BY o.order_date DESC
LIMIT 10;

SELECT 
    pc.category_name, 
    SUM(oi.quantity * oi.price_at_purchase) as total_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN product_categories pc ON p.category_id = pc.category_id
GROUP BY pc.category_name
HAVING SUM(oi.quantity * oi.price_at_purchase) > 1000000
ORDER BY total_revenue DESC;

SELECT product_name, price
FROM products
WHERE supplier_id = (
    SELECT supplier_id 
    FROM suppliers 
    WHERE supplier_name = 'Công ty Thực phẩm Hảo Hạng'
);

SELECT 
    e.employee_name, 
    SUM(o.total_amount) as total_sales,
    DENSE_RANK() OVER(ORDER BY SUM(o.total_amount) DESC) as rank
FROM employees e
JOIN orders o ON e.employee_id = o.employee_id
WHERE EXTRACT(MONTH FROM o.order_date) = 10 AND EXTRACT(YEAR FROM o.order_date) = 2025
GROUP BY e.employee_name;

EXPLAIN ANALYZE 
SELECT * FROM customers WHERE email = 'khachhang45000@gmail.com';

CREATE INDEX idx_customer_email ON customers(email);

EXPLAIN ANALYZE 
SELECT * FROM customers WHERE email = 'khachhang45000@gmail.com';
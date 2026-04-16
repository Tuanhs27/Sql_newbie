INSERT INTO product_categories (category_name) VALUES 
('Đồ uống'), ('Thực phẩm khô'), ('Gia vị'), ('Đồ hộp'), ('Bánh kẹo');

INSERT INTO suppliers (supplier_name, contact_info) VALUES 
('Công ty Thực phẩm Hảo Hạng', '0123456789'),
('Nông sản Sạch ABC', '0987654321'),
('Đồ uống Giải khát XYZ', '0911222333'),
('Gia vị Việt Nam', '0933444555'),
('Bánh kẹo Quốc tế', '0955666777');

INSERT INTO products (product_name, price, category_id, supplier_id)
SELECT 
    'Sản phẩm ' || i, 
    (RANDOM() * 500000 + 10000)::NUMERIC(10,2),
    (MOD(i, 5) + 1),
    (MOD(i, 5) + 1)
FROM generate_series(1, 30) AS i;

UPDATE products SET supplier_id = 1 WHERE product_id IN (1, 2, 3); 

INSERT INTO employees (employee_name, position, hire_date)
SELECT 'Nhân viên ' || i, 'Thu ngân', '2023-01-01'::date + (i || ' days')::interval
FROM generate_series(1, 10) AS i;

INSERT INTO promotions (promotion_name, discount_percent, start_date, end_date) VALUES 
('Khuyến mãi Hè', 10.00, '2025-06-01', '2025-06-30'),
('Sale 10/10', 20.00, '2025-10-01', '2025-10-31'),
('Black Friday', 50.00, '2025-11-20', '2025-11-30');

INSERT INTO customers (customer_name, phone, email, address)
SELECT 
    'Khách hàng ' || i,
    '09' || lpad((random() * 100000000)::int::text, 8, '0'),
    'khachhang' || i || '@gmail.com',
    'Địa chỉ ' || i
FROM generate_series(1, 50000) AS i;

INSERT INTO orders (customer_id, employee_id, promotion_id, order_date)
SELECT 
    (RANDOM() * 49999 + 1)::INT,
    (RANDOM() * 9 + 1)::INT,
    CASE WHEN RANDOM() > 0.5 THEN (RANDOM() * 2 + 1)::INT ELSE NULL END,
    '2025-10-01'::date + (RANDOM() * 30)::INT
FROM generate_series(1, 100);

INSERT INTO order_items (order_id, product_id, quantity, price_at_purchase)
SELECT 
    o.order_id,
    p.product_id,
    (RANDOM() * 5 + 1)::INT,
    p.price
FROM orders o
JOIN products p ON p.product_id = (RANDOM() * 29 + 1)::INT;

UPDATE orders o
SET total_amount = (
    SELECT SUM(quantity * price_at_purchase) 
    FROM order_items oi WHERE oi.order_id = o.order_id
);
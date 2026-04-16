DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS promotions CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS suppliers CASCADE;
DROP TABLE IF EXISTS product_categories CASCADE;


CREATE TABLE product_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(150) NOT NULL,
    contact_info VARCHAR(255)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    category_id INT REFERENCES product_categories(category_id),
    supplier_id INT REFERENCES suppliers(supplier_id)
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(100) UNIQUE,
    address TEXT
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    position VARCHAR(50),
    hire_date DATE
);

CREATE TABLE promotions (
    promotion_id SERIAL PRIMARY KEY,
    promotion_name VARCHAR(100),
    description TEXT,
    discount_percent DECIMAL(5,2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    promotion_id INT REFERENCES promotions(promotion_id),
    order_date DATE,
    total_amount DECIMAL(12,2) DEFAULT 0
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT CHECK (quantity > 0),
    price_at_purchase DECIMAL(10,2) NOT NULL
);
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
    WHERE supplier_name = 'Công_ty_Thực_phẩm'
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

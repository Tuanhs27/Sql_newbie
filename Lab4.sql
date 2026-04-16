-- PHẦN I 
-- Bài 1: 
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    address VARCHAR(255)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    current_price DECIMAL(10, 2) NOT NULL
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    customer_id INT REFERENCES customers(customer_id),
    total_amount DECIMAL(15, 2)
);

CREATE TABLE order_details (
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    price_at_purchase DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (order_id, product_id)
);

-- Bài 2: 
CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(255) NOT NULL,
    contact_phone VARCHAR(15) UNIQUE
);

-- PHẦN II
-- Bài 3:  
ALTER TABLE suppliers 
ADD COLUMN email VARCHAR(100);
ALTER TABLE products 
ADD COLUMN supplier_id INT;
ALTER TABLE products 
ADD CONSTRAINT fk_product_supplier 
FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id);

-- Bài 4: 
INSERT INTO suppliers (supplier_name, contact_phone, email) VALUES
('Công ty Sữa Việt Nam', '0987654321', 'contact@vinamilk.vn'),
('Công ty Thực phẩm Á Châu', '0912345678', 'contact@acecook.vn');


UPDATE suppliers 
SET contact_phone = '0911112222' 
WHERE supplier_name = 'Công ty Thực phẩm Á Châu';
DELETE FROM products 
WHERE product_id = 8;

-- Bài 5:

CREATE TABLE test_table (
    id INT
);

ALTER TABLE suppliers 
DROP COLUMN contact_phone;
DROP TABLE test_table;

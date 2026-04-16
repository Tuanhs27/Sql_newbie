--bai1
EXPLAIN ANALYZE
SELECT * FROM customers WHERE phone_number = '09100999999';
--bai2
CREATE INDEX idx_customers_phone ON customers (phone_number);

EXPLAIN ANALYZE
SELECT * FROM customers WHERE phone_number = '09100999999';
--bai3
EXPLAIN ANALYZE
INSERT INTO customers (full_name, phone_number, address)
VALUES ('Test Index User', '0999999999', '123 Test Index');
--bai4
CREATE INDEX idx_customers_address ON customers(address);

EXPLAIN
SELECT * FROM customers
WHERE address = 'Address 500' OR phone_number LIKE '091001%';
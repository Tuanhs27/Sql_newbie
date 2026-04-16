-- PHẦN I
-- Bài 1: 
SELECT 
    product_name AS "TenSanPham", 
    current_price AS "DonGia" 
FROM products;

-- Bài 2: 
SELECT 
    full_name, 
    phone 
FROM customers 
WHERE full_name LIKE '%Văn%';

-- PHẦN II
-- Bài 3: 
SELECT 
    product_name, 
    current_price 
FROM products 
ORDER BY current_price DESC;

-- Bài 4:
SELECT 
    product_name, 
    current_price 
FROM products 
ORDER BY current_price ASC 
LIMIT 3;

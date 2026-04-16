--bai1
SELECT 
    COUNT(product_id) AS SoLuongSanPham,
    AVG(price) AS GiaTrungBinh,
    MIN(price) AS GiaThapNhat,
    MAX(price) AS GiaCaoNhat
FROM products;
--bai2
SELECT s.supplier_name, COUNT(p.product_id) AS SoLuongSanPham
FROM suppliers s
JOIN products p ON s.supplier_id = p.supplier_id
GROUP BY s.supplier_name
HAVING COUNT(p.product_id) > 1;
--bai3
SELECT order_id, TO_CHAR(order_date, 'DD/MM/YYYY') AS NgayDatHang
FROM orders
WHERE EXTRACT(MONTH FROM order_date) = 10 
  AND EXTRACT(YEAR FROM order_date) = 2025;
--bai4
SELECT c.full_name, SUM(oi.quantity * oi.price) AS TongChiTieu
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.full_name
HAVING SUM(oi.quantity * oi.price) > 100000
ORDER BY TongChiTieu DESC;
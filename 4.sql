-- Tạo bảng
CREATE TABLE OrderInfo (
    id SERIAL PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total NUMERIC(10, 2),
    status VARCHAR(20)
);

-- Thêm 5 đơn hàng mẫu
INSERT INTO OrderInfo (customer_id, order_date, total, status) VALUES
(1, '2024-10-15', 600000, 'Completed'),
(2, '2024-10-20', 450000, 'Pending'),
(3, '2024-11-01', 700000, 'Completed'),
(1, '2024-10-05', 1200000, 'Shipped'),
(4, '2024-09-25', 300000, 'Cancelled');

SELECT * FROM OrderInfo 
WHERE total > 500000;


SELECT * FROM OrderInfo 
WHERE order_date BETWEEN '2024-10-01' AND '2024-10-31';


SELECT * FROM OrderInfo 
WHERE EXTRACT(MONTH FROM order_date) = 10 
  AND EXTRACT(YEAR FROM order_date) = 2024;


SELECT * FROM OrderInfo 
WHERE status <> 'Completed';



SELECT * FROM OrderInfo 
ORDER BY order_date DESC 
LIMIT 2;
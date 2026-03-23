
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount NUMERIC(10,2)
);


INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2021-03-15', 12000000.00),
(2, '2021-06-20', 18000000.00),
(3, '2021-11-05', 25000000.00),

(1, '2022-01-10', 15000000.00),
(2, '2022-04-18', 22000000.00),
(4, '2022-08-25', 17000000.00),
(5, '2022-12-30', 9000000.00),

(3, '2023-02-14', 30000000.00),
(1, '2023-05-09', 12000000.00),
(2, '2023-07-21', 14000000.00),
(4, '2023-10-11', 8000000.00),

(5, '2024-01-17', 35000000.00),
(2, '2024-03-22', 27000000.00),
(1, '2024-06-05', 16000000.00),
(3, '2024-09-19', 10000000.00),
(4, '2024-12-01', 7000000.00);

-- ========================================

SELECT 
    SUM(total_amount) AS total_revenue,
    COUNT(id) AS total_orders,
    AVG(total_amount) AS average_order_value
FROM orders;

-- ========================================

SELECT 
    EXTRACT(YEAR FROM order_date) AS order_year,
    SUM(total_amount) AS yearly_revenue
FROM orders
GROUP BY EXTRACT(YEAR FROM order_date)
ORDER BY order_year;

-- ========================================

SELECT 
    EXTRACT(YEAR FROM order_date) AS order_year,
    SUM(total_amount) AS yearly_revenue
FROM orders
GROUP BY EXTRACT(YEAR FROM order_date)
HAVING SUM(total_amount) > 50000000
ORDER BY order_year;

-- ========================================

SELECT *
FROM orders
ORDER BY total_amount DESC
LIMIT 5;
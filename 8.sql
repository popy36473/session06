

-- ========================================

CREATE TABLE Customer (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE Orders (
    id SERIAL PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount NUMERIC(10,2)
);

-- ========================================

INSERT INTO Customer (name) VALUES
('Nguyen Van A'),
('Tran Thi B'),
('Le Van C'),
('Pham Thi D'),
('Hoang Van E'),
('Do Thi F');

INSERT INTO Orders (customer_id, order_date, total_amount) VALUES
(1, '2024-01-10', 5000000.00),
(1, '2024-03-15', 7000000.00),
(2, '2024-02-20', 12000000.00),
(2, '2024-05-01', 3000000.00),
(3, '2024-01-25', 8000000.00),
(3, '2024-06-12', 9000000.00),
(4, '2024-04-18', 15000000.00),
(5, '2024-07-22', 2000000.00);

-- ========================================

SELECT 
    c.name AS customer_name,
    SUM(o.total_amount) AS total_spent
FROM Customer c
JOIN Orders o ON c.id = o.customer_id
GROUP BY c.id, c.name
ORDER BY total_spent DESC;

-- ========================================

SELECT 
    c.name AS customer_name,
    SUM(o.total_amount) AS total_spent
FROM Customer c
JOIN Orders o ON c.id = o.customer_id
GROUP BY c.id, c.name
HAVING SUM(o.total_amount) = (
    SELECT MAX(total_spent)
    FROM (
        SELECT SUM(total_amount) AS total_spent
        FROM Orders
        GROUP BY customer_id
    ) AS temp
);

-- ========================================

SELECT 
    c.id,
    c.name AS customer_name
FROM Customer c
LEFT JOIN Orders o ON c.id = o.customer_id
WHERE o.id IS NULL;

-- ========================================

SELECT 
    c.name AS customer_name,
    SUM(o.total_amount) AS total_spent
FROM Customer c
JOIN Orders o ON c.id = o.customer_id
GROUP BY c.id, c.name
HAVING SUM(o.total_amount) > (
    SELECT AVG(total_spent)
    FROM (
        SELECT SUM(total_amount) AS total_spent
        FROM Orders
        GROUP BY customer_id
    ) AS avg_table
)
ORDER BY total_spent DESC;
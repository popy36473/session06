


CREATE TABLE Product (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    category VARCHAR(50),
    price NUMERIC(10,2)
);

CREATE TABLE OrderDetail (
    id SERIAL PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT
);

INSERT INTO Product (name, category, price) VALUES
('Laptop Dell', 'Electronics', 15000000.00),
('iPhone 15', 'Electronics', 20000000.00),
('Ban hoc', 'Furniture', 3000000.00),
('Ghe xoay', 'Furniture', 2500000.00),
('Tai nghe Sony', 'Accessories', 2000000.00),
('Chuot Logitech', 'Accessories', 800000.00),
('May in HP', 'Electronics', 5000000.00);

INSERT INTO OrderDetail (order_id, product_id, quantity) VALUES
(1, 1, 2),
(1, 5, 1),
(2, 2, 1),
(2, 6, 3),
(3, 3, 4),
(3, 4, 2),
(4, 1, 1),
(4, 7, 2),
(5, 5, 5),
(6, 2, 2),
(6, 6, 10);

-- ========================================

SELECT
    p.name AS product_name,
    SUM(p.price * od.quantity) AS total_sales
FROM Product p
JOIN OrderDetail od ON p.id = od.product_id
GROUP BY p.id, p.name
ORDER BY total_sales DESC;

-- ========================================

SELECT
    p.category,
    AVG(p.price * od.quantity) AS avg_sales
FROM Product p
JOIN OrderDetail od ON p.id = od.product_id
GROUP BY p.category
ORDER BY p.category;

-- ========================================

SELECT
    p.category,
    AVG(p.price * od.quantity) AS avg_sales
FROM Product p
JOIN OrderDetail od ON p.id = od.product_id
GROUP BY p.category
HAVING AVG(p.price * od.quantity) > 20000000
ORDER BY p.category;

-- ========================================

SELECT
    p.name AS product_name,
    SUM(p.price * od.quantity) AS total_sales
FROM Product p
JOIN OrderDetail od ON p.id = od.product_id
GROUP BY p.id, p.name
HAVING SUM(p.price * od.quantity) > (
    SELECT AVG(product_total)
    FROM (
        SELECT SUM(p2.price * od2.quantity) AS product_total
        FROM Product p2
        JOIN OrderDetail od2 ON p2.id = od2.product_id
        GROUP BY p2.id
    ) AS avg_table
)
ORDER BY total_sales DESC;

-- ========================================

SELECT
    p.name AS product_name,
    COALESCE(SUM(od.quantity), 0) AS total_quantity_sold
FROM Product p
LEFT JOIN OrderDetail od ON p.id = od.product_id
GROUP BY p.id, p.name
ORDER BY p.id;
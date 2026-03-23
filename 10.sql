
-- 1. Tạo bảng
CREATE TABLE OldCustomers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE NewCustomers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(50)
);

-- 2. Dữ liệu mẫu
INSERT INTO OldCustomers (name, city) VALUES
('Nguyen Van A', 'Ha Noi'),
('Tran Thi B', 'Hai Phong'),
('Le Van C', 'Da Nang'),
('Pham Thi D', 'Ha Noi'),
('Hoang Van E', 'Can Tho');

INSERT INTO NewCustomers (name, city) VALUES
('Tran Thi B', 'Hai Phong'),
('Le Van C', 'Da Nang'),
('Do Thi F', 'Ha Noi'),
('Bui Van G', 'Da Nang'),
('Hoang Van E', 'Can Tho'),
('Ngo Thi H', 'Hue');

-- ========================================

SELECT name, city
FROM OldCustomers

UNION

SELECT name, city
FROM NewCustomers
ORDER BY name;

-- ========================================

SELECT name, city
FROM OldCustomers

INTERSECT

SELECT name, city
FROM NewCustomers
ORDER BY name;

-- ========================================

SELECT
    city,
    COUNT(*) AS customer_count
FROM (
    SELECT name, city FROM OldCustomers
    UNION
    SELECT name, city FROM NewCustomers
) AS all_customers
GROUP BY city
ORDER BY customer_count DESC, city;

-- ========================================

SELECT
    city,
    COUNT(*) AS customer_count
FROM (
    SELECT name, city FROM OldCustomers
    UNION
    SELECT name, city FROM NewCustomers
) AS all_customers
GROUP BY city
HAVING COUNT(*) = (
    SELECT MAX(city_count)
    FROM (
        SELECT city, COUNT(*) AS city_count
        FROM (
            SELECT name, city FROM OldCustomers
            UNION
            SELECT name, city FROM NewCustomers
        ) AS customers_union
        GROUP BY city
    ) AS city_stats
);
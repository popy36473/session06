-- Tạo bảng
CREATE TABLE Customer (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(20),
    points INT
);

-- Thêm 7 khách hàng
INSERT INTO Customer (name, email, phone, points) VALUES
('Anh Tuan', 'tuan@gmail.com', '0901234567', 100),
('Minh Anh', 'minh@gmail.com', '0907654321', 250),
('Bao Ngoc', NULL, '0911111111', 150), -- Người không có email
('Anh Tuan', 'tuan2@gmail.com', '0902222222', 300), -- Trùng tên để test DISTINCT
('Hoang Nam', 'nam@gmail.com', '0903333333', 500),
('Thuy Chi', 'chi@gmail.com', '0904444444', 450),
('Duc Kien', 'kien@gmail.com', '0905555555', 200);

SELECT DISTINCT name FROM Customer;


SELECT * FROM Customer 
WHERE email IS NULL;


SELECT * FROM Customer
ORDER BY points DESC
LIMIT 3 OFFSET 1;



SELECT * FROM Customer
ORDER BY name DESC;
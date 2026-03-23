CREATE TABLE Course (
    id SERIAL PRIMARY KEY,
    title VARCHAR(100),
    instructor VARCHAR(50),
    price NUMERIC(10, 2),
    duration INT -- số giờ học
);


INSERT INTO Course (title, instructor, price, duration) VALUES
('SQL Basic for Beginners', 'Nguyen Van A', 450000, 20),
('Advanced SQL Programming', 'Tran Thi B', 1200000, 40),
('Java Backend Course Demo', 'Le Van C', 0, 10),
('Fullstack Web Development', 'Pham Thanh D', 2500000, 60),
('Python for Data Science', 'Hoang E', 1800000, 35),
('UX/UI Design Demo', 'Dang F', 500000, 15);



UPDATE Course
SET price = price * 1.15
WHERE duration > 30;

DELETE FROM Course
WHERE title LIKE '%Demo%';


-- Cách dùng cho PostgreSQL
SELECT * FROM Course
WHERE title ILIKE '%SQL%';

-- Cách dùng chung (Standard SQL)
SELECT * FROM Course
WHERE LOWER(title) LIKE '%sql%';


SELECT * FROM Course
WHERE price BETWEEN 500000 AND 2000000
ORDER BY price DESC
LIMIT 3;
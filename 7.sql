-- ========================================

CREATE TABLE Department (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE Employee (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    department_id INT,
    salary NUMERIC(10,2)
);

-- ========================================

INSERT INTO Department (name) VALUES
('Kế toán'),
('Nhân sự'),
('Kỹ thuật'),
('Marketing'),
('Pháp chế');

INSERT INTO Employee (full_name, department_id, salary) VALUES
('Nguyen Van A', 1, 12000000.00),
('Tran Thi B', 1, 15000000.00),
('Le Van C', 2, 9000000.00),
('Pham Thi D', 2, 10000000.00),
('Hoang Van E', 3, 20000000.00),
('Do Thi F', 3, 18000000.00),
('Bui Van G', 3, 22000000.00),
('Ngo Thi H', 4, 8000000.00);

-- ========================================


SELECT 
    e.id,
    e.full_name,
    d.name AS department_name,
    e.salary
FROM Employee e
INNER JOIN Department d ON e.department_id = d.id;

-- ========================================

SELECT 
    d.name AS department_name,
    AVG(e.salary) AS avg_salary
FROM Department d
INNER JOIN Employee e ON d.id = e.department_id
GROUP BY d.name;

-- ========================================

SELECT 
    d.name AS department_name,
    AVG(e.salary) AS avg_salary
FROM Department d
INNER JOIN Employee e ON d.id = e.department_id
GROUP BY d.name
HAVING AVG(e.salary) > 10000000;


SELECT 
    d.id,
    d.name AS department_name
FROM Department d
LEFT JOIN Employee e ON d.id = e.department_id
WHERE e.id IS NULL;
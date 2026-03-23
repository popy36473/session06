CREATE TABLE Employee (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    department VARCHAR(50),
    salary NUMERIC(10, 2),
    hire_date DATE
);

INSERT INTO Employee (full_name, department, salary, hire_date) VALUES
('Nguyen Van An', 'IT', 15000000, '2023-05-15'),
('Tran Thi Binh', 'HR', 12000000, '2022-10-20'),
('Le Van Thanh', 'IT', 8000000, '2023-01-10'),
('Pham Thanh An', 'Marketing', 5500000, '2023-11-05'),
('Hoang Dieu Linh', 'IT', 20000000, '2021-03-12'),
('Dang Van Quan', 'Sales', 5800000, '2023-08-25');

UPDATE Employee
SET salary = salary * 1.1
WHERE department = 'IT';

DELETE FROM Employee
WHERE salary < 6000000;

SELECT * FROM Employee
WHERE full_name ILIKE '%An%';

SELECT * FROM Employee
WHERE hire_date BETWEEN '2023-01-01' AND '2023-12-31';
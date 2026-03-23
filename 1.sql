CREATE TABLE Product (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    category VARCHAR(50),
    price NUMERIC(10,2),
    stock INT
);

--Thêm 5 sản phẩm vào bảng bằng lệnh INSERT
insert into product(name,category,price,stock) values
('Laptop Dell Latitude 5530', 'Laptop', 15000000.00, 10),
('Logitech G Pro X Mouse', 'Accessories', 2500000.00, 25),
('Mechanical Keyboard AKKO', 'Accessories', 1850000.00, 15),
('Monitor LG 27 inch 4K', 'Monitor', 8900000.00, 8),
('RAM DDR4 16GB 3200MHz', 'Hardware', 1200000.00, 50);

--Hiển thị danh sách toàn bộ sản phẩm
select * from product

--Hiển thị 3 sản phẩm có giá cao nhất
select * from product
order by price desc
limit 3

--Hiển thị các sản phẩm thuộc danh mục “Điện tử” có giá nhỏ hơn 10,000,000

select * from product
where category='Accessories' and price < 10000000

--Sắp xếp sản phẩm theo số lượng tồn kho tăng dần
select * from product
order by stock asc

		

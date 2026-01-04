DROP database session05_ex1;
CREATE database session05_ex1;

use session05_ex1;

CREATE table products(
	product_id int primary key auto_increment,
    product_name varchar(255) not null,
    price decimal(10,2) not null,
    stock int check(stock >= 0),
    status enum('active', 'inactive')
);

INSERT INTO products (product_name, price, stock, status) VALUES
('Laptop', 1500000, 10, 'ACTIVE'),
('Mouse', 20, 100, 'ACTIVE'),
('Keyboard', 50, 50, 'ACTIVE'),
('Monitor', 300, 20, 'ACTIVE'),
('Printer', 200, 0, 'INACTIVE'),
('USB Cable', 10, 200, 'ACTIVE'),
('Webcam', 80, 15, 'ACTIVE'),
('Headphone', 120, 0, 'INACTIVE'),
('Tablet', 600, 8, 'ACTIVE'),
('Speaker', 150, 12, 'ACTIVE');

-- Lấy toàn bộ
SELECT * from products;

-- Lấy danh sách sản phẩm đang bán
SELECT * from products where status = 'active';

-- > 1.000.000
SELECT * from products where price > 1000000;

-- Đang bán, tăng dần
SELECT * from products where status = 'active' order by price asc;
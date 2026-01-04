DROP database session05_ex2;
CREATE database session05_ex2;

use session05_ex2;

CREATE table customers(
	customer_id int primary key auto_increment,
    full_name varchar(255) not null,
    email varchar(255) not null,
    city varchar(255) not null,
    status enum('active', 'inactive')
);

INSERT INTO customers (full_name, email, city, status) VALUES
('Nguyễn Văn An', 'an.nguyen@gmail.com', 'Hà Nội', 'active'),
('Trần Thị Bình', 'binh.tran@gmail.com', 'TP.HCM', 'active'),
('Lê Văn Cường', 'cuong.le@gmail.com', 'Đà Nẵng', 'inactive'),
('Phạm Thị Dung', 'dung.pham@gmail.com', 'Hải Phòng', 'active'),
('Hoàng Văn Em', 'em.hoang@gmail.com', 'Cần Thơ', 'inactive'),
('Vũ Thị Hoa', 'hoa.vu@gmail.com', 'Nha Trang', 'active'),
('Đặng Văn Khánh', 'khanh.dang@gmail.com', 'Huế', 'active'),
('Bùi Thị Lan', 'lan.bui@gmail.com', 'Bình Dương', 'inactive'),
('Đỗ Văn Minh', 'minh.do@gmail.com', 'Đồng Nai', 'active'),
('Ngô Thị Ngọc', 'ngoc.ngo@gmail.com', 'Vũng Tàu', 'active');

SELECT * from customers;

SELECT * from customers where city = 'TP.HCM';

SELECT * from customers where status = 'active' and city = 'Hà Nội';

SELECT * from customers order by full_name asc;




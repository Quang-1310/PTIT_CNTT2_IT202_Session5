DROP database session05_ex6;
CREATE database session05_ex6;

use session05_ex6;

CREATE table products(
	product_id int primary key auto_increment,
    product_name varchar(255) not null,
    price decimal(10,2) not null,
    stock int check(stock >= 0),
    status enum('active', 'inactive'),
    sold_quantity int check(sold_quantity >= 0)
);

INSERT INTO products (product_name, price, stock, status, sold_quantity) VALUES
('Laptop Dell Inspiron', 18500000.00, 20, 'active', 15),
('Chuột Logitech M331', 450000.00, 100, 'active', 60),
('Bàn phím cơ DareU EK75', 750000.00, 50, 'active', 30),
('Màn hình Samsung 24 inch', 3200000.00, 25, 'active', 18),
('Tai nghe Sony WH-1000XM4', 6500000.00, 10, 'inactive', 40),
('USB Sandisk 64GB', 280000.00, 200, 'active', 120),
('Ổ cứng SSD Kingston 512GB', 1450000.00, 35, 'active', 22),
('Webcam Logitech C920', 2100000.00, 15, 'inactive', 10),
('Loa Bluetooth JBL Go 3', 950000.00, 60, 'active', 45),
('Balo Laptop Xiaomi', 550000.00, 80, 'active', 55),
('iPad Gen 10 64GB', 10500000.00, 18, 'active', 12),
('iPhone 13 128GB', 17500000.00, 22, 'active', 19),
('Tai nghe AirPods Pro 2', 5900000.00, 14, 'active', 11),
('Sạc nhanh Anker 20W', 420000.00, 120, 'active', 70),
('Cáp sạc Type-C Baseus', 180000.00, 200, 'active', 130),
('Router WiFi TP-Link AX3000', 2350000.00, 16, 'active', 9),
('Máy in HP LaserJet 107w', 3250000.00, 8, 'inactive', 6),
('Camera an ninh Xiaomi 360', 980000.00, 40, 'active', 28),
('Chuột gaming Razer DeathAdder', 1350000.00, 30, 'active', 21),
('Bàn phím cơ Keychron K6', 2100000.00, 26, 'active', 17),
('Tai nghe Logitech G435', 1800000, 40, 'active', 20),
('Chuột Corsair Harpoon', 1250000, 35, 'active', 18),
('Bàn phím cơ Akko 3068', 1950000, 30, 'active', 22),
('SSD WD Blue 1TB', 2850000, 25, 'active', 16),
('Router Tenda AC10', 1500000, 45, 'active', 14),
('Webcam Rapoo C260', 1300000, 20, 'active', 11),
('Loa Bluetooth Sony XB13', 2200000, 28, 'active', 19),
('Ổ cứng HDD Toshiba 1TB', 1650000, 32, 'active', 13),
('Chuột SteelSeries Rival 3', 1450000, 38, 'active', 17),
('Bàn phím cơ Redragon K552', 1100000, 50, 'active', 25);

SELECT * from products where status = 'active' and price between 1000000 and 3000000 order by price asc limit 10;

SELECT * from products where status = 'active' and price between 1000000 and 3000000 order by price asc limit 10 offset 10;
CREATE database session05_ex5;

use session05_ex5;

CREATE table orders(
	order_id int primary key auto_increment,
    customer_id int unique not null,
    total_amount decimal(10,2),
    order_date date,
    status enum('pending', 'completed', 'cancelled')
);

INSERT INTO orders(customer_id, total_amount, order_date, status) VALUES
(1, 1500000.00, '2025-01-05', 'completed'),
(2, 2300000.50, '2025-01-06', 'pending'),
(3, 890000.00, '2025-01-07', 'cancelled'),
(4, 1250000.75, '2025-01-08', 'completed'),
(5, 540000.00, '2025-01-09', 'pending'),
(6, 3100000.00, '2025-01-10', 'completed'),
(7, 7600000.25, '2025-01-11', 'completed'),
(8, 1980000.00, '2025-01-12', 'cancelled'),
(9, 450000.00, '2025-01-13', 'pending'),
(10, 2750000.00, '2025-01-14', 'completed'),
(11, 980000.00, '2025-01-15', 'completed'),
(12, 1650000.50, '2025-01-16', 'pending'),
(13, 720000.00, '2025-01-17', 'completed'),
(14, 3450000.00, '2025-01-18', 'cancelled'),
(15, 560000.00, '2025-01-19', 'pending'),
(16, 4100000.00, '2025-01-20', 'completed'),
(17, 890000.75, '2025-01-21', 'completed'),
(18, 1250000.00, '2025-01-22', 'cancelled'),
(19, 2950000.00, '2025-01-23', 'pending'),
(20, 1780000.00, '2025-01-24', 'completed');

SELECT * from orders order by order_date desc limit 5;

SELECT * from orders order by order_date desc limit 5 offset 5;

SELECT * from orders order by order_date desc limit 5 offset 10;

SELECT * from orders where status = 'pending';
# 6.2. Practice Lab - Window Functions:

USE dandes_db;


# A) Create Table – myorders

DROP TABLE IF EXISTS myorders;

CREATE TABLE myorders (
  order_id      INT PRIMARY KEY,
  customer_name VARCHAR(50) NOT NULL,
  region        VARCHAR(20) NOT NULL,
  product_name  VARCHAR(50) NOT NULL,
  order_date    DATE NOT NULL,
  quantity      INT NOT NULL,
  unit_price    DECIMAL(10,2) NOT NULL,
  total_amount  DECIMAL(12,2) NOT NULL
);



# B) Insert Sample Data (30 rows)

INSERT INTO myorders
(order_id, customer_name, region, product_name, order_date, quantity, unit_price, total_amount)
VALUES
(101,'Sri','East','Laptop Sleeve',    '2024-01-05',1,5000.00,5000.00),
(102,'Vas','West','Wireless Mouse',   '2024-01-06',1,3000.00,3000.00),
(103,'sd','North','Keyboard',         '2024-01-06',1,7000.00,7000.00),
(104,'ds','South','Stapler',          '2024-01-05',1,3500.00,3500.00),
(105,'Hello','East','Desk Pad',       '2024-01-06',1,1200.00,1200.00),

(106,'Sri','East','Notebook',         '2024-01-07',1,2000.00,2000.00),
(107,'Vas','West','Pen Set',          '2024-01-07',1,1000.00,1000.00),
(108,'sd','North','USB Cable',        '2024-01-08',1,4000.00,4000.00),
(109,'Hai','West','USB Hub',          '2024-01-06',1,2500.00,2500.00),

(110,'Sri','East','Backpack',         '2024-01-09',1,8000.00,8000.00),
(111,'Vas','West','Headphones',       '2024-01-10',1,9000.00,9000.00),
(112,'sd','North','Fiction Book',     '2024-01-07',1,1500.00,1500.00),
(113,'ds','South','Rice Bag',         '2024-01-07',1,2200.00,2200.00),
(114,'Hello','East','Whiteboard',     '2024-01-08',1,1800.00,1800.00),

(115,'Vas','West','Office Chair',     '2024-01-08',1,6500.00,6500.00),
(116,'sd','North','Desk Lamp',        '2024-01-09',1,2500.00,2500.00),
(117,'ds','South','T-Shirt',          '2024-01-09',1,3200.00,3200.00),
(118,'Hai','West','Portable Speaker', '2024-01-09',1,4200.00,4200.00),

(119,'Sri','East','Laptop',           '2024-01-06',1,55000.00,55000.00),
(120,'Hello','East','Phone Stand',    '2024-01-10',1, 900.00, 900.00),
(121,'Hai','West','Desk Organizer',   '2024-01-10',1,1300.00,1300.00),

(122,'sd','North','Coffee Powder',    '2024-01-11',1, 700.00, 700.00),
(123,'ds','South','Jeans',            '2024-01-11',1,5200.00,5200.00),
(124,'Sri','East','External SSD',     '2024-01-10',1,8500.00,8500.00),
(125,'Vas','West','Notebook Pack',    '2024-01-10',1,1200.00,1200.00),

(126,'Sri','East','Mixer Grinder',    '2024-01-12',1,3200.00,3200.00),
(127,'sd','North','Cookbook',         '2024-01-13',1,4100.00,4100.00),
(128,'ds','South','Air Fryer',        '2024-01-13',1,9000.00,9000.00),
(129,'Hello','East','Bluetooth Keyboard','2024-01-12',1,2600.00,2600.00),
(130,'Hai','West','Bag Pack',         '2024-01-12',1,2700.00,2700.00);

CREATE DATABASE sales_management;
USE sales_management;

CREATE TABLE Product (
product_id VARCHAR(10) PRIMARY KEY,
product_name VARCHAR(255) NOT NULL,
manufacturer VARCHAR(100),
price DECIMAL(12,2),
stock INT
);

CREATE TABLE Customer (
customer_id VARCHAR(10) PRIMARY KEY,
full_name VARCHAR(255) NOT NULL,
email VARCHAR(255),
phone VARCHAR(15),
address TEXT
);

CREATE TABLE Orders (
order_id VARCHAR(10) PRIMARY KEY,
order_date DATE,
total_amount DECIMAL(12,2),
customer_id VARCHAR(10),
FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);

CREATE TABLE Order_Detail (
order_id VARCHAR(10),
product_id VARCHAR(10),
quantity INT,
price_at_time DECIMAL(18,2),
PRIMARY KEY (order_id, product_id),
FOREIGN KEY (order_id) REFERENCES orders (order_id),
FOREIGN KEY (product_id) REFERENCES product (product_id)
);

ALTER TABLE Orders ADD note TEXT;
ALTER TABLE Product CHANGE manufacturer nha_san_xuat VARCHAR (100);

DROP TABLE Oder_Detail;
DROP TABLE Oders;

INSERT INTO Product VALUES
('P01','legion 5 pro','lenovo',30000000,10),
('P02','iphone 17 prm','apple',37000000,20),
('P03','galaxy s25 ultral','samsung',18000000,15),
('P04','dell xps 13 ','dell',22000000,5),
('P05','asus tuf 15','asus',15000000,8);

INSERT INTO Customer VALUES
('C01','Nguyen van a','a@gmail.com','0987654321','HCM'),
('C02','Nguyen van b','b@gmail.com','0977854424','HN'),
('C03','Nguyen van c','c@gmail.com','0967657341','DN'),
('C04','Nguyen van d','d@gmail.com','0957654379','CT'),
('C05','Nguyen van e','e@gmail.com','0947654378','DN');

INSERT INTO Orders VALUES
('DH001','2026-04-28','45000000','C01',NULL),
('DH002','2026-04-29','20000000','C03',NULL),
('DH003','2026-04-30','18000000','C04',NULL),
('DH004','2026-05-01','22000000','C01',NULL),
('DH005','2026-05-02','15000000','C03',NULL);

INSERT INTO Order_Detail VALUES
('DH001','P01',1,25000000),
('DH002','P03',1,20000000),
('DH003','P02',1,20000000),
('DH004','P03',1,18000000),
('DH005','P04',1,22000000);

UPDATE Product
SET price = price * 1.1
WHERE nha_san_xuat = 'apple';

DELETE FROM Customer
WHERE phone IS NULL

SELECT *
FROM Product
WHERE price >=10000000 AND price <=20000000;
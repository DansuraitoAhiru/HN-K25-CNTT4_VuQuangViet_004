CREATE DATABASE admin_data;
use admin_data;

CREATE TABLE Customer (
	customer_id VARCHAR(5) PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    customer_email VARCHAR(100) NOT NULL UNIQUE,
    customer_phone VARCHAR(15) NOT NULL UNIQUE,
    customer_address VARCHAR(255)
);

CREATE TABLE Product (
	product_id VARCHAR(5) PRIMARY KEY,
    product_name VARCHAR(50) NOT NULL,
    product_price DECIMAL(10, 2) NOT NULL,
    category VARCHAR(20) NOT NULL,
    stock_quantity INT NOT NULL
);

CREATE TABLE Orders (
	order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id VARCHAR(5) NOT NULL,
    product_id VARCHAR(5) NOT NULL,
    order_date DATE NOT NULL,
    order_quantity INT NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY(customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY(product_id) REFERENCES Product(product_id)
);

CREATE TABLE Payment (
	payment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    payment_date DATE NOT NULL,
    payment_status VARCHAR(50),
    FOREIGN KEY(order_id) REFERENCES Orders(order_id)
);

INSERT INTO Customer (customer_id, customer_name, customer_email, customer_phone, customer_address)
VALUES 
	('C001', 'Nguyen Anh Tu', 'tu.nguyen@example.com', '0987654321', 'Hanoi'),
	('C002', 'Tran Thi Mai', 'mai.tran@example.com', '0987654322', 'Ho Chi Minh'),
	('C003', 'Le Minh Hoang', 'hoang.le@example.com', '0987654323', 'Danang'),
	('C004', 'Pham Hoang Nam', 'nam.pham@example.com', '0987654324', 'Hue'),
    ('C005', 'Vu Minh Thu', 'thu.vu@example.com', '0987654325', 'Hai Phong');

INSERT INTO Product (product_id, product_name, category, product_price, stock_quantity)
VALUES 
	('P001', 'Laptop Dell', 'Electronics', 15000.00, 10), 
    ('P002', 'iPhone 15', 'Electronics', 20000.00, 5),
	('P003', 'T-Shirt', 'Clothing', 200.00, 50),
	('P004', 'Running Shoes', 'Footwear', 1500.00, 20),
	('P005', 'Table Lamp', 'Furniture', 500.00, 15);
    
INSERT INTO Orders (customer_id, product_id, order_date, order_quantity, total_amount)
VALUES 
	('C001', 'P001', '2025-06-01', 1, 15000.00),
    ('C002', 'P003', '2025-06-02', 2, 400.00),
	('C003', 'P002', '2025-06-03', 1, 20000.00),
	('C001', 'P004', '2025-06-03', 1, 1500.00),
	('C005', 'P001', '2025-06-04', 2, 30000.00);
    
INSERT INTO Payment (order_id, payment_date, payment_method, payment_status)
VALUES 
	(1, '2025-06-01', 'Banking', 'Paid'),
	(2, '2025-06-02', 'Cash', 'Paid'),
	(3, '2025-06-03', 'Credit Card', 'Paid'),
	(4, '2025-06-04', 'Banking', 'Pending'),
	(5, '2025-06-05', 'Credit Card', 'Paid');
    
UPDATE Customer
SET customer_phone =  '0999888777'
WHERE customer_id = 'C001';

UPDATE Product
SET stock_quantity = stock_quantity + 50
WHERE product_id = 'P003';

UPDATE Product
SET product_price = product_price * 1.1
WHERE product_id = 'P003';

DELETE FROM Payment
WHERE payment_status = 'Pending' AND payment_method = 'Banking';

SELECT product_id, product_name, product_price FROM Product 
WHERE category =  'Electronics' AND product_price > 10000;

SELECT customer_name, customer_email, customer_address FROM Customer
WHERE customer_name LIKE 'Nguyen%';

SELECT order_id, order_date, total_amount FROM Orders
Order by total_amount DESC;

SELECT * FROM Payment
Order by payment_date DESC
LIMIT 3;

SELECT product_id, product_name FROM Product
LIMIT 3 OFFSET 2;

SELECT  o.order_id, c.customer_name , p.product_name, o.total_amount FROM Orders o
JOIN Customer c ON c.customer_id = o.customer_id
JOIN Product p ON p.product_id = o.product_id 
WHERE o.total_amount > 1000;

SELECT p.product_id, p.product_name, o.order_id FROM Product p
LEFT JOIN Orders o ON o.product_id = p.product_id;

SELECT p.category, SUM(o.total_amount) as Total_Revenue
FROM Orders o
JOIN Product p ON p.product_id = o.product_id
Group by p.category;

SELECT c.customer_name, COUNT(o.order_id) as Order_Count 
FROM Customer c
JOIN Orders o ON o.customer_id = c.customer_id
Group by c.customer_id
HAVING Order_Count > 2;

SELECT o.order_id, c.customer_name, o.total_amount FROM Orders o
JOIN Customer c ON c.customer_id = o.customer_id
WHERE o.total_amount > (SELECT AVG(total_amount) FROM Orders);

SELECT c.customer_name, c.customer_phone  FROM Customer c
JOIN Orders o ON o.customer_id = c.cutsomer_id
JOIN Product p ON p.product_id = o.product_id
WHERE c.customer_id IN (
	Select o2.customer_id FROM Orders o2
    WHERE o2.product_id IN (
		SELECT p2.product_id FROM Product p2
        WHERE p2.category = 'Electronics'
	)
);

SELECT o.order_id, c.customer_name, p.product_name, pa.payment_method, pa.payment_status 
FROM Orders o
JOIN Customer c ON c.customer_id = o.customer_id
JOIN Product p ON p.product_id = o.product_id 
JOIN Payment pa ON pa.order_id = o.order_id;

select * from Customer;
select * from Product;
select * from Payment;
select * from Orders;

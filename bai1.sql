CREATE DATABASE MiniMartDB;
USE MiniMartDB;

CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    address VARCHAR(255),
    customer_type ENUM('Normal','VIP') DEFAULT 'Normal'
);

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(150) NOT NULL,
    category VARCHAR(100),
    price DECIMAL(10,2) CHECK (price >= 0),
    stock INT CHECK (stock >= 0)
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    status ENUM('completed','cancelled') DEFAULT 'completed',
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT CHECK (quantity > 0),
    total_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);


INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyen Van A','0901111111','Ha Noi','VIP'),
('Tran Thi B','0902222222','Ha Noi','Normal'),
('Le Van C','0903333333','Hai Phong','VIP'),
('Pham Thi D','0904444444','Da Nang','Normal'),
('Hoang Van E','0905555555','HCM','Normal'),
('Do Thi F','0906666666','Hue','Normal'),
('Bui Van G','0907777777','Can Tho','Normal');


INSERT INTO products (product_name, category, price, stock) VALUES
('Sua tuoi','Food',20000,50),
('Banh mi','Food',10000,100),
('Nuoc ngot','Drink',15000,80),
('Cafe','Drink',30000,60),
('Tra sua','Drink',35000,40),
('Mi goi','Food',5000,200),
('Xa phong','Household',12000,70),
('Nuoc rua chen','Household',25000,30),
('Bot giat','Household',80000,20),
('Keo','Food',5000,0);

INSERT INTO orders (customer_id, order_date, status) VALUES
(1,'2026-04-01','completed'),
(2,'2026-04-02','completed'),
(3,'2026-04-03','cancelled'),
(4,'2026-04-04','completed'),
(5,'2026-04-05','completed');


INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1,1,2,40000),
(1,3,1,15000),

(2,2,3,30000),
(2,4,1,30000),

(3,5,2,70000),
(3,6,5,25000),

(4,7,2,24000),
(4,8,1,25000),
(4,3,2,30000),

(5,1,1,20000),
(5,9,1,80000),
(5,2,2,20000);

UPDATE products
SET stock = stock - 5
WHERE id = 1 AND stock >= 5;
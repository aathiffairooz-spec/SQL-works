create database lanka_fresh_db;
use lanka_fresh_db;
create table product(
    product_id int AUTO_INCREMENT PRIMARY  key,
    product_name varchar(60) not null,
    category varchar(30) not null,
    unit_price decimal(8,2) NOT NULL CHECK(unit_price>0),
    stock_aty int default 0,
    is_available boolean default true
);
DESC product;
INSERT INTO product (product_name, category, unit_price, stock_aty)
VALUE ('Red rice 5Kg', 'Grains', 1450.00, 40),
('Fresh milk 1L', 'Dairy', 520.00, 25),
('Ceylon tea 400g', 'Beverages', 1180.00, DEFAULT);
DESC product;
CREATE TABLE staff(
    staff_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(60) NOT NULL,
    emali VARCHAR(100) UNIQUE,
    role VARCHAR(30) DEFAULT 'Cashier',
    salary DECIMAL(10,2) NOT NULL CHECK(salary>0),
    start_date DATE NOT NULL
);
DESC staff;
SELECT * from staff;
INSERT INTO staff(full_name,emali,role,salary,start_date)
VALUES('Mohamed Aathif','aathif@example.com','Manager',1000,'2026-04-02'),
('Ruwan Jayasinghe','ruwan.j@example.com','Supervisor',85000,'2024-01-10'),
('Fathima Rizvi','fathima.rizvi@example.com','Cashier',55000,'2024-05-01'),
('Kasun Perera','Kasun.perera@example.com','Dirver',60000,'2024-07-22'),
('Nadeesha Fernando','Nadeesha.fernando@examle.com','Cashier',53000,'2024-11-22'),
('Arjun Kumar','Arjun.kumar@examle.com','Storekeeper',60000,'2024-08-29'),
('Tharindu Bandara','Tharindu.bandara@example.com','Delivery Rider',70000,'2024-05-30');

CREATE TABLE loyalty (
    LC_ID INT PRIMARY KEY,
    join_date TIMESTAMP,
    customer_id INT UNIQUE,
    FOREIGN KEY(customer_id) REFERENCES customer(customer_id)
);
DESCRIBE loyalty;
SELECT * FROM customer;
CREATE TABLE order_table(
    Ord_id INT PRIMARY KEY,
    Ord_date TIMESTAMP,
    customer_id INT,
    FOREIGN KEY(customer_id) REFERENCES customer(customer_id)
);
DESCRIBE order_table;

CREATE TABLE IF NOT EXISTS product(
    Product_id INT PRIMARY KEY,
    Product_name VARCHAR(30),
    Qty INT,
    unite_price DECIMAL(10,2)
);

CREATE TABLE order_items(
    Product_id INT,
    Ord_id INT,
    PRIMARY KEY(Product_id,Ord_id),
    FOREIGN KEY(Product_id) REFERENCES product(Product_id),
    FOREIGN KEY(Ord_id) REFERENCES order_table(Ord_id)
);

DESCRIBE order_items;

SELECT * FROM order_items;

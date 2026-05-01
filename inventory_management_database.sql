CREATE DATABASE inventory_management;
USE inventory_management;
CREATE TABLE Supplier(
supplier_id INT PRIMARY KEY,
supplier_name VARCHAR(50),
phone VARCHAR(15),
email VARCHAR(100),
address VARCHAR(100)
);
INSERT INTO Supplier(supplier_id,supplier_name,phone,email,address)
VALUES
(101,'Tech Distributors', '9876543210', 'tech@gmail.com', 'Delhi'),
(102,'Mobile Hub', '9123456780', 'mobile@gmail.com', 'Mumbai'),
(103,'Gadget World', '9988776655', 'gadget@gmail.com', 'Bangalore'),
(104,'ElectroMart', '9871112233', 'electro@gmail.com', 'Chennai'),
(105,'Digital Zone', '9812345678', 'digital@gmail.com', 'Hyderabad'),
(106,'Smart Tech', '9898989898', 'smart@gmail.com', 'Pune'),
(107,'Future Gadgets', '9765432109', 'future@gmail.com', 'Kolkata'),
(108,'NextGen Supplies', '9654321098', 'nextgen@gmail.com', 'Ahmedabad'),
(109,'Prime Electronics', '9543210987', 'prime@gmail.com', 'Surat'),
(110,'Urban Tech', '9432105656','urban@gmail.com','Delhi');

CREATE TABLE Product(
product_id INT PRIMARY KEY,
product_name VARCHAR(50),
category VARCHAR(50),
price DECIMAL(10),
supplier_id INT,
FOREIGN KEY(supplier_id) REFERENCES Supplier(supplier_id)
);

INSERT INTO Product(product_id,product_name,category,price,supplier_id)
VALUES
(1,'Laptop', 'Electronics', 55000.0, 101),
(2,'Smartphone', 'Electronics', 20000.0, 102),
(3,'Headphones', 'Accessories', 2000.0, 103),
(4,'Tablet', 'Electronics', 30000.0, 102),
(5,'Smartwatch', 'Accessories', 5000.0, 103),
(6,'Keyboard', 'Accessories', 1500.0, 104),
(7,'Mouse', 'Accessories', 800.0, 104),
(8,'Monitor', 'Electronics', 12000.0, 109),
(9,'Printer', 'Electronics', 7000.0, 105),
(10,'Camera', 'Electronics', 45000.0, 106),
(11,'Speaker', 'Accessories', 3000.0, 110),
(12,'Power Bank', 'Accessories', 1200.0, 108),
(13,'Charger', 'Accessories', 600.0, 107),
(14,'USB Cable', 'Accessories', 300.0, 107),
(15,'Router', 'Electronics', 2500.0, 110);


CREATE TABLE Customer(
customer_id INT PRIMARY KEY,
customer_name VARCHAR(50),
phone VARCHAR(15),
address VARCHAR(100)
);

INSERT INTO Customer(customer_id,customer_name,phone,address)
VALUES
(1,'Rahul Sharma', '9999999999', 'Jaipur'),
(2,'Amit Verma', '8888888888', 'Udaipur'),
(3,'Sneha Gupta', '7777777777', 'Delhi'),
(4,'Priya Singh', '6666666666', 'Mumbai'),
(5,'Rohit Kumar', '5555555555', 'Patna'),
(6,'Anjali Mehta', '4444444444', 'Ahmedabad'),
(7,'Vikas Jain', '3333333333', 'Indore'),
(8,'Neha Agarwal', '2222222222', 'Kota'),
(9,'Arjun Patel', '1111111111', 'Surat'),
(10,'Simran Kaur', '9998887776', 'Chandigarh'),
(11,'Karan Malhotra', '8887776665', 'Delhi'),
(12,'Pooja Sharma', '7776665554', 'Jaipur'),
(13,'Deepak Yadav', '6665554443', 'Lucknow'),
(14,'Nikita Sharma', '5554443332', 'Bhopal'),
(15,'Manish Gupta', '4443332221', 'Kanpur');

CREATE TABLE Orders(
order_id INT PRIMARY KEY,
order_date DATE,
quantity INT,
product_id INT,
customer_id INT,
FOREIGN KEY(product_id) REFERENCES Product(product_id),
FOREIGN KEY(customer_id) REFERENCES Customer(customer_id)
);
INSERT INTO Orders(order_id,order_date,quantity,product_id,customer_id)
VALUES
(1101,'2026-03-01', 2, 1, 1),
(1102,'2026-03-02', 1, 2, 2),
(1103,'2026-03-03', 3, 3, 3),
(1104,'2026-03-04', 1, 4, 4),
(1105,'2026-03-05', 2, 5, 5),
(1106,'2026-03-06', 4, 6, 6),
(1107,'2026-03-07', 1, 7, 7),
(1108,'2026-03-08', 2, 8, 8),
(1109,'2026-03-09', 3, 9, 9),
(1110,'2026-03-10', 1, 10, 10),
(1111,'2026-03-11', 2, 11, 11),
(1112,'2026-03-12', 1, 12, 12),
(1113,'2026-03-13', 5, 13, 13),
(1114,'2026-03-14', 2, 14, 14),
(1115,'2026-03-15', 3, 11, 15),
(1116,'2026-03-16', 1, 9, 1),
(1117,'2026-03-17', 2, 11, 2),
(1118,'2026-03-18', 1, 12, 3),
(1119,'2026-03-19', 2, 13, 4),
(1120,'2026-03-20', 3, 15, 5),
(1121,'2026-03-21', 2, 1, 6),
(1122,'2026-03-22', 1, 2, 7),
(1123,'2026-03-23', 4, 3, 8),
(1124,'2026-03-24', 2, 4, 9),
(1125,'2026-03-25', 1, 5, 10);

CREATE TABLE Inventory(
inventory_id INT PRIMARY KEY,
product_id INT,
stock_quantity INT,
reorder_level INT,
last_updated DATE,
FOREIGN KEY(product_id) REFERENCES Product(product_id)
);

INSERT INTO Inventory(inventory_id,product_id,stock_quantity,reorder_level,last_updated)
VALUES
(1,1, 25, 5, '2026-03-25'),
(2,2, 18, 5, '2026-03-25'),
(3,3, 60, 10, '2026-03-25'),
(4,4, 12, 3, '2026-03-25'),
(5,5, 30, 5, '2026-03-25'),
(6,6, 40, 10, '2026-03-25'),
(7,7, 50, 10, '2026-03-25'),
(8,8, 15, 5, '2026-03-25'),
(9,9, 20, 5, '2026-03-25'),
(10,10, 10, 3, '2026-03-25'),
(11,11, 35, 5, '2026-03-25'),
(12,12, 45, 10, '2026-03-25'),
(13,13, 70, 15, '2026-03-25'),
(14,14, 80, 20, '2026-03-25'),
(15,15, 22, 5, '2026-03-25');






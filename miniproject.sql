CREATE DATABASE Practice_08;
USE Practice_08;

CREATE TABLE Categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    gender ENUM('M','F'),
    birth_date DATE
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(15,2) NOT NULL CHECK (price > 0),
    category_id INT NOT NULL,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Order_Details (
    order_id INT,
    product_id INT,
    quantity INT NOT NULL CHECK (quantity > 0),
    price DECIMAL(15,2) CHECK (price > 0),
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

INSERT INTO Customers (full_name, email, gender, birth_date) VALUES
('Nguyen Van A', 'a@gmail.com', 'M', '2000-05-10'),
('Tran Thi B', 'b@gmail.com', 'F', '1998-07-21'),
('Le Van C', 'c@gmail.com', 'M', '2002-03-15'),
('Pham Thi D', 'd@gmail.com', 'F', '1995-12-01'),
('Hoang Van E', 'e@gmail.com', 'M', '1999-09-09'); 

INSERT INTO Categories (category_name) VALUES
('Điện tử'),
('Thời trang'),
('Gia dụng'),
('Sách'),
('Thể thao'); 

INSERT INTO Products (product_name, price, category_id) VALUES
('Laptop', 20000000, 1),
('Điện thoại', 15000000, 1),
('Áo thun', 200000, 2),
('Quần jean', 500000, 2),
('Nồi cơm', 1000000, 3),
('Sách SQL', 150000, 4),
('Giày thể thao', 1200000, 5); 

INSERT INTO Orders (customer_id, order_date) VALUES
(1, NOW()),
(2, NOW()),
(3, NOW()),
(4, NOW()),
(5, NOW()); 

INSERT INTO Order_Details (order_id, product_id, quantity, price) VALUES
(1, 1, 1, 20000000),
(1, 3, 2, 200000),
(2, 2, 1, 15000000),
(3, 4, 1, 500000),
(4, 7, 1, 1200000),
(5, 5, 1, 1000000);

UPDATE Products
SET price = 1000000
WHERE product_id = 3;

UPDATE Customers
SET email = 'anh1@gmail.com'
WHERE customer_id = 1;

SELECT 
    full_name AS 'Họ và tên', 
    email AS 'Email',
    CASE 
        WHEN gender = 'M' THEN 'Nam'
        WHEN gender = 'F' THEN 'Nữ' 
    END AS 'Giới tính'
FROM Customers; 

SELECT 
    full_name, 
    TIMESTAMPDIFF(YEAR, birth_date, CURDATE()) AS age
FROM Customers
ORDER BY age ASC
LIMIT 3;

SELECT 
    o.order_id, 
    c.full_name
FROM Orders o
INNER JOIN Customers c ON o.customer_id = c.customer_id;

SELECT 
    c.category_name, 
    COUNT(p.product_id) AS total_products
FROM Products p
JOIN Categories c ON p.category_id = c.category_id
GROUP BY c.category_name
HAVING COUNT(p.product_id) >= 2;

SELECT *
FROM Products
WHERE price > (SELECT AVG(price) FROM Products);

SELECT *
FROM Customers
WHERE customer_id NOT IN (SELECT customer_id FROM Orders);

SELECT *
FROM Products p
WHERE price = (
    SELECT MAX(p1.price)
    FROM Products p1
    WHERE p1.category_id = p.category_id
);
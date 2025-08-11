-- Tạo cơ sở dữ liệu
CREATE DATABASE IF NOT EXISTS ss5;
USE ss5;

-- Tạo bảng customers
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    address VARCHAR(255)
);

-- Tạo bảng orders
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATE NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL,
    status VARCHAR(50),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Tạo bảng products
CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    stock_quantity INT NOT NULL
);

-- Tạo bảng order_details để liên kết đơn hàng với sản phẩm
CREATE TABLE order_details (
    detail_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Thêm dữ liệu vào bảng customers
INSERT INTO customers (name, email, phone, address)
VALUES
('Nguyen Van An', 'nguyenvanan@example.com', '0901234567', '123 Le Loi, TP.HCM'),
('Tran Thi Bich', 'tranthibich@example.com', '0912345678', '456 Nguyen Hue, TP.HCM'),
('Le Van Cuong', 'levancuong@example.com', '0923456789', '789 Dien Bien Phu, Ha Noi');

-- Thêm dữ liệu vào bảng orders
INSERT INTO orders (customer_id, order_date, total_amount, status)
VALUES
(1, '2025-01-10', 500000, 'Pending'),
(1, '2025-01-12', 325000, 'Completed'),
(NULL, '2025-01-13', 450000, 'Cancelled'),
(3, '2025-01-14', 270000, 'Pending'),
(2, '2025-01-16', 850000, NULL);

-- Thêm dữ liệu vào bảng products
INSERT INTO products (product_name, category, price, stock_quantity)
VALUES
('Laptop Dell XPS 13', 'Electronics', 25999.99, 10),
('Nike Air Max 270', 'Footwear', 4999.00, 50),
('Samsung Galaxy S22', 'Electronics', 19999.99, 25),
('T-Shirt Uniqlo', 'Clothing', 299.99, 100),
('Apple AirPods Pro', 'Accessories', 5999.00, 15),
('T-Shirt Apolo', 'Clothing', 199.99, 100);

-- Thêm dữ liệu vào bảng order_details
INSERT INTO order_details (order_id, product_id, quantity)
VALUES
(1, 1, 1), -- Laptop Dell XPS 13
(1, 5, 2), -- AirPods Pro
(2, 2, 1), -- Nike Air Max
(4, 3, 1), -- Galaxy S22
(5, 4, 3); -- T-Shirt Uniqlo

-- Truy vấn 1: Lấy tất cả đơn hàng, kể cả không có khách hàng
SELECT 
    orders.order_id,
    orders.order_date,
    orders.total_amount,
    orders.status,
    customers.name AS customer_name,
    customers.email
FROM orders
LEFT JOIN customers ON orders.customer_id = customers.customer_id;

-- Truy vấn 2: Lấy tất cả khách hàng, kể cả không có đơn hàng
SELECT 
    customers.customer_id,
    customers.name,
    customers.email,
    orders.order_id,
    orders.total_amount,
    orders.status
FROM customers
LEFT JOIN orders ON customers.customer_id = orders.customer_id;

-- Truy vấn 3: Lấy đơn hàng có liên kết với khách hàng
SELECT 
    customers.name AS customer_name,
    orders.order_id,
    orders.order_date,
    orders.total_amount,
    orders.status
FROM customers
INNER JOIN orders ON customers.customer_id = orders.customer_id;

-- Truy vấn 4: Lấy chi tiết đơn hàng kèm tên sản phẩm
SELECT 
    orders.order_id,
    products.product_name,
    order_details.quantity,
    products.price,
    (order_details.quantity * products.price) AS line_total
FROM order_details
JOIN products ON order_details.product_id = products.product_id
JOIN orders ON order_details.order_id = orders.order_id;

-- Truy vấn 5: Tính tổng tiền từng đơn hàng từ chi tiết sản phẩm
SELECT 
    orders.order_id,
    SUM(order_details.quantity * products.price) AS calculated_total
FROM orders
JOIN order_details ON orders.order_id = order_details.order_id
JOIN products ON order_details.product_id = products.product_id
GROUP BY orders.order_id;
-- Tạo cơ sở dữ liệu và sử dụng
CREATE DATABASE IF NOT EXISTS ss5;
USE ss5;

-- Xóa bảng nếu đã tồn tại để tránh lỗi khi chạy lại
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;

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

-- Chèn dữ liệu vào bảng customers
INSERT INTO customers (name, email, phone, address)
VALUES
('Nguyen Van An', 'nguyenvanan@example.com', '0901234567', '123 Le Loi, TP.HCM'),
('Tran Thi Bich', 'tranthibich@example.com', '0912345678', '456 Nguyen Hue, TP.HCM'),
('Le Van Cuong', 'levancuong@example.com', '0923456789', '789 Dien Bien Phu, Ha Noi');

-- Chèn dữ liệu vào bảng orders
INSERT INTO orders (customer_id, order_date, total_amount, status)
VALUES
(1, '2025-01-10', 500000, 'Pending'),
(1, '2025-01-12', 325000, 'Completed'),
(NULL, '2025-01-13', 450000, 'Cancelled'),
(3, '2025-01-14', 270000, 'Pending'),
(2, '2025-01-16', 850000, NULL);

-- Chèn dữ liệu vào bảng products
INSERT INTO products (product_name, category, price, stock_quantity)
VALUES
('Laptop Dell XPS 13', 'Electronics', 25999.99, 10),
('Nike Air Max 270', 'Footwear', 4999.00, 50),
('Samsung Galaxy S22', 'Electronics', 19999.99, 25),
('T-Shirt Uniqlo', 'Clothing', 299.99, 100),
('Apple AirPods Pro', 'Accessories', 5999.00, 15),
('T-Shirt Apolo', 'Clothing', 199.99, 100);

-- Truy vấn 1: Lấy thông tin sản phẩm với giá mới tăng 10%
SELECT 
    product_id,
    product_name,
    price,
    ROUND(price * 1.10, 2) AS new_price
FROM products;

-- Truy vấn 2: Lọc sản phẩm có giá dưới 10,000 và tồn kho > 20
SELECT 
    product_id,
    product_name,
    price,
    stock_quantity
FROM products
WHERE price < 10000 AND stock_quantity > 20;

-- Truy vấn 3: Tính tổng giá trị tồn kho của từng sản phẩm
SELECT 
    product_id,
    product_name,
    price,
    stock_quantity,
    ROUND(price * stock_quantity, 2) AS total_stock_value
FROM products;

-- Truy vấn 4: Lọc sản phẩm thuộc danh mục 'Electronics' hoặc có giá > 20,000
SELECT 
    product_id,
    product_name
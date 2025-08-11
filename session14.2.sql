-- Sử dụng lại CSDL ss5
USE ss5;

-- Xóa bảng nếu đã tồn tại (để tránh lỗi khi chạy lại)
DROP TABLE IF EXISTS products;

-- Tạo bảng products
CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    stock_quantity INT NOT NULL
);

-- Thêm bản ghi vào bảng products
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

-- Truy vấn 4: Lọc sản phẩm thuộc danh mục Electronics hoặc có giá > 20,000
SELECT 
    product_id,
    product_name,
    category,
    price
FROM products
WHERE category = 'Electronics' OR price > 20000;
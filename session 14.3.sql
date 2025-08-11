-- Sử dụng lại CSDL ss5
USE ss5;

-- Xóa bảng nếu đã tồn tại để tránh lỗi khi chạy lại
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS courses;

-- Tạo bảng students
CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15)
);

-- Tạo bảng courses
CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    duration INT NOT NULL,
    fee DECIMAL(10, 2) NOT NULL
);

-- Tạo bảng enrollments
CREATE TABLE enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE NOT NULL,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- Thêm dữ liệu vào bảng students
INSERT INTO students (name, email, phone)
VALUES
('Nguyen Van An', 'nguyenvanan@example.com', '0901234567'),
('Tran Thi Bich', NULL, '0912345678'),
('Le Van Cuong', 'levancuong@example.com', NULL),
('Pham Minh Hoang', 'phamminhhoang@example.com', '0934567890'),
('Do Thi Ha', NULL, NULL),
('Hoang Quang Huy', 'hoangquanghuy@example.com', '0956789012');

-- Thêm dữ liệu vào bảng courses
INSERT INTO courses (course_name, duration, fee)
VALUES
('Python Basics', 30, 500000),
('Web Development', 50, 1000000),
('Data Science', 40, 1500000),
('Machine Learning', 60, 2000000),
('UI/UX Design', 20, 800000);

-- Thêm dữ liệu vào bảng enrollments
INSERT INTO enrollments (student_id, course_id, enrollment_date)
VALUES
(1, 1, '2025-01-10'), 
(2, 2, '2025-01-11'), 
(3, 3, '2025-01-12'), 
(4, 1, '2025-01-13'), 
(6, 2, '2025-01-15'), 
(1, 2, '2025-01-16'), 
(2, 3, '2025-01-17'), 
(3, 1, '2025-01-18');

-- Truy vấn 1: Lấy học viên đăng ký từ 12–18/01/2025 và học phí > 800,000, sắp xếp giảm dần theo học phí
SELECT 
    students.name AS student_name,
    students.email,
    courses.course_name,
    courses.fee,
    enrollments.enrollment_date
FROM enrollments
JOIN students ON enrollments.student_id = students.student_id
JOIN courses ON enrollments.course_id = courses.course_id
WHERE enrollments.enrollment_date BETWEEN '2025-01-12' AND '2025-01-18'
  AND courses.fee > 800000
ORDER BY courses.fee DESC;

-- Truy vấn 2: Lấy học viên đăng ký khóa học có học phí < 1,000,000 hoặc không phải "Python Basics", giới hạn 5 kết quả
SELECT 
    students.name AS student_name,
    courses.course_name,
    courses.fee
FROM enrollments
JOIN students ON enrollments.student_id = students.student_id
JOIN courses ON enrollments.course_id = courses.course_id
WHERE courses.fee < 1000000 OR courses.course_name != 'Python Basics'
LIMIT 5;

-- Truy vấn 3: Lấy học viên đăng ký khóa học "Web Development" hoặc "Data Science", sắp xếp theo ngày đăng ký tăng dần, giới hạn 3 kết quả
SELECT 
    students.name AS student_name,
    courses.course_name,
    courses.fee,
    enrollments.enrollment_date
FROM enrollments
JOIN students ON enrollments.student_id = students.student_id
JOIN courses ON enrollments.course_id = courses.course_id
WHERE courses.course_name IN ('Web Development', 'Data Science')
ORDER BY enrollments.enrollment_date ASC
LIMIT 3;
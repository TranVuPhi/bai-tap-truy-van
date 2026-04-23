-- CREATE DATABASE QuanLySach;
-- 
-- USE QuanLySach;
-- 
-- CREATE TABLE TacGia (
-- 	MaTacGia int auto_increment,
-- 	TenTacGia varchar(100) NOT NULL,
-- 	QuocTich varchar(50) NULL,
-- 	
-- 	primary key(MaTacGia)
-- );
-- 
-- CREATE TABLE Sach (
-- 	MaSach int auto_increment,
-- 	TieuDe varchar(200) NOT NULL,
-- 	NamXuatBan int NULL,
-- 	MaTacGia INT,
-- 	
-- 	primary key(MaSach)
-- );
-- 
-- ALTER TABLE Sach 
-- ADD CONSTRAINT FK_MaTacGia_Sach 
-- FOREIGN KEY(MaTacGia) 
-- REFERENCES TacGia(MaTacGia);
-- 
-- INSERT INTO TacGia (TenTacGia, QuocTich) 
-- VALUES ("Nguyễn Nhật Ánh", "Việt Nam");
-- INSERT INTO TacGia (TenTacGia, QuocTich) 
-- VALUES ("Haruki MuraKami", "Nhật Bản");
-- INSERT INTO TacGia (TenTacGia, QuocTich) 
-- VALUES ("J.K Rowling", "Anh");
-- 
-- INSERT INTO  Sach (TieuDe, NamXuatBan, MaTacGia) 
-- VALUES ("Mắt Biếc", "1990", 1);
-- INSERT INTO  Sach (TieuDe, NamXuatBan, MaTacGia) 
-- VALUES ("Tôi thấy hoa vàng trên cỏ xanh", "2005", 1);
-- INSERT INTO Sach (TieuDe, NamXuatBan, MaTacGia) 
-- VALUES ("Rừng Na Uy", "1987", 2);
-- INSERT INTO Sach (TieuDe, NamXuatBan, MaTacGia) 
-- VALUES ("Harry Potter và Hòn đá Phù Thuỷ", "1997", 3);
-- 
-- #1
-- SELECT * 
-- FROM Sach;
-- #2
-- SELECT * 
-- FROM TacGia 
-- WHERE QuocTich = "Việt Nam";
-- #3
-- SELECT s.TieuDe, t.TenTacGia 
-- FROM Sach s 
-- LEFT JOIN TacGia t 
-- ON s.MaTacGia = t.MaTacGia;
-- #4
-- SELECT * 
-- FROM Sach 
-- WHERE NamXuatBan > 1990;
-- #5
-- SELECT t.MaTacGia, t.TenTacGia, COUNT(s.MaSach) AS SoLuongSach 
-- FROM TacGia t 
-- INNER JOIN Sach s 
-- ON t.MaTacGia = s.MaTacGia 
-- GROUP BY t.MaTacGia, t.TenTacGia;
-- #6
-- SELECT t.MaTacGia, t.TenTacGia, COUNT(s.MaSach) AS SoLuongSach 
-- FROM TacGia t 
-- INNER JOIN Sach s 
-- ON t.MaTacGia = s.MaTacGia 
-- GROUP BY t.MaTacGia, t.TenTacGia 
-- ORDER BY SoLuongSach 
-- DESC LIMIT 1;
-- #HAVING
-- SELECT t.TenTacGia, COUNT(*) sl
-- FROM Sach s 
-- JOIN TacGia t 
-- ON s.MaTacGia = t.MaTacGia 
-- GROUP BY t.TenTacGia 
-- HAVING sl > 1;
-- 
-- ----------------------------------------------------------
-- -- Bai tap mysql
-- 
-- -- Tạo database và sử dụng nó
-- CREATE DATABASE IF NOT EXISTS shop_demo CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
-- USE shop_demo;
-- 
-- -- Bảng khách hàng
-- CREATE TABLE customers (
--     id INT PRIMARY KEY AUTO_INCREMENT,
--     name VARCHAR(100) NOT NULL,
--     email VARCHAR(100) NOT NULL,
--     registered_at DATE NOT NULL
-- );
-- 
-- -- Bảng sản phẩm
-- CREATE TABLE products (
--     id INT PRIMARY KEY AUTO_INCREMENT,
--     name VARCHAR(100) NOT NULL,
--     price DECIMAL(10,2) NOT NULL,
--     stock INT NOT NULL
-- );
-- 
-- -- Bảng đơn hàng
-- CREATE TABLE orders (
--     id INT PRIMARY KEY AUTO_INCREMENT,
--     customer_id INT NOT NULL,
--     order_date DATE NOT NULL,
--     total_amount DECIMAL(12,2) NOT NULL,
--     FOREIGN KEY (customer_id) REFERENCES customers(id)
-- );
-- 
-- -- Bảng chi tiết đơn hàng (mỗi dòng là 1 sản phẩm thuộc 1 đơn)
-- CREATE TABLE order_items (
--     id INT PRIMARY KEY AUTO_INCREMENT,
--     order_id INT NOT NULL,
--     product_id INT NOT NULL,
--     quantity INT NOT NULL,
--     price DECIMAL(10,2) NOT NULL,
--     FOREIGN KEY (order_id) REFERENCES orders(id),
--     FOREIGN KEY (product_id) REFERENCES products(id)
-- );
-- 
-- INSERT INTO customers (name, email, registered_at) VALUES
-- ('Trần Văn An', 'an.tran@gmail.com', '2024-01-03'),
-- ('Nguyễn Minh B', 'minhb@gmail.com', '2024-01-05'),
-- ('Lê Thị C', 'c.let@gmail.com', '2024-01-10'),
-- ('Phạm Hoàng D', 'd.pham@gmail.com', '2024-01-13'),
-- ('Đỗ Thúy E', 'thuydo@gmail.com', '2024-01-15'),
-- ('Hoàng Văn F', 'f.hoang@gmail.com', '2024-02-03'),
-- ('Bùi Đức G', 'g.bui@gmail.com', '2024-02-07'),
-- ('Trịnh Mai H', 'h.trinh@gmail.com', '2024-02-09'),
-- ('Vũ Hải I', 'i.vu@gmail.com', '2024-02-12'),
-- ('Đặng Nhật K', 'k.dang@gmail.com', '2024-02-14'),
-- ('Nguyễn Thị L', 'l.nguyen@gmail.com', '2024-02-17'),
-- ('Phan Văn M', 'm.phan@gmail.com', '2024-03-01'),
-- ('Đoàn Thị N', 'n.doan@gmail.com', '2024-03-05'),
-- ('Trương Minh O', 'o.truong@gmail.com', '2024-03-10'),
-- ('Võ Gia P', 'p.vo@gmail.com', '2024-03-15'),
-- ('Lý Hải Q', 'q.ly@gmail.com', '2024-03-21'),
-- ('Tạ Văn R', 'r.ta@gmail.com', '2024-03-25'),
-- ('Cao Thị S', 's.cao@gmail.com', '2024-04-01'),
-- ('Ngô Văn T', 't.ngo@gmail.com', '2024-04-08'),
-- ('Dương Thu U', 'u.duong@gmail.com', '2024-04-13');
-- 
-- INSERT INTO products (name, price, stock) VALUES
-- ('Bút bi Thiên Long', 5000, 100),
-- ('Vở Campus', 20000, 50),
-- ('Kéo nhỏ', 12000, 30),
-- ('Thước kẻ 20cm', 7000, 60),
-- ('Tẩy Student', 3000, 100),
-- ('Gôm Pentel', 4000, 90),
-- ('Bìa nhựa', 15000, 70),
-- ('Bút chì 2B', 3500, 80),
-- ('Gọt bút chì', 6000, 40),
-- ('Tập A4', 25000, 40),
-- ('Giấy note', 8000, 55),
-- ('Bút dạ quang', 12000, 35),
-- ('Compas', 30000, 25),
-- ('Bảng con', 18000, 50),
-- ('Bút lông bảng', 7000, 80),
-- ('Kẹp giấy', 4000, 100),
-- ('Hồ dán', 6000, 60),
-- ('Sổ tay', 15000, 90),
-- ('Mực bút máy', 20000, 25),
-- ('Kẹp tài liệu', 18000, 30);
-- 
-- INSERT INTO orders (customer_id, order_date, total_amount) VALUES
-- (1, '2024-01-05', 150000),
-- (2, '2024-01-07', 230000),
-- (3, '2024-01-12', 50000),
-- (4, '2024-01-14', 110000),
-- (5, '2024-01-16', 72000),
-- (6, '2024-02-05', 135000),
-- (7, '2024-02-09', 98000),
-- (8, '2024-02-13', 128000),
-- (9, '2024-02-17', 60000),
-- (10, '2024-02-19', 157000),
-- (11, '2024-02-21', 81000),
-- (12, '2024-03-03', 44000),
-- (13, '2024-03-06', 205000),
-- (14, '2024-03-12', 157000),
-- (15, '2024-03-16', 129000),
-- (16, '2024-03-22', 143000),
-- (17, '2024-03-27', 95000),
-- (18, '2024-04-03', 128000),
-- (19, '2024-04-09', 100000),
-- (20, '2024-04-14', 132000);
-- 
-- INSERT INTO order_items (order_id, product_id, quantity, price) VALUES
-- (1, 1, 10, 5000),    (1, 2, 2, 20000),      (1, 3, 3, 12000),
-- (2, 2, 5, 20000),    (2, 4, 4, 7000),       (2, 5, 2, 3000),
-- (3, 1, 3, 5000),     (3, 8, 2, 3500),       (3, 9, 1, 6000),
-- (4, 2, 1, 20000),    (4, 3, 6, 12000),      (4, 7, 1, 15000),
-- (5, 5, 7, 3000),     (5, 6, 5, 4000),       (5, 10, 1, 25000),
-- (6, 1, 5, 5000),     (6, 2, 1, 20000),      (6, 12, 2, 12000),
-- (7, 3, 8, 12000),    (7, 4, 2, 7000),       (7, 5, 3, 3000),
-- (8, 2, 3, 20000),    (8, 11, 4, 8000),      (8, 15, 5, 7000),
-- (9, 1, 2, 5000),     (9, 3, 4, 12000),      (9, 6, 3, 4000),
-- (10, 1, 7, 5000),    (10, 13, 2, 30000),    (10, 18, 1, 15000),
-- (11, 2, 2, 20000),   (11, 5, 5, 3000),      (11, 8, 3, 3500),
-- (12, 3, 5, 12000),   (12, 7, 2, 15000),     (12, 14, 1, 18000),
-- (13, 2, 3, 20000),   (13, 9, 2, 6000),      (13, 17, 2, 15000),
-- (14, 1, 5, 5000),    (14, 10, 3, 25000),    (14, 11, 1, 8000),
-- (15, 1, 2, 5000),    (15, 4, 7, 7000),      (15, 5, 5, 3000),
-- (16, 2, 6, 20000),   (16, 3, 1, 12000),     (16, 6, 3, 4000),
-- (17, 7, 3, 15000),   (17, 8, 5, 3500),      (17, 12, 2, 12000),
-- (18, 1, 4, 5000),    (18, 13, 1, 30000),    (18, 14, 2, 18000),
-- (19, 2, 1, 20000),   (19, 16, 4, 4000),     (19, 17, 3, 15000),
-- (20, 3, 6, 12000),   (20, 15, 2, 7000),     (20, 19, 2, 20000);
-- 
-- -- Bai 1. Liệt kê tất cả đơn hàng và tên khách hàng
-- SELECT o.id, c.name, o.total_amount, o.order_date
-- FROM orders o 
-- JOIN customers c ON o.customer_id = c.id;
-- 
-- -- Bai 2. Liệt kê chi tiết sản phẩm trong từng đơn hàng
-- SELECT o.id, c.name, p.name, oi.quantity, oi.price, o.total_amount
-- FROM order_items oi
-- JOIN orders o ON oi.order_id = o.id
-- JOIN customers c ON o.customer_id = c.id 
-- JOIN products p ON oi.product_id = p.id;
-- 
-- -- Bai 3. Thống kê tổng số đơn hàng và tổng tiền mỗi khách hàng từng đặt
-- SELECT c.name, SUM(oi.quantity) AS 'Tổng Đơn', SUM(o.total_amount) AS 'Tổng Tiền'
-- FROM customers c
-- JOIN orders o ON c.id = o.customer_id
-- JOIN order_items oi ON o.id = oi.order_id 
-- GROUP BY c.name;
-- 
-- -- Bai 4. Thống kê số đơn hàng từng tháng (dùng cho biểu đồ cột)
-- SELECT month(order_date), COUNT(o.id) 
-- FROM orders o 
-- GROUP BY month(order_date);
-- 
-- -- Bai 5. Thống kê số lượng từng sản phẩm đã bán (dùng cho pie chart)
-- SELECT p.name, SUM(oi.quantity) 
-- FROM products p 
-- JOIN order_items oi ON p.id = oi.product_id 
-- GROUP BY p.name;
-- 
-- -- Bai 6. Thống kê tổng doanh thu theo tháng (dùng cho line chart)
-- SELECT month(order_date), SUM(o.total_amount) 
-- FROM orders o
-- GROUP BY month(order_date);
-- 
-- -- Bai 7. Top 5 khách hàng chi tiêu nhiều nhất (table + bar chart)
-- SELECT c.name, SUM(oi.quantity * oi.price) AS 'Tổng chi tiêu'
-- FROM order_items oi 
-- JOIN orders o ON oi.order_id = o.id
-- JOIN customers c ON o.customer_id = c.id 
-- GROUP BY c.name 
-- ORDER BY 'Tổng chi tiêu' 
-- DESC LIMIT 5;
-- 
-- -- Bai 8. Thống kê từng khách hàng đã mua những sản phẩm gì, tổng số lượng từng sản phẩm
-- SELECT c.name, p.name, oi.quantity 
-- FROM order_items oi 
-- JOIN orders o ON oi.order_id = o.id 
-- JOIN products p ON oi.product_id = p.id 
-- JOIN customers c ON o.customer_id = c.id;
-- 
-- -- Bai 9. Liệt kê khách hàng đã từng mua từ 2 loại sản phẩm khác nhau trở lên
-- SELECT c.name, COUNT(DISTINCT oi.product_id) AS total_products
-- FROM customers c
-- JOIN orders o ON c.id = o.customer_id
-- JOIN order_items oi ON o.id = oi.order_id
-- GROUP BY c.name
-- HAVING COUNT(DISTINCT oi.product_id) >= 2;
-- 
-- -- Bai 10. Thống kê số lượng từng sản phẩm đã bán được theo từng tháng
-- SELECT 
--     MONTH(o.order_date) AS month,
--     p.name,
--     SUM(oi.quantity) AS total_quantity
-- FROM order_items oi
-- JOIN orders o ON oi.order_id = o.id
-- JOIN products p ON oi.product_id = p.id
-- GROUP BY MONTH(o.order_date), p.name
-- ORDER BY month, p.name;

----------------------------------------------------------

-- Bai tap mysql 2

CREATE DATABASE IF NOT EXISTS book_management CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE book_management;

CREATE TABLE Books (
    BookID INT PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    YearPublished INT
);

CREATE TABLE Members (
    MemberID INT PRIMARY KEY,
    Name VARCHAR(100),
    Gender VARCHAR(10),
    City VARCHAR(50),
    JoinDate DATE
);
 CREATE TABLE Borrowings (
    BorrowID INT PRIMARY KEY,
    MemberID INT,
    BookID INT,
    BorrowDate DATE,
    ReturnDate DATE,
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID),
    FOREIGN KEY (BookID) REFERENCES Books(BookID)
);

INSERT INTO Books (BookID, Title, Author, Genre, YearPublished) VALUES
(1, 'Dế Mèn Phiêu Lưu Ký', 'Tô Hoài', 'Thiếu nhi', 1941),
(2, 'Harry Potter 1', 'J.K. Rowling', 'Fantasy', 1997),
(3, 'Harry Potter 2', 'J.K. Rowling', 'Fantasy', 1998),
(4, 'Tắt Đèn', 'Ngô Tất Tố', 'Hiện thực', 1939),
(5, 'Lão Hạc', 'Nam Cao', 'Hiện thực', 1943),
(6, 'Chí Phèo', 'Nam Cao', 'Hiện thực', 1941),
(7, 'Sherlock Holmes', 'Arthur Conan Doyle', 'Trinh thám', 1892),
(8, 'Đắc Nhân Tâm', 'Dale Carnegie', 'Kỹ năng sống', 1936),
(9, 'Cuốn Theo Chiều Gió', 'Margaret Mitchell', 'Lãng mạn', 1936),
(10, '1984', 'George Orwell', 'Chính trị', 1949),
(11, 'Bố Già', 'Mario Puzo', 'Tội phạm', 1969),
(12, 'Sapiens', 'Yuval Noah Harari', 'Lịch sử', 2011),
(13, 'Người Bán Hàng Vĩ Đại Nhất Thế Giới', 'Og Mandino', 'Kỹ năng sống', 1968),
(14, 'Giết Con Chim Nhại', 'Harper Lee', 'Văn học', 1960),
(15, 'Thép Đã Tôi Thế Đấy', 'Nikolai Ostrovsky', 'Cách mạng', 1936),
(16, 'Chiến Tranh và Hòa Bình', 'Leo Tolstoy', 'Lịch sử', 1869),
(17, 'Cánh Đồng Bất Tận', 'Nguyễn Ngọc Tư', 'Hiện thực', 2005),
(18, 'Tôi Thấy Hoa Vàng Trên Cỏ Xanh', 'Nguyễn Nhật Ánh', 'Thiếu nhi', 2010),
(19, 'Một Thoáng Ta Rực Rỡ Ở Nhân Gian', 'Ocean Vuong', 'Tự truyện', 2019),
(20, 'Tuổi Trẻ Đáng Giá Bao Nhiêu', 'Rosie Nguyễn', 'Truyền cảm hứng', 2016),
(21, 'Mắt Biếc', 'Nguyễn Nhật Ánh', 'Lãng mạn', 1990),
(22, 'Nhà Giả Kim', 'Paulo Coelho', 'Tư tưởng', 1988),
(23, 'Kẻ Trộm Sách', 'Markus Zusak', 'Văn học', 2005),
(24, 'Không Gia Đình', 'Hector Malot', 'Phiêu lưu', 1878),
(25, 'Vô Thường', 'Nguyễn Bỉnh Khiêm', 'Triết học', 1600),
(26, 'Hoàng Tử Bé', 'Antoine de Saint-Exupéry', 'Thiếu nhi', 1943),
(27, 'Totto-chan', 'Tetsuko Kuroyanagi', 'Tự truyện', 1981),
(28, 'Con Đường Hồi Giáo', 'Lê Tự Minh', 'Ký sự', 2021),
(29, 'Điều Kỳ Diệu Ở Phòng Giam Số 7', 'Yoo Young-ah', 'Cảm động', 2013),
(30, 'Chiếc Lá Cuối Cùng', 'O. Henry', 'Truyện ngắn', 1907);

INSERT INTO Members (MemberID, Name, Gender, City, JoinDate) VALUES
(1, 'Nguyễn Văn A', 'Nam', 'Hanoi', '2020-01-01'),
(2, 'Trần Thị B', 'Nữ', 'Hanoi', '2020-02-15'),
(3, 'Lê Văn C', 'Nam', 'Hue', '2021-03-20'),
(4, 'Phạm Thị D', 'Nữ', 'Da Nang', '2021-04-25'),
(5, 'Ngô Văn E', 'Nam', 'HCM', '2021-05-30'),
(6, 'Hoàng Thị F', 'Nữ', 'Can Tho', '2021-06-10'),
(7, 'Bùi Văn G', 'Nam', 'Da Nang', '2021-07-15'),
(8, 'Đặng Thị H', 'Nữ', 'Hue', '2021-08-20'),
(9, 'Vũ Văn I', 'Nam', 'Hanoi', '2021-09-25'),
(10, 'Phan Thị K', 'Nữ', 'HCM', '2021-10-01'),
(11, 'Trịnh Văn L', 'Nam', 'Hanoi', '2021-10-10'),
(12, 'Lâm Thị M', 'Nữ', 'HCM', '2021-10-20'),
(13, 'Dương Văn N', 'Nam', 'Hue', '2021-10-30'),
(14, 'Kiều Thị O', 'Nữ', 'Can Tho', '2021-11-01'),
(15, 'Nguyễn Văn P', 'Nam', 'Da Nang', '2021-11-10'),
(16, 'Trần Thị Q', 'Nữ', 'Hanoi', '2021-11-20'),
(17, 'Lê Văn R', 'Nam', 'HCM', '2021-11-30'),
(18, 'Phạm Thị S', 'Nữ', 'Hue', '2021-12-01'),
(19, 'Ngô Văn T', 'Nam', 'Da Nang', '2021-12-10'),
(20, 'Hoàng Thị U', 'Nữ', 'Can Tho', '2021-12-15'),
(21, 'Bùi Văn V', 'Nam', 'HCM', '2022-01-01'),
(22, 'Đặng Thị X', 'Nữ', 'Hue', '2022-01-10'),
(23, 'Vũ Văn Y', 'Nam', 'Hanoi', '2022-01-15'),
(24, 'Phan Thị Z', 'Nữ', 'Da Nang', '2022-01-20'),
(25, 'Trịnh Văn AA', 'Nam', 'Hanoi', '2022-01-25'),
(26, 'Lâm Thị AB', 'Nữ', 'HCM', '2022-02-01'),
(27, 'Dương Văn AC', 'Nam', 'Hue', '2022-02-10'),
(28, 'Kiều Thị AD', 'Nữ', 'Can Tho', '2022-02-15'),
(29, 'Nguyễn Văn AE', 'Nam', 'HCM', '2022-02-20'),
(30, 'Trần Thị AF', 'Nữ', 'Hanoi', '2022-02-25');

INSERT INTO Borrowings (BorrowID, MemberID, BookID, BorrowDate, ReturnDate) VALUES
(1, 1, 1, '2022-03-01', '2022-03-10'),
(2, 2, 3, '2022-03-02', NULL),
(3, 3, 5, '2022-03-05', '2022-03-12'),
(4, 4, 7, '2022-03-06', NULL),
(5, 5, 2, '2022-03-10', '2022-03-15'),
(6, 6, 9, '2022-03-12', '2022-03-22'),
(7, 7, 8, '2022-03-14', NULL),
(8, 8, 10, '2022-03-16', '2022-03-25'),
(9, 9, 12, '2022-03-18', NULL),
(10, 10, 11, '2022-03-20', NULL),
(11, 11, 15, '2022-03-22', '2022-03-30'),
(12, 12, 14, '2022-03-23', NULL),
(13, 13, 4, '2022-03-24', NULL),
(14, 14, 6, '2022-03-25', NULL),
(15, 15, 13, '2022-03-26', '2022-04-01'),
(16, 16, 17, '2022-03-27', NULL),
(17, 17, 16, '2022-03-28', NULL),
(18, 18, 18, '2022-03-29', '2022-04-04'),
(19, 19, 20, '2022-03-30', NULL),
(20, 20, 19, '2022-04-01', NULL),
(21, 21, 21, '2022-04-02', NULL),
(22, 22, 22, '2022-04-03', NULL),
(23, 23, 23, '2022-04-04', '2022-04-10'),
(24, 24, 24, '2022-04-05', NULL),
(25, 25, 25, '2022-04-06', NULL),
(26, 26, 26, '2022-04-07', NULL),
(27, 27, 27, '2022-04-08', '2022-04-15'),
(28, 28, 28, '2022-04-09', NULL),
(29, 29, 29, '2022-04-10', NULL),
(30, 30, 30, '2022-04-11', NULL);

-- Bai 1: Tìm tất cả các sách thuộc thể loại “Khoa học”
SELECT *
FROM Books
WHERE Genre = 'Khoa học';
-- Bai 2: Liệt kê các thành viên sống tại thành phố “Hanoi”
SELECT *
FROM Members
WHERE City = 'Hanoi';
-- Bai 3: Tìm các sách xuất bản sau năm 2015
SELECT *
FROM Books
WHERE YearPublished > 2015;
-- Bai 4: Đếm số lượng sách theo từng thể loại
SELECT Genre, COUNT(*) AS total_books
FROM Books
GROUP BY Genre;
-- Bai 5: Liệt kê tên các thành viên và số lần họ mượn sách
SELECT m.Name, COUNT(b.BorrowID) AS total_borrow
FROM Members m
LEFT JOIN Borrowings b ON m.MemberID = b.MemberID
GROUP BY m.Name, m.MemberID;
-- Bai 6: Tìm những sách chưa từng được mượn
SELECT b.*
FROM Books b
LEFT JOIN Borrowings br ON b.BookID = br.BookID
WHERE br.BookID IS NULL;
-- Bai 7: Liệt kê các thành viên mượn hơn 5 cuốn sách
SELECT m.Name, COUNT(b.BorrowID) AS total_borrow
FROM Members m
JOIN Borrowings b ON m.MemberID = b.MemberID
GROUP BY m.Name
HAVING COUNT(b.BorrowID) > 5;
-- Bai 8: Tìm thành viên có tổng số ngày giữ sách nhiều nhất
SELECT m.Name,
       SUM(DATEDIFF(IFNULL(b.ReturnDate, CURDATE()), b.BorrowDate)) AS total_days
FROM Members m
JOIN Borrowings b ON m.MemberID = b.MemberID
GROUP BY m.Name
ORDER BY total_days DESC
LIMIT 1;
-- Bai 9: Liệt kê tên thành viên và số cuốn sách họ đã mượn kèm số sách chưa trả
SELECT m.Name,
       COUNT(b.BorrowID) AS total_borrowed,
       SUM(CASE WHEN b.ReturnDate IS NULL THEN 1 ELSE 0 END) AS not_returned
FROM Members m
LEFT JOIN Borrowings b ON m.MemberID = b.MemberID
GROUP BY m.Name;
-- Bai 10: Liệt kê các thành viên đã mượn sách thể loại “Tiểu thuyết” ít nhất 2 lần
SELECT m.Name, COUNT(*) AS total
FROM Members m
JOIN Borrowings b ON m.MemberID = b.MemberID
JOIN Books bk ON b.BookID = bk.BookID
WHERE bk.Genre = 'Tiểu thuyết'
GROUP BY m.Name
HAVING COUNT(*) >= 2;
-- Bai 11: Tìm thành viên đã mượn sách nhưng chưa trả .
SELECT m.Name, b.BookkID, b.BorrowDate
FROM Members m
JOIN Borrowings b ON m.MemberID = b.MemberID
WHERE b.ReturnDate IS NULL;
-- Bai 12: Liệt kê 3 thể loại sách được mượn nhiều nhất
SELECT bk.Genre, COUNT(*) AS total_borrow
FROM Borrowings b
JOIN Books bk ON b.BookID = bk.BookID
GROUP BY bk.Genre
ORDER BY total_borrow DESC
LIMIT 3;
-- Bai 13: Liệt kê tên thành viên và tên sách họ đã mượn lần gần nhất
SELECT m.Name, b.Title
FROM Members m
JOIN Borrowings br ON m.MemberID = br.MemberID
JOIN Books b ON br.BookID = b.BookID
WHERE br.BorrowDate = (
    SELECT MAX(br2.BorrowDate)
    FROM Borrowings br2
    WHERE br2.MemberID = m.MemberID
);











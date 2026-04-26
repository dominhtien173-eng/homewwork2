CREATE DATABASE bookstore;
USE bookstore;

CREATE TABLE author (
    author_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    birthday DATE
);

CREATE TABLE book (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    genre VARCHAR(100),
    price DECIMAL(10,2),
    author_id INT,
    FOREIGN KEY (author_id) REFERENCES author(author_id)
);

CREATE TABLE customer (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(20)
);

INSERT INTO author (name, birthday) VALUES
('Nguyễn Nhật Ánh', '1955-05-07'),
('Agatha Christie', '1890-09-15'),
('Dale Carnegie', '1888-11-24');

INSERT INTO book (title, genre, price, author_id) VALUES
('Mắt Biếc', 'Văn học', 80000, 1),
('Cho tôi xin một vé đi tuổi thơ', 'Văn học', 90000, 1),
('Kính vạn hoa', 'Văn học', 75000, 1),

('Án mạng trên chuyến tàu tốc hành phương Đông', 'Trinh thám', 120000, 2),
('Vụ án mạng bí ẩn ở Styles', 'Trinh thám', 110000, 2),

('Đắc nhân tâm', 'Kỹ năng', 100000, 3),
('Quẳng gánh lo đi và vui sống', 'Kỹ năng', 95000, 3),
('Nghệ thuật giao tiếp', 'Kỹ năng', 105000, 3);

INSERT INTO customer (name, email, phone) VALUES
('Nguyễn Văn A', 'vana@gmail.com', '0901111111'),
('Trần Thị B', 'thib@gmail.com', '0902222222'),
('Lê Văn C', 'vanc@gmail.com', '0903333333'),
('Phạm Thị D', 'thid@gmail.com', '0904444444'),
('Hoàng Văn E', 'vane@gmail.com', '0905555555');

INSERT INTO customer (name, email, phone) VALUES
('Nguyễn Văn F', 'vana@gmail.com', '0906666666');



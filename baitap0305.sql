CREATE DATABASE Cine_Magic;
USE Cine_Magic;

CREATE TABLE movies (
    movie_id INT AUTO_INCREMENT PRIMARY KEY,
    movie_title VARCHAR(255) NOT NULL,
    duration_minutes INT NOT NULL,
    age_restriction INT DEFAULT 0
);

CREATE TABLE rooms (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_name VARCHAR(50) NOT NULL,
    max_seats INT NOT NULL,
    room_status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE showtimes (
    showtime_id INT AUTO_INCREMENT PRIMARY KEY,
    movie_id INT NOT NULL,
    room_id INT NOT NULL,
    show_time DATETIME NOT NULL,
    ticket_price DECIMAL(10, 2) NOT NULL CHECK (ticket_price >= 0),
    CONSTRAINT FOREIGN KEY (movie_id) REFERENCES movies(movie_id),
	CONSTRAINT FOREIGN KEY (room_id) REFERENCES rooms(room_id)
);

CREATE TABLE bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    showtime_id INT NOT NULL,
    customer_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    booking_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (showtime_id) REFERENCES showtimes(showtime_id)
);

INSERT INTO movies (movie_title, duration_minutes, age_restriction) 
VALUES
('Godzilla x Kong: Đế Chế Mới', 115, 13),
('Dune: Hành Tinh Cát - Phần 2', 166, 13),
('Mai', 131, 18),
('Kung Fu Panda 4', 94, 0);

INSERT INTO rooms (room_name, max_seats, room_status) 
VALUES
('Phòng 1 - Standard', 120, 'active'),
('Phòng 2 - IMAX', 150, 'active'),
('Phòng 3 - 3D', 80, 'maintenance');

INSERT INTO showtimes (movie_id, room_id, show_time, ticket_price)
VALUES
(1, 1, '2026-05-01 18:00:00', 80000.00), 
(2, 2, '2026-05-01 19:30:00', 120000.00), 
(3, 1, '2026-05-01 20:30:00', 90000.00), 
(4, 2, '2026-05-02 09:00:00', 70000.00), 
(1, 1, '2026-05-02 14:00:00', 80000.00);

INSERT INTO bookings (showtime_id, customer_name, phone) VALUES
(1, 'Nguyễn Văn An', '0901234567'),
(1, 'Trần Thị Bình', '0912345678'),
(2, 'Lê Hoàng Cường', '0923456789'),
(2, 'Phạm Thị Dung', '0934567890'),
(2, 'Hoàng Văn Em', '0945678901'),
(3, 'Vũ Thị Phương', '0956789012'),
(4, 'Ngô Văn Giang', '0967890123'),
(4, 'Đỗ Thị Hạnh', '0978901234'),
(5, 'Bùi Văn Kính', '0989012345'),
(5, 'Lý Thị Lan', '0990123456');

UPDATE rooms
SET room_status = 'maintenance'
WHERE room_id = 1;

UPDATE showtimes
SET room_id = 2
WHERE room_id = 1;

DELETE FROM bookings
WHERE phone = '0987654321';

DELETE FROM bookings
WHERE showtime_id = 3;

DELETE FROM showtimes
WHERE movie_id = 3;

DELETE FROM movies
WHERE movie_id = 3;

SELECT * 
FROM movies 
WHERE duration_minutes BETWEEN 90 AND 120;

SELECT * 
FROM bookings 
WHERE showtime_id = 2 
ORDER BY booking_date DESC;

SELECT * 
FROM movies 
WHERE age_restriction = 18 OR duration_minutes > 150;

SELECT * 
FROM showtimes 
WHERE ticket_price > 100000 
AND show_time >= '2026-05-01' 
AND show_time <= '2026-05-31 23:59:59';
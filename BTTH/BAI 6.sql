CREATE DATABASE SESSION06;

USE SESSION06;


CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    user_name VARCHAR(50)
);

-- Bảng khách sạn
CREATE TABLE Hotels (
    hotel_id INT PRIMARY KEY,
    hotel_star INT
);

-- Bảng đơn đặt phòng
CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    user_id INT,
    hotel_id INT,
    total_price DECIMAL(15, 2),
    status VARCHAR(20),
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (hotel_id) REFERENCES Hotels(hotel_id)
);

-- Dữ liệu Users
INSERT INTO Users VALUES (1, 'Anh Lộc'), (2, 'Chị Hoa'), (3, 'Anh Tuấn');

-- Dữ liệu Hotels
INSERT INTO Hotels VALUES (101, 5), (102, 4), (103, 3);

-- Dữ liệu Bookings
INSERT INTO Bookings VALUES 
-- Anh Lộc: 2 đơn 5 sao (Tổng 60M) -> Thỏa mãn
(1, 1, 101, 30000000, 'COMPLETED'),
(2, 1, 101, 30000000, 'COMPLETED'),

-- Chị Hoa: 1 đơn 5 sao 40M, 1 đơn 5 sao 20M nhưng bị CANCELLED -> Tổng chỉ còn 40M (Bị loại)
(3, 2, 101, 40000000, 'COMPLETED'),
(4, 2, 101, 20000000, 'COMPLETED'),

-- Anh Tuấn: 1 đơn 4 sao 55M -> Thỏa mãn
(5, 3, 102, 55000000, 'COMPLETED'),

-- Đơn hàng âm (bẫy hoàn tiền) để bạn test WHERE total_price > 0
(6, 1, 101, -2000000, 'COMPLETED');


SELECT
u.user_id, 
u.user_name,
h.hotel_star,
SUM(total_price) AS total_spent
FROM Users AS u
INNER JOIN Bookings AS b ON u.user_id = b.user_id
INNER JOIN Hotels AS h ON  b.hotel_id = h.hotel_id
WHERE b.status = 'COMPLETED'
AND b.total_price > 0
GROUP BY u.user_id, u.user_name, h.hotel_star
HAVING SUM(total_price) > 50000000
ORDER BY hotel_star DESC, total_spent DESC;
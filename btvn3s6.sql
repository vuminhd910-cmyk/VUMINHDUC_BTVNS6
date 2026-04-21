create database hotel ; 
use hotel; 
CREATE TABLE Bookings (
    bookingId INT PRIMARY KEY,
    userId INT,
    hotelId INT,
    status VARCHAR(20) 
);

INSERT INTO Bookings (bookingId, userId, hotelId, status) VALUES
(1, 1, 101, 'COMPLETED'), (2, 1, 102, 'CANCELLED'), (3, 1, 101, 'COMPLETED'),
(4, 2, 101, 'COMPLETED'), (5, 2, 101, 'COMPLETED'), (6, 2, 101, 'COMPLETED'),
(7, 2, 101, 'COMPLETED'), (8, 2, 101, 'COMPLETED'), (9, 2, 101, 'COMPLETED'),
(10, 2, 101, 'COMPLETED'), (11, 2, 101, 'COMPLETED'), (12, 2, 101, 'COMPLETED'),
(13, 2, 101, 'CANCELLED'), (14, 2, 101, 'CANCELLED'),
(15, 3, 105, 'CANCELLED'), (16, 3, 105, 'CANCELLED'), (17, 3, 105, 'CANCELLED'),
(18, 3, 105, 'CANCELLED'), (19, 3, 105, 'CANCELLED'), (20, 3, 105, 'CANCELLED'),
(21, 3, 105, 'CANCELLED'), (22, 3, 105, 'COMPLETED'), (23, 3, 105, 'COMPLETED'),
(24, 3, 105, 'COMPLETED'), (25, 3, 105, 'COMPLETED'), (26, 3, 105, 'COMPLETED'); 

select userId,COUNT(*) AS total_bookings,SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) AS cancelled_bookings
FROM Bookings
GROUP BY userId
HAVING 
    total_bookings >= 10 
    AND cancelled_bookings > 5; 
    -- sử dụng hàm count để đếm số lượng những phòng bị hủy sử dụng case when vào hàm sum 
    -- khi trạng thái là hủy thì sẽ để là 1 còn lại là không , từ đó cộng dồn theo từng lần thì sẽ bt đc có bao nhiêu phòng bị hủy 
    
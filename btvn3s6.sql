create database hotel ; 
use hotel; 
CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    user_id INT,
    hotel_id INT,
    status VARCHAR(20) 
);

INSERT INTO Bookings (booking_id, user_id, hotel_id, status) VALUES
(1, 1, 101, 'COMPLETED'), (2, 1, 102, 'CANCELLED'), (3, 1, 101, 'COMPLETED'),
(4, 2, 101, 'COMPLETED'), (5, 2, 101, 'COMPLETED'), (6, 2, 101, 'COMPLETED'),
(7, 2, 101, 'COMPLETED'), (8, 2, 101, 'COMPLETED'), (9, 2, 101, 'COMPLETED'),
(10, 2, 101, 'COMPLETED'), (11, 2, 101, 'COMPLETED'), (12, 2, 101, 'COMPLETED'),
(13, 2, 101, 'CANCELLED'), (14, 2, 101, 'CANCELLED'),
(15, 3, 105, 'CANCELLED'), (16, 3, 105, 'CANCELLED'), (17, 3, 105, 'CANCELLED'),
(18, 3, 105, 'CANCELLED'), (19, 3, 105, 'CANCELLED'), (20, 3, 105, 'CANCELLED'),
(21, 3, 105, 'CANCELLED'), (22, 3, 105, 'COMPLETED'), (23, 3, 105, 'COMPLETED'),
(24, 3, 105, 'COMPLETED'), (25, 3, 105, 'COMPLETED'), (26, 3, 105, 'COMPLETED'); 

select user_id,COUNT(*) AS total_bookings,SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) AS cancelled_bookings
FROM Bookings
GROUP BY user_id
HAVING 
    total_bookings >= 10 
    AND cancelled_bookings > 5; 
create database booking ; 
use booking ;
CREATE TABLE Users (
    id INT PRIMARY KEY,
    full_name VARCHAR(100)
);

CREATE TABLE Hotels (
    id INT PRIMARY KEY,
    hotel_name VARCHAR(100),
    star_rating INT
);

CREATE TABLE Bookings (
    id INT PRIMARY KEY,
    user_id INT,
    hotel_id INT,
    total_price DECIMAL(15, 2),
    status VARCHAR(20)
);

INSERT INTO Users(id, full_name) 
 VALUES (1, 'Linh Chi'), (2, 'Anh Tuấn'), (3, 'Minh Khoa');
INSERT INTO Hotels(id, hotel_name, star_rating) 
 VALUES 
(101, 'Grand Plaza', 5), 
(102, 'Beach Resort', 4),
(103, 'City Hotel', 3);
INSERT INTO Bookings(id, user_id, hotel_id, total_price, status) 
 VALUES 
(1, 1, 101, 60000000, 'COMPLETED'), 
(2, 1, 102, 55000000, 'COMPLETED'), 
(3, 2, 101, 70000000, 'CANCELLED'), 
(4, 2, 101, -5000000, 'COMPLETED'),  
(5, 2, 101, 45000000, 'COMPLETED'), 
(6, 3, 101, 80000000, 'COMPLETED'); 

select 
user.full_name , 
hotel.star_rating , 
sum(booking.total_price) totalSpent 

from Users 
join booking on user.id = booking.user_id 
join hotel on booking.hotel_id = hotel.id 
where 
booking.status = 'COMPLETED' AND booking.total_price > 0 
group by 
Users.id , 
Users.full_name , 
Hotels.star_rating 
having 
sum(booking.total_price) > 50000000 
order by 
Hotels.star_rating desc , 
total_spent  desc ; 







create database hotel ; 
use hotel; 
create table rooms( 
roomId int primary key , 
hotelId int , 
roomName varchar(30), 
price_per_night decimal(18, 2)  
); 
INSERT INTO Rooms (roomId, hotelId, roomName, price_per_night) 
VALUES
(1, 101, 'Standard Room', 500000),
(2, 101, 'Deluxe Suite', 1200000),
(3, 101, 'Budget Single', 450000), 
(4, 102, 'Penthouse', 5000000),
(5, 102, 'Ocean View', 2500000);   

select hotelId, Min(price_per_night) minPrice 
from rooms 
group by hotelId 

-- khi loại bỏ room_name thì hệ thống sẽ ko còn bị loạn khi không bt chọn dữ liệu nào để gom nhóm 
-- vì khi dùng group by thì hệ thống sẽ hiểu phải nhóm theo hotelId và đưa ra mức giá bé nhất , nếu để room_name 
-- thì có quá nhiều tên và phòng khác nhau nên lm cho hệ thống ko bt chọn phòng nào  
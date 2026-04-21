create database hotel ; 
use hotel ; 
CREATE TABLE Orders (
    orderId INT PRIMARY KEY,
    hotelId INT,
    total_price DECIMAL(15, 2),
    status VARCHAR(20)
);
INSERT INTO Orders (orderId, hotelId, total_price, status)
 VALUES
(1, 101, 3500000, 'COMPLETED'),
(2, 101, 4500000, 'COMPLETED'),
(3, 101, 4000000, 'COMPLETED'),
(4, 102, 10000000, 'COMPLETED'),
(5, 103, 5000000, 'COMPLETED'),
(6, 103, 4000000, 'CANCELLED'),
(7, 103, 3000000, 'ERROR'),
(8, 104, 2000000, 'COMPLETED'),
(9, 104, 3000000, 'COMPLETED'); 

-- dữ liệu mẫu có sử dụng AI hỗ trợ để tạo 


select hotelId, count(orderId) totalSucces , avg(total_price) totalavg 
from orders 
where status = 'COMPLETED' 
group by hotelId 
having 
count(orderId) > 2  and avg(total_price) > 3000000; 

-- trong bài làm sử dụng cách thứ 2 là lọc sớm 
-- bảng so sánh giữa 2 phương pháp : (lọc sớm ) và (lọc muộn) 
-- mức độ nặng trong xử lý 
-- cách 1: rất nặng, phải giữ lại toàn bộ dữ liệu trong bộ nhớ để chờ gom nhóm , phải thực hiện tính toán cho nhiều dữ liệu không cần thiết 
-- cách 2: nhẹ hơn nhiều , vì đã lọc được nhiều dữ liệu rác trước khi gom nhóm ,chỉ phải tính toán trong tập dữ liệu đã thu nhỏ 




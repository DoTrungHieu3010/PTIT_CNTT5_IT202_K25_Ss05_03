/*
Nếu Admin nhập nhầm min_trust_score là số âm điều này dẫn đến hệ quả là tất cả tài xế trong bảng Drivers đều được coi là hợp lệ kể cả những người có điểm tín nhiệm thấp

Phân tích:
	Input: status, score, distance
    Output: driver_id, driver_name, status, score, distance
    
Where gom nhóm điều kiện để lọc dữ liệu
status = 'AVAILABLE' lấy tài xế đang hoạt động
trust_score >= min_trust_score lấy tài xế có điểm từ giá trị thấp nhất trở lên

ORDER BY
Ưu tiên sắp xếp theo distance ASC tài xế gần nhất lên đầu
Nếu có nhiều tài xế cùng khoảng cách thì dùng trust_score DESC thì tài xế có điểm  cao hơn sẽ đứng trước
*/

create database session05_03;
use session05_03;

create table drivers (
    driver_id int primary key auto_increment,
    driver_name varchar(50) not null,
    status varchar(20),
    score int,
    distance int
);

insert into drivers (driver_name, status, score, distance)
values
    ('nguyen van a', 'available', 85, 1.5),
    ('nguyen van b', 'available', 90, 2.0),
    ('nguyen van c', 'blocked', 60, 1.0);
    
set @min_trust_score = 80;

select driver_id, driver_name, status, score, distance
from drivers
where status = 'available'
  and score >= case when @min_trust_score < 0 then 0 
                        else @min_trust_score end
order by distance asc, score desc;

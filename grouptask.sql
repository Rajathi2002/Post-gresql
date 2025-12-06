create table order_details(id int primary key,order_num varchar(500) unique not null,
order_total int,order_date date,city varchar(200));

select * from order_details;

insert into order_details values
-- january month
(1,'flip001',3,'2025-01-01','chennai'),
(2,'flip002',2,'2025-01-07','chennai'),
(3,'flip003',1,'2025-01-10','chennai'),
(4,'flip004',1,'2025-01-11','chennai'),
(5,'flip005',4,'2025-01-15','chennai'),
(6,'flip006',7,'2025-01-20','madurai'),
(7,'flip007',4,'2025-01-04','madurai'),
(8,'flip008',2,'2025-01-05','madurai'),
(9,'flip009',5,'2025-01-01','thirchy'),
(10,'flip010',3,'2025-01-02','thirchy'),

-- feb month

(11,'flip011',8,'2025-02-28','salem'),
(12,'flip012',2,'2025-02-17','salem'),
(13,'flip013',3,'2025-02-10','salem'),
(14,'flip014',1,'2025-02-11','salem'),
(15,'flip015',6,'2025-02-17','salem'),
(16,'flip016',8,'2025-02-25','salem'),
(17,'flip017',4,'2025-02-04','salem'),
(18,'flip018',1,'2025-02-04','chennai'),
(19,'flip019',5,'2025-02-05','chennai'),
(20,'flip020',5,'2025-02-02','chennai'),

-- march month

(21,'flip021',1,'2025-03-02','coimbatore'),
(22,'flip022',2,'2025-03-07','coimbatore'),
(23,'flip023',5,'2025-03-16','coimbatore'),
(24,'flip024',1,'2025-03-19','coimbatore'),
(25,'flip025',4,'2025-03-15','coimbatore'),
(26,'flip026',9,'2025-03-30','coimbatore'),
(27,'flip027',4,'2025-03-24','coimbatore'),
(28,'flip028',1,'2025-03-15','coimbatore'),
(29,'flip029',5,'2025-03-01','thirchy'),
(30,'flip030',2,'2025-03-07','thirchy'),

-- april month

(31,'flip031',5,'2025-04-16','madurai'),
(32,'flip032',2,'2025-04-06','madurai'),
(33,'flip033',8,'2025-04-19','madurai'),
(34,'flip034',1,'2025-04-17','madurai'),
(35,'flip035',2,'2025-04-15','madurai'),
(36,'flip036',7,'2025-04-20','theni'),
(37,'flip037',9,'2025-04-24','theni'),
(38,'flip038',2,'2025-04-15','theni'),
(39,'flip039',3,'2025-04-01','theni'),
(40,'flip040',3,'2025-04-12','theni'),

-- may month

(41,'flip041',5,'2025-05-21','chennai'),
(42,'flip042',2,'2025-05-17','chennai'),
(43,'flip043',3,'2025-05-15','chennai'),
(44,'flip044',1,'2025-05-11','chennai'),
(45,'flip045',8,'2025-05-15','chennai'),
(46,'flip046',7,'2025-05-20','vilupuram'),
(47,'flip047',4,'2025-05-23','vilupuram'),
(48,'flip048',1,'2025-05-15','vilupuram'),
(49,'flip049',5,'2025-05-24','vilupuram'),
(50,'flip050',3,'2025-05-02','vilupuram');


-- total order 
select sum(order_total) from order_details;

-- city wise order total
select city as city_total_order,sum(order_total) as total 
from order_details group by city 

-- month wise
select order_date as order_date,sum(order_total) as total
from order_details group by order_date order by  order_date  asc
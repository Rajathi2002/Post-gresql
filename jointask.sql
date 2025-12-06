create table customer_details(id int primary key,customer_name varchar not null,
customer_mobile bigint not null, cutomer_address varchar(300) not null);
select * from customer_details;

insert into customer_details values
(1,'vinoth','9847829778','17,gh street,chennai'),
(2,'kumar','9943692278','16, nsc colony,coimbatore'),
(3,'aridose','9288450972','4,nh rode,chennai'),
(4,'hari','7894098994','28,tn road,salem'),
(5,'malini','9477834875','1194,iii road,erode'),
(6,'jeevan','8948894884','45,uuu street,chennai'),
(8,'jai','6778489848','78,ty colony,vilupuram'),
(9,'sai','9457884894','90,deevan colony,chennai'),
(10,'vishwa','8778353903','19,main road, thirchy');

create table product_details(id int primary key,
product_name varchar(100) not null,
product_price bigint not null);

select * from product_details;

insert into product_details values
(1,'mobile phone','20000'),
(2,'laptop','35000'),
(3,'earphone','12000'),
(4,'moniter','47000'),
(5,'shoes','3000'),
(6,'bluetooth','10000'),
(7,'mi tv','27000'),
(8,'air cooler','52000'),
(9,'microwave oven','60000'),
(10,'watch','18000')

create table order_details(id int primary key,
order_number varchar not null,
customer_id int,product_id int,product_qty int not null,total_price bigint ,
constraint fk_customerid foreign key (customer_id) references customer_details(id),
constraint fk_prodid foreign key (product_id) references product_details(id));

select * from order_details

insert into order_details values
(1,'flip001',2,3,2,24000),
(2,'flip002',6,7,1,27000),
(3,'flip003',5,1,3,60000),
(4,'flip004',1,9,2,120000),
(5,'flip005',4,4,2,94000),
(6,'flip006',5,5,1,3000),
(7,'flip007',3,10,1,18000),
(8,'flip008',1,6,1,10000),
(9,'flip009',4,3,1,12000),
(10,'flip0010',2,6,1,10000),
(11,'flip0011',2,1,1,20000),
(12,'flip0012',6,1,1,20000),
(13,'flip0013',5,3,2,36000),
(14,'flip0014',2,2,1,35000),
(15,'flip0015',6,5,1,20000),
(16,'flip0016',3,8,1,20000),
(17,'flip0017',1,5,1,20000),
(18,'flip0018',4,3,2,24000),
(19,'flip0019',4,9,1,60000),
(20,'flip0020',5,1,2,40000);

select c.id as user_id,
       c.customer_name as user_name,
	   o.order_number as order_number,
	   p.product_name as products_name,
	   p.product_price as products_price,
	   o.product_qty,
	   o.total_price,
	   c.cutomer_address as address
	   from order_details o
	   inner join customer_details c on o.customer_id=c.id
	    inner join product_details p on o.product_id=p.id;

select c.id as user_id,
       c.customer_name as user_name,
	   o.order_number as order_number,
	   p.product_name as products_name,
	   p.product_price as products_price,
	   o.product_qty,
	   o.total_price,
	   c.cutomer_address as address
	   from order_details o
	   left join customer_details c on o.customer_id=c.id
	    left join product_details p on o.product_id=p.id;		

alter table order_details add column order_date date;
update order_details set order_date=current_date ;
	
	   
	   
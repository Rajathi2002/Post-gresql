create table emp_details (id int primary key,name varchar(22),salary int,
role varchar(22))
insert into emp_details values
(1,'a',10000,'developer'),
(2,'b',7000,'developer'),
(3,'c',20000,'developer'),
(4,'d',10000,'developer'),
(5,'e',25000,'developer'),
(6,'f',40000,'developer'),
(7,'g',50000,'developer'),
(8,'h',20000,'developer');

select * from emp_details;
update emp_details set role='tester' where id=2
update emp_details set role='devops' where id=3
update emp_details set role='marketing' where id=4
update emp_details set role='marketing' where id=6
update emp_details set role='devops' where id=8
select * from emp_details order by id asc;

select sum(salary) from emp_details;

select role as role_name,sum(salary) as salary 
from emp_details group by role order by salary desc

select e.id,e.name,e.role,e.salary from emp_details e inner join
(select role as role_name,min(salary) as salary 
from emp_details group by role order by salary desc) as salary_details
on salary_details.role_name =e.role and salary_details.salary=e.salary


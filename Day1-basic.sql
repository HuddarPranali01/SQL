create database itp;
show databases;
use itp;
create table student1(rno int,name varchar(20),
mobile numeric, email varchar(50));
desc student1;
insert into student1 values(101, 'pranali', 9090909090,
'p@gmail.com');
insert into student1 values(102, 'vaishnavi', 8080808080,
'v@gmail.com');
insert into student1 values(103, 'mayuri', 989898989,
'm@gmail.com');
select * from student1;

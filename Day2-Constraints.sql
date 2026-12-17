#Constraints in SQL
#Rules that keep the data in your database accurate and reliable
#Types of constraints
#Primery key, Foreign key, unique, not null, check, Default
#Primery key:- Uniquely identifies evry row
create database itp21nov;
use itp21nov;
create table student(rno int,name varchar(20),
primary key(rno));
desc student;
insert into student values(101, 'nidhi');
insert into student values(102, 'shreya');
select * from student;

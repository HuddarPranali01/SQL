#Third Normal Form 3NF
#Be in 2NF and no no-key column may depend on another non-key column(no transitive dependency).
#Example of 3NF
create database db2;
use db2;
create table instructor(instructor varchar(20) primary key, office varchar(20));
create table enrollment(studentid int primary key, course varchar(20),
instructor varchar(20), foreign key(instructor) references instructor(instructor));
insert into instructor values('kishor','Nagpur');
insert into enrollment values(11,'Java','kishor');
  select * from instructor;




#Unique 
#no duplicate values
#Ensures all values in a column are different. Null is allowed.
use itpaugdb;
create table employee(empid int primary key,
name varchar(20), mobile numeric unique);
insert into employee values(1,'Pranav',123);
insert into employee values(2,'Pranav',124);
insert into employee(name,mobile) values('Raj',3233); #primary key does not allowed null value
insert into employee(empid,name) values(3,'Pranali'); #unique key allowed null value
select * from employee;
#diff between primary key n unique key
#what is one to one relationship
#types of relationship with query


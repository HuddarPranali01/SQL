#Not Null
#A value is mandatory
#forces a column to always contain a value; NULL is rejected.
use itpaugdb;
create table contact(id int primary key, name varchar(20) not null, email
varchar(20) unique);
#below line will give error
insert into contact(id,email) values(1,'abc@gmail.com');
insert into contact(id,name) values(1,'pranali');



#Check Constraint
#Value must satisfy a condition
#Rejects any value that fails the rule, MySQL enforces CHECK from version 8.0.16
create table patient (id int primary key auto_increment,name
 varchar(20),age int,check(age>=18));
insert into patient(name,age) values('Rohan',22);
select * from patient;
insert into patient(name,age) values('Rohan',2);

#Default Constraint
#Automatic value when none is given
#Sets a default value for a column if the INSERT does not provide one.
create table orders(id int primary key auto_increment,pname varchar(20),
status varchar(20) default 'pending');
insert into orders(id,pname) values(11,'mouse');
insert into orders(id,pname,status) values(12,'mouse','delivered');
select * from  orders;



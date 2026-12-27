#Data Design
#Database Normalization
#Organizing data to remove redundancy and keep it correct:1NF,2NF and 3NF explained
#with examples
#The process of organizing data to eliminate redundancy and ensure data integrity, by splitting a large table
#into smaller, related tables.
#Data redundancy means the same piece of data is stored in more than one place in database.
#Data integrity means the data stays accurate, consistent and reliable over time.
#First Normal form(1NF):
#Each column holds on eatomic value(no lists or repeating groups) and every row is unique.
#Second Normal form(2NF):
#Be in 1NF and every non-key column  must depend on the 
#Composite key:- ek zyada key ko primery key le rhe hai toh use composite key kehte hai.
#Example of 1NF
use itpaugdb;
#composite key
create table stud27(rno int, name varchar(20), 
course varchar(20),primary key(rno,course)); #Composite key
insert into stud27 values(1,'amar','java');
#insert into stud27 values(1,'amar','java');
insert into stud27 values(1,'amar','python');
select * from stud27;
#Example of 2NF
#Student name stored once 
use itpaugdb;
create table student30(studentid int primary key, studentname varchar(30));
create table enrollment(studentid int, course varchar(20), instructor varchar(20),
primary key(studentid, course), foreign key(studentid) references student30(studentid));
#insert data
insert into student30 values(1, 'Pranali'),(2,'Laranya');
insert into enrollment values(1,'Math','Prof.X'),(1,'Science','Prof.Y'),(2,'History','Prof.Z');
select * from student30;




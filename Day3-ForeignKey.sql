#Foreign key
#Links one table to another
#A column in a child table that refers to the PRIMARY KEY of a parent table. It guarantees referential 
#integrity.
#Referential integrity change krne nhi deta without primery key
use itpaugdb;
create table stud(rno int primary key, name varchar(20));
create table fees(rno int, amount int, dop date,
foreign key (rno) references stud(rno));
insert into stud values(1, 'laranya'),(2,'deveshi');
select * from stud;
insert into fees values(5,2000,'2026-12-20');
delete from stud where rno=1;







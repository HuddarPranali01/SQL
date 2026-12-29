#Cartesion join also known as cross join
#combine every row from first table to every row from second table
use db2;
create table size(id int primary key auto_increment, sizes varchar(10));
insert into size(sizes) values('small'), ('medium'),('large');
create table colors(id int primary key auto_increment,
color varchar(20));
insert into colors(color) values('orange'),('pink'),('red');
select * from size;
select * from colors;
select s.sizes, c.color from size s cross join colors c;

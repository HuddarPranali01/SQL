# MySQL JOINS :- There are 3 types of JOIN
#1.INNER JOINS - to find similar records
#2.LEFT OUTER JOIN
#3.RIGHT OUTER JOIN
#Example of inner join
use db3;
select * from instructor;
select * from enrollment;
insert into instructor values('Sarang','pune'),('Shreyas','nagpur');
insert into enrollment values(12,'Python','Sarang');
select i.instructor,i.office,e.studentid,e.course
from instructor i inner join enrollment e
on i.instructor = e.instructor;

#2. LEFT JOIN
#Example of Left joinuse db3;
#select * from enrollment;
#insert into instructor values('Sarang','pune'),('Shreyas','nagpur');
#insert into enrollment values(12,'Python','Sarang');
select i.instructor,i.office,e.studentid,e.course
from instructor i left join enrollment e
on i.instructor = e.instructor;


# Right Outer JOIN
#Example 
#use db3;
#select * from instructor;
#select * from enrollment;
#insert into instructor values('Sarang','pune'),('Shreyas','nagpur');
#insert into enrollment values(12,'Python','Sarang');
select i.instructor,i.office,e.studentid,e.course
from instructor i right join enrollment e
on i.instructor = e.instructor;

#Real time example- Joining three tables
create table customers2(id int primary key, name varchar(20));
create table orders2(orderid int primary key, order_date date,amount
int,customer_id int, foreign key(customer_id) references customers (id));
create table order_details2(order_id int, product_id int, price int, foreign key(order_id)
references orders(orderid));
insert into customers2 values(1,'Vinay Huddar'),(2,'Archana Huddar');
insert into orders2 values(101,'2026-12-1',400,2),(102,'2026-12-2',300,3);
insert into orders2 values(101,'2026-12-1',400,1),(102,'2026-12-2',300,2);
insert into order_details2 values(101,201,40),(101,202,50),(102,201,40);
select * from customers2;
select * from orders2;
select * from order_details2;
select c.id,c.name,o.orderid,o.order_date,o.amount,o.customer_id,
od.product_id,od.price from customers c inner join orders o on
c.id = o.orderid inner join order_details od on o.orderid=od.order_id;
select c.id,c.name,o.orderid,o.order_date,o.amount,o.customer_id,
od.product_id,od.price from customers c inner join orders o on
c.id = o.customer_id inner join order_details od on o.orderid=od.order_id;

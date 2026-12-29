# MySQL UPDATE Query
# MySQL UPDATE query is a DML(data manipulation language) statement used to modify the data of the MySQL table within the database. 
#The update statement is used to set and where clause
use db3;
show tables;
select * from customers;
update customers set name = 'Rupa' where id=2;
select * from customers;

#for multiple columns set me qama denge

#For DELETE
 delete from customers where id=2 or name='Pranav'
 
#like query;
select * from customers where name like 'Vin%';

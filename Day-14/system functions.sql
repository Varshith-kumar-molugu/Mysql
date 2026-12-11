-- system functions--
use flipkart;

select version();
SELECT DATABASE();
SELECT USER();
SELECT CONNECTION_ID();

create table customers(
 id int auto_increment primary key,
 name varchar(50),
 city varchar(50)
);

insert into customers(name,city)
values ('Rahul', 'Hyderabad');

select last_insert_id();

USE flipkart;

CREATE TABLE online_customers(
	id INT,
    name VARCHAR(50)
);

CREATE TABLE store_customers(
	id INT,
    name VARCHAR(50)
);

insert into online_customers values
(1, 'Rahul'),
(2, 'Priya'),
(3, 'Arjun'),
(4, 'Sneha'),
(5, 'Anil'),
(6, 'Abdul'),
(7, 'Amani');

insert into store_customers values 
(1, 'Rahul'),
(2, 'Arjun'),
(3, 'Kiran'),
(4, 'Anil'),
(5, 'Abdul'),
(6, 'Reena'),
(7, 'Divya'),
(8, 'Meena'),
(9, 'Rohit');

select name from online_customers
union
select name from store_customers;

select name from online_customers
union all
select name from store_customers;

select name from online_customers
where name in(select name from store_customers);

select name from online_customers
where name not in(select name from store_customers);




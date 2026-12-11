-- tranasaction--
create database if not exists bankDB;
use bankDB;
create table accounts(
   acc_no int primary key,
   name varchar(50),
   balance decimal(10,2)
);

insert into accounts values
(101, 'Arjun', 15000.00),
(102, 'priya',10000.00);

select * from accounts;

select @@autocommit;
set autocommit = 0;

-- start transaction--
update accounts
set balance = balance - 5000
where acc_no = 101;

UPDATE Accounts
SET Balance = Balance + 5000
WHERE Acc_no = 102;

SELECT * FROM Accounts;

COMMIT;

SELECT * FROM Accounts;

START TRANSACTION;

UPDATE Accounts
SET Balance = Balance - 2000
WHERE Acc_no = 101;

SELECT * FROM Accounts;

ROLLBACK;

SELECT * FROM Accounts;

-- start transaction --

update accounts
set balance = balance - 1000
where acc_no = 101;

select * from accounts;

savepoint after_deduction;

-- add 1000--
update accounts
set balance=balance+1000
where acc_no=100;

select * from accounts;

rollback to after_deduction;

commit;

select * from accounts;


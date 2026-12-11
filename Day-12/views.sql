-- 1. Create Database
CREATE DATABASE training_center;
USE training_center;

-- 2. Create Tables

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    age INT,
    city VARCHAR(50),
    course VARCHAR(50),
    fees INT
);

CREATE TABLE trainers (
    trainer_id INT PRIMARY KEY,
    trainer_name VARCHAR(50),
    experience INT,
    subject VARCHAR(50),
    salary INT
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50),
    duration_months INT,
    fees INT
);

-- 3. Insert Sample Data

INSERT INTO students VALUES
(1,'Rahul',21,'Hyderabad','Python',25000),
(2,'Sneha',22,'Chennai','Java',30000),
(3,'Arjun',20,'Bangalore','Python',25000),
(4,'Divya',23,'Delhi','MySQL',20000),
(5,'Kiran',21,'Mumbai','Java',30000),
(6,'Meena',22,'Hyderabad','Python',25000);

INSERT INTO trainers VALUES
(101,'Ramesh',5,'Python',50000),
(102,'Anita',7,'Java',60000),
(103,'Suresh',4,'MySQL',45000);

INSERT INTO courses VALUES
(201,'Python',6,25000),
(202,'Java',8,30000),
(203,'MySQL',4,20000);

select * from students;
select * from trainers;
select * from courses;

create view python_students as
select * from students where course = 'python';

select * from python_students;

-- ============================
-- VIEWS - Example 2
-- ============================

CREATE VIEW high_fees_students AS
SELECT * FROM students WHERE fees > 25000;

SELECT * FROM high_fees_students;

-- 3. views--
CREATE VIEW experienced_trainers AS
SELECT * FROM trainers WHERE experience > 5;

SELECT * FROM experienced_trainers;


-- ============================
-- VIEWS - Example 4
-- ============================

CREATE VIEW short_courses_view AS
SELECT * FROM courses WHERE duration_months <= 6;

SELECT * FROM short_courses_view;

-- 5. views example--
CREATE VIEW student_fees_summary AS
SELECT 
SUM(fees) AS total_fee,
AVG(fees) AS avg_fee,
COUNT(*) AS total_students
FROM students;

SELECT * FROM student_fees_summary;

SHOW FULL TABLES WHERE TABLE_TYPE = 'VIEW';

drop view student_fees_summary;
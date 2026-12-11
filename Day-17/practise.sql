create database st;
use st; 
-- practise -- 

CREATE TABLE employees (
    emp_id INT,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    city VARCHAR(50),
    age INT
);


INSERT INTO employees VALUES
(1, 'Ravi', 'IT', 55000, 'Hyderabad', 25),
(2, 'Priya', 'HR', 45000, 'Chennai', 28),
(3, 'Arjun', 'IT', 70000, 'Bangalore', 30),
(4, 'Sneha', 'Finance', 60000, 'Hyderabad', 27),
(5, 'Kiran', 'IT', 50000, 'Chennai', 24),
(6, 'Anjali', 'HR', 65000, 'Bangalore', 29),
(7, 'Rahul', 'Finance', 75000, 'Hyderabad', 32),
(8, 'Divya', 'IT', 80000, 'Pune', 31),
(9, 'Vikram', 'Finance', 55000, 'Chennai', 26),
(10, 'Neha', 'HR', 50000, 'Hyderabad', 25);

select * from employees;
-- 
-- 1. Display employees whose salary is greater than 60000.;
select * 
from employees
where salary  > 60000;

-- 2. Display employees who belong to the IT department.
select *
from employees 
where  department = 'IT';


-- 3. Display employees who live in Hyderabad.
select * 
from employees
where city = 'HYDERABAD';


--  4. Display employees whose age is less than 28.
select * 
from employees
where age < 28;


-- 5. Display employees whose salary is equal to 50000.
select * 
from employees
where salary = 50000;


-- 6. Display employees who are not from the HR department.
select * 
from employees
where department != 'hr';


-- 7. Display employees whose salary is between 50000 and 70000.
select * 
from employees
where salary = 50000 and 7000;


-- 8. Display employees from IT who have a salary greater than 55000.
select * 
from employees
where salary > 55000 and department = 'it';



-- 9. Display employees who live in Hyderabad and have a salary greater than 55000.
select * 
from employees
where salary > 55000 and city = 'Hyderabad';



-- 10. Display employees who belong to either IT or Finance.
select *
from employees 
where department = 'IT' or department = 'Finance';

-- Display all employees ordered by salary from low to high.
select *  
from employees 
order by salary asc ;  
-- Display all employees ordered by salary from high to low.
select * 
from employees 
order by salary desc;
-- Display employees ordered by age from youngest to oldest.
select * 
from employees
order by age desc;
-- Display employees ordered by age from oldest to youngest.
select *
from employees
order by age desc;
-- Display employees ordered alphabetically by employee name.
select *
from employees
order by emp_name desc;
-- Display employees ordered by salary descending.
select * 
from employees 
order by salary desc;
-- Display only IT employees, ordered by salary from highest to lowest.
select * 
from employees
where department = 'IT'  order by salary desc;
-- Display Hyderabad employees ordered by salary from lowest to highest.
select *
from employees 
where city = 'hyderabad' order by salary asc;
-- Display employees ordered by department alphabetically.
select * 
from employees 
order by department;


-- Display employees ordered by salary descending and age ascending.
select * 
from employees
order by salary desc, age asc;


-- Display the first 5 employees.
select *
from employees 
limit 5;
-- Display the top 3 highest-paid employees.
select * 
from employees 
order by salary desc limit 3;

-- Display the lowest-paid employee.
select * 
from employees
order by  salary asc limit 1;

-- Display the highest-paid employee.
select * 
from employees
order by salary desc limit 1;

-- Display the top 2 employees from the IT department based on salary.
select * 
from employees 
where department = 'IT' order by salary desc limit 2;
-- Display the first 3 employees from Hyderabad.
select * 
from employees 
where city = 'Hyderabad' limit 3;
-- Display the 3 youngest employees.
select * 
from employees
order by age asc limit 3;
-- Display the 2 oldest employees.
select * 
from employees
order by age desc limit 2;
-- Display the second-highest-paid employee.
select emp_id, emp_name, salary 
from employees
order by salary desc limit 2,1;


-- Display the top 3 highest-paid employees from Finance.
select emp_id, emp_name, salary 
from employees
order by salary asc limit 2,1;




-- 31. Find the employee with the highest salary.
select *  
from employees 
order by salary desc limit 1; 


-- 32. Find the employee with the second-highest salary.
select * 
from employees 
order by salary desc limit 1,1;


-- 33. Display the top 3 highest salaries.
select * from employees order by salary desc limit 3;


-- 34. Display the employees whose salary is greater than 55000, ordered by salary descending
select * from employees where salary > 55000 order by  salary desc;



-- 35. Display the top 2 highest-paid IT employees.
select * from employees where department = 'IT' order by salary desc limit 2;


-- 36. Display the 3 youngest employees from Hyderabad.
select * from employees where city = 'Hyderabad' order by age asc limit 3;


-- 37. Display the employee with the lowest salary.
select * from employees order by salary asc limit 1;


-- 38. Display the top 3 employees whose age is greater than 25, ordered by salary descending.
select * from employees where age >25 order by salary desc limit 3;


-- 39. Display employees from IT or HR, ordered by salary descending.
select * from employees where department = 'IT' or department= 'HR'  order by salary desc;



-- 40. Display the second and third highest-paid employees.
select *  
from employees 
order by salary  desc limit 3 offset 1; 


CREATE TABLE emp (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    city VARCHAR(50)
);


INSERT INTO empl
(emp_id, emp_name, department, salary, city)
VALUES
(1, 'Ravi', 'IT', 55000, 'Hyderabad'),
(2, 'Priya', 'HR', 45000, 'Chennai'),
(3, 'Arjun', 'IT', 70000, 'Bangalore'),
(4, 'Sneha', 'Finance', 60000, 'Hyderabad'),
(5, 'Kiran', 'IT', 50000, 'Chennai'),
(6, 'Anjali', 'HR', 65000, 'Bangalore'),
(7, 'Rahul', 'Finance', 75000, 'Hyderabad'),
(8, 'Divya', 'IT', 80000, 'Pune'),
(9, 'Vikram', 'Finance', 55000, 'Chennai'),
(10, 'Neha', 'HR', 50000, 'Hyderabad');


-- 1. Display the total number of employees in each department.
select department, count(emp_id) as no_emp from empl 
group by department;


-- [ ] 2. Display the average salary of each department.
select department, avg(salary) as avg_salary from empl
group by department; 

-- [ ] 3. Display the maximum salary in each department.
select department, max(salary) as maximum_salary from empl
group by  department;



-- [ ] 4. Display the minimum salary in each city.
select department, min(salary) as minimum_salary from empl
group by city;



-- [ ] 5. Display the total salary paid by each department.
select department, count(salary) as total_salary from empl
group by department;


-- [ ] 6. Count the employees in each city.
select department, count(salary) as city from empl
group by department;



-- 1. Display departments having more than 2 employees, ordered by employee count in descending order.
select department,count(emp_id) as cnt from empl group by department order by cnt desc;

-- 2. Display departments whose average salary is greater than 55000, ordered by average salary from highest to lowest.
SELECT department, AVG(salary) AS avg_salary FROM empl GROUP BY department HAVING AVG(salary) > 55000 ORDER BY avg_salary DESC;
  
-- 3. Display cities having more than 2 employees, ordered alphabetically.
SELECT city, COUNT(*) AS total_employees FROM empl GROUP BY city HAVING total_employees > 2 ORDER BY city ASC;

-- 4. Display departments whose total salary is greater than 150000, ordered by total salary descending.
select department, sum(salary) as total_salary from empl group by department having total_salary > 150000 order by total_salary desc;

-- 5. Display departments whose maximum salary is greater than 65000, ordered by maximum salary descending.
select department, max(salary) from empl group by department having max(salary)>65000 order by max(salary) desc;  

-- 6.Display departments having at least 3 employees, ordered by department name alphabetically.
SELECT department, COUNT(*) AS total_employees
FROM employees
GROUP BY department
HAVING COUNT(*) >= 3
ORDER BY department ASC;


-- 7.Display departments whose minimum salary is greater than 45000, ordered by minimum salary ascending.
select department, min(salary) as min_salary from empl group by department having min(salary) > 45000 order by min_salary asc;


-- 8.Display cities whose average salary is greater than 55000, ordered by average salary descending.
SELECT city, AVG(salary) AS avg_salary FROM employees GROUP BY city HAVING AVG(salary) > 55000 ORDER BY avg_salary DESC;


-- 9.Display departments whose average salary is less than 65000, ordered by average salary ascending.
select department, AVG(salary) AS avg_salary from employees  GROUP BY department HAVING AVG(salary) < 65000 order BY avg_salary asc;


-- 10. Display cities where the total salary is greater than 150000, ordered by total salary descending.
select city ,SUM(salary) as total_salary from employees GROUP by city Having SUM(salary) > 150000  order by total_salary desc;

-- 11. Display departments having more than 2 employees and an average salary greater than 55000, ordered by average salary descending.
SELECT department, COUNT(*) AS total_employees,
AVG(salary) AS avg_salary
FROM employees
GROUP BY department
HAVING COUNT(*) > 2 AND AVG(salary) > 55000
ORDER BY avg_salary DESC;
-- 12. Display departments whose total salary is between 150000 and 250000, ordered by total salary descending.
SELECT department, SUM(salary) AS total_salary
FROM employees
GROUP BY department
HAVING SUM(salary) BETWEEN 150000 AND 250000
ORDER BY total_salary DESC;

-- 13. Display cities having at least 2 employees, ordered by employee count descending and city name ascending.
SELECT city, COUNT(*) AS total_employees
FROM employees
GROUP BY city
HAVING COUNT(*) >= 2
ORDER BY total_employees DESC, city ASC;

-- 14. Display departments where the maximum salary is at least 70000, ordered by department name ascending.
SELECT department, MAX(salary) AS max_salary
FROM employees
GROUP BY department
HAVING MAX(salary) >= 70000
ORDER BY department ASC;

-- 15. Display departments whose average salary is greater than 60000, ordered by employee count descending.
SELECT department, AVG(salary) AS avg_salary,
COUNT(*) AS total_employees
FROM employees
GROUP BY department
HAVING AVG(salary) > 60000
ORDER BY total_employees DESC;


-- 16. Display cities whose minimum salary is at least 50000, ordered by minimum salary descending.
SELECT city, MIN(salary) AS min_salary
FROM employees
GROUP BY city
HAVING MIN(salary) >= 50000
ORDER BY min_salary DESC;


-- 17. Display departments with more than 2 employees, ordered by total salary ascending.
SELECT department, COUNT(*) AS total_employees,
SUM(salary) AS total_salary
FROM employees
GROUP BY department
HAVING COUNT(*) > 2
ORDER BY total_salary ASC;

-- 18. Display departments whose average salary is greater than 50000 and total salary is greater than 170000, ordered by average salary descending.
SELECT department, AVG(salary) AS avg_salary,
SUM(salary) AS total_salary
FROM employees
GROUP BY department
HAVING AVG(salary) > 50000
AND SUM(salary) > 170000
ORDER BY avg_salary DESC;

-- 19. Display cities having more than 1 employee and total salary above 100000, ordered by total salary descending.
SELECT city, COUNT(*) AS total_employees,
SUM(salary) AS total_salary
FROM employees
GROUP BY city
HAVING COUNT(*) > 1 AND SUM(salary) > 100000
ORDER BY total_salary DESC;

-- 20. Display departments whose employee count is at least 3, ordered by average salary descending and department name ascending.
SELECT department, COUNT(*) AS total_employees,
AVG(salary) AS avg_salary
FROM employees
GROUP BY department
HAVING COUNT(*) >= 3
ORDER BY avg_salary DESC, department ASC;

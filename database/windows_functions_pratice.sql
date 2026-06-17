CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT
);
INSERT INTO employees VALUES
(1, 'Naveen', 'IT', 50000),
(2, 'Vikram', 'IT', 60000),
(3, 'Arun', 'IT', 70000),
(4, 'Priya', 'HR', 40000),
(5, 'Divya', 'HR', 45000),
(6, 'Karthik', 'Sales', 55000),
(7, 'Meena', 'Sales', 65000),
(8, 'Ravi', 'Sales', 65000);

select*from employees;


SELECT emp_name,salary,ROW_NUMBER() OVER( PARTITION by department ORDER BY salary) as row_num from employees;

SELECT
    emp_name,
    salary,
    ROW_NUMBER() OVER(ORDER BY salary DESC) AS row_num
FROM employees;



SELECT
    emp_name,department,
    salary,
    rank() OVER(ORDER BY salary ) AS row_num
FROM employees;

SELECT
    emp_name,department,
    salary,
    rank() OVER( partition by department ORDER BY salary ) AS row_num
FROM employees;



SELECT
    emp_name,department,
    salary,
     dense_rank() OVER(ORDER BY salary ) AS row_num
FROM employees;


SELECT emp_name,
       salary,
       LAG(salary) OVER (ORDER BY salary) AS previous_salary
FROM employees;


SELECT emp_name,
       salary,
       LEAD(salary) OVER (ORDER BY salary) AS next_salary
FROM employees;

SELECT *,avg(salary) over(partition by department)as 'average salary'
from employees;



create table sec_table as (SELECT * ,ROW_NUMBER() over(partition by department order by salary desc ) as max_salary 
from employees);

SELECT * from sec_table where max_salary = 2;

with salary_rank as (select*,row_number() over(partition by department order by salary desc)as max_salary
from employees
) select * from salary_rank where max_salary= 2;











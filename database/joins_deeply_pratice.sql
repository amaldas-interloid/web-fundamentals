CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    manager_id INT
);
INSERT INTO employees VALUES
(1, 'John', NULL),
(2, 'Alice', 1),
(3, 'Bob', 1),
(4, 'Tom', 2),
(5, 'Emma', 2),
(6, 'David', 3),
(7, 'Sophia', 3),
(8, 'James', 4);

SELECT *from employees;


update employees 
set emp_name = case
	when emp_id = 1 then 'amaldas'
	when emp_id = 2 then 'vikram'
	when emp_id = 3 then 'naveen'
	when emp_id = 4 then 'vijay'
	when emp_id = 5 then 'akshay'
	else emp_name
end;

select m.emp_name as managers, count(e.emp_id) as employees_count
from employees e
join employees m
on  e.manager_id = m.emp_id
 group by m.emp_name;


select m.emp_name as manager,count(m.emp_id) as employees_count
from employees e
join employees m
on e.manager_id = m.emp_id
group by m.emp_name;





select *
from employees e
join employees m
on  e.manager_id = m.emp_id;
select *
from employees e
join employees m
on  e.emp_id = m.emp_id;

select  emp_name 
from employees 
where manager_id is  null;


select e.emp_name as employee,m.emp_name as manger
from employees e
join employees m
on e.manager_id= m.emp_id
where m.emp_name = 'naveen';

SELECT *from employees;

select e.emp_name as employee,m.emp_name as manger
from employees e
left join employees m
on e.manager_id= m.emp_id;

select e.emp_name as employee,m.emp_name as manger
from employees e
cross join employees m;


select e.emp_name as employees,m.emp_name as manager
from employees e
RIGHT  join employees m
on e.manager_id = m.emp_id;


SELECT m.emp_name,COUNT(e.emp_id)
FROM employees e
JOIN employees m
ON e.manager_id = m.emp_id
GROUP BY m.emp_name;


select e.emp_name as employee,m.emp_name as manager
from employees e
join employees m
on e.manager_id = m.emp_id
where e.emp_name in ('naveen','vikram');


select e.emp_name, m.emp_name from employees e join employees m
on e.manager_id = m.emp_id
where m.emp_name = 'amaldas';


select m.emp_name,count(e.emp_id) 
from employees e
join employees m
on e.manager_id = m.emp_id 
group by m.emp_id ;


select m.emp_name,count(e.emp_id) 
from employees e
join employees m
on e.manager_id = m.emp_id 
group by m.emp_id 
having count(*)>1;

















CREATE TABLE departments (
    id INT PRIMARY KEY,
    department_name VARCHAR(50)
);
INSERT INTO departments VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Finance'),
(4, 'Marketing');

SELECT * FROM departments;


CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    salary DECIMAL(10,2),
    department_id INT
);
INSERT INTO employees VALUES
(101, 'John', 40000, 1),
(102, 'Alice', 60000, 2),
(103, 'Bob', 50000, 2),
(104, 'David', 70000, 3),
(105, 'Emma', 45000, NULL);

SELECT *FROM employees;


UPDATE employees
SET name = 'amal'
WHERE id = 102;

UPDATE employees
SET name = 'akshay'
WHERE id = 103;

UPDATE employees
SET name = 'vijay'
WHERE id = 104;

SELECT * FROM employees e
inner join departments d
ON e.department_id = d.id;

SELECT * FROM employees e
LEFT  join departments d
ON e.department_id = d.id;


SELECT * FROM employees e
RIGHT   join departments d
ON e.department_id = d.id;

SELECT * FROM employees e
CROSS  JOIN  departments d;



SELECT
    e.name,
    d.department_name
FROM employees e
LEFT JOIN departments d
ON e.department_id = d.id

UNION

SELECT
    e.name,
    d.department_name
FROM employees e
RIGHT JOIN departments d
ON e.department_id = d.id;


SELECT * from employees
where salary < (select max(salary) from employees);

-- SELECT *from employees where salary <(select max(salary) from employees where salary>(select max(salary) from employees ));

SELECT * FROM employees 
WHERE salary=(select max(salary) from employees);

select* from employees where salary=(select MAX(salary) from employees where salary < (select max(salary) from employees) ) ;


SELECT DISTINCT salary
FROM employees
ORDER BY salary DESC
LIMIT 2,1;





	
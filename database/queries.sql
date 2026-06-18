-- DEPARTMENT TABLE

CREATE TABLE departments(
id INT PRIMARY KEY AUTO_INCREMENT,
department_name VARCHAR(50)NOT NULL
);

INSERT INTO departments(department_name)VALUES ('HR'),('IT'),('Marketing'),('Finance'),('Business');
-- QUERY

SELECT * FROM departments;

-- EMPLOYEES TABLE

CREATE TABLE employees(
id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(100)NOT NULL,
age INT,
salary DECIMAL(10,2),
department_id INT,
hire_date DATE,
FOREIGN KEY(department_id) REFERENCES departments(id)
);
INSERT INTO employees(name,age,salary,department_id,hire_date)VALUES ('Amaldas', 25, 40000, 2, '2022-01-15'),
('Akshay', 30, 60000, 1, '2021-03-10'),
('Vijay', 28, 50000, 2, '2020-06-20'),
('Mani', 35, 80000, 3, '2019-09-05'),
('Saro', 27, 45000, 4, '2023-02-11'),
('Jeffy', 32, 70000, 3, '2018-07-01');


-- QUERY

SELECT*FROM employees;

SELECT*FROM employees
where salary >50000;

SELECT *FROM employees
ORDER BY salary DESC;

SELECT*FROM employees 
LIMIT 3 OFFSET 2;

SELECT DISTINCT department_id FROM employees;

SELECT name,age FROM employees where name LIKE 'A%' AND salary>50000;

UPDATE employees 
SET name = 'Akash'
where id = 6;

SELECT AVG(salary) FROM employees;

SELECT MAX(salary) FROM employees where age>28;

SELECT MIN(salary) FROM employees;

SELECT SUM(salary) AS "sum of salary" FROM employees;

SELECT COUNT(*) AS count FROM employees where name LIKE '%i%';

SELECT department_id,AVG(salary)FROM employees
GROUP BY department_id;

SELECT name,age ,salary,COUNT(*) FROM employees GROUP BY name,age ,salary ;

SELECT name,salary FROM employees ORDER BY salary DESC ;

SELECT name,salary FROM employees GROUP BY name,salary HAVING COUNT(*)>1;




CREATE TABLE projects(
id INT PRIMARY KEY AUTO_INCREMENT,
project_name VARCHAR(50),
budget DECIMAL(12,2)
);
INSERT INTO projects(project_name, budget)VALUES
('Website Development', 500000),
('Mobile App', 300000),
('ERP System', 800000);


SELECT*FROM projects;




CREATE TABLE employee_projects (
    employee_id INT,
    project_id INT,
    PRIMARY KEY (employee_id, project_id),
    FOREIGN KEY (employee_id) REFERENCES employees(id),
    FOREIGN KEY (project_id) REFERENCES projects(id)
);
INSERT INTO employee_projects
(employee_id, project_id)
VALUES
(1,1),
(1,2),
(2,1),
(3,2),
(4,3),
(5,1),
(6,3);
SELECT*FROM employee_projects;


CREATE TABLE attendance (
    id INT PRIMARY KEY AUTO_INCREMENT,
    employee_id INT,
    attendance_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (employee_id) REFERENCES employees(id)
);
INSERT INTO attendance
(employee_id, attendance_date, status)
VALUES
(1,'2025-06-01','Present'),
(2,'2025-06-01','Present'),
(3,'2025-06-01','Absent'),
(4,'2025-06-01','Present'),
(5,'2025-06-01','Absent');


SELECT *FROM attendance;


CREATE TABLE employee (
    id INT,
    name VARCHAR(50)
);
INSERT INTO employee VALUES
(1, 'Amal'),
(2, 'John'),
(3, 'Sara');

SELECT * FROM employee;

CREATE TABLE contractors (
    id INT,
    name VARCHAR(50)
);
INSERT INTO contractors VALUES
(3, 'Sara'),
(4, 'David'),
(5, 'Priya');
SELECT * FROM contractors;

SELECT id,name
FROM employee 
UNION
SELECT id,name
FROM contractors

SELECT id,name
FROM employee 
UNION ALL 
SELECT id,name
FROM contractors;


SELECT * FROM  employees e1



ALTER TABLE employees  
ADD manager_id 	INT ;


CREATE DATABASE company_db;
use company_db;

CREATE TABLE employees(
id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(100) NOT NULL,
department VARCHAR(100),
salary DECIMAL(10,2),
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP()
);

INSERT INTO employees (name,department,salary) VALUES ('Amal','IT',20000),('naveen','IT',30000),
('vikram','CSE',50000),
('sathesh','CSE',22000),
('mani','ECE',40000),
('saro','EEE',25000),
('Manoj','MECH',45000),
('jeffy','CIVIL',15000);


USE company_db;
SELECT * FROM employees;
SELECT name FROM employees;
DELETE FROM employees
WHERE id = 1;
DELETE FROM employees
WHERE name = 'Amal';

SELECT * FROM employees;
WHERE department = 'CSE';
SELECT name FROM employees WHERE name = 'vikram';
UPDATE employees SET salary = 22000 WHERE id =1;

TRUNCATE TABLE employees;
SELECT * FROM employees WHERE salary>20000;

CREATE TABLE departments(
id INT PRIMARY KEY AUTO_INCREMENT,
department_name VARCHAR(100) NOT NULL,
location VARCHAR(100),
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP());


INSERT INTO departments (department_name,location) VALUES ('IT','Erode'),('CSE','Chennai'),('ECE','Coimbatore');
SELECT * FROM departments;

SELECT employees.name,departments.location
FROM employees
INNER JOIN departments
ON employees.id = departments.i



SELECT *
FROM INFORMATION_SCHEMA.columns
where TABLE_NAME = 'employees'



SHOW VARIABLES LIKE 'pid_file';

SHOW VARIABLES LIKE 'datadir';

SHOW VARIABLES LIKE 'log_bin';






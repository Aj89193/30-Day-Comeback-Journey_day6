create database company_db;
use company_db;


CREATE TABLE employees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50),
    salary INT
);

INSERT INTO employees (name, department, salary)
VALUES 
("John Doe", "HR", 35000),
("Aman Verma", "IT", 60000),
("Priya Sharma", "Finance", 50000);


CREATE TABLE departments (
  dept_id INT PRIMARY KEY,
  dept_name VARCHAR(50)
);

INSERT INTO departments VALUES
(1, 'IT'), (2, 'HR'), (3, 'Finance'), (4, 'Marketing');

ALTER TABLE employees ADD dept_id INT;

UPDATE employees SET dept_id = 1 WHERE department = "IT";
UPDATE employees SET dept_id = 2 WHERE department = "HR";
UPDATE employees SET dept_id = 3 WHERE department = "Finance";
UPDATE employees SET dept_id = 4 WHERE department = "Marketing";


SELECT employees.name, departments.dept_name
FROM employees
INNER JOIN departments
ON employees.dept_id = departments.dept_id;


SELECT employees.name, departments.dept_name
FROM employees
LEFT JOIN departments
ON employees.dept_id = departments.dept_id;


SELECT employees.name, departments.dept_name
FROM employees
RIGHT JOIN departments
ON employees.dept_id = departments.dept_id;

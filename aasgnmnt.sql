-- assignment 1

CREATE DATABASE employees;
USE employees;
CREATE TABLE departments(department_id int, department_name varchar(100));
CREATE TABLE location(location_id int,location varchar(30));
CREATE TABLE employees(employee_id int, employee_name varchar(50),
gender enum('M','F'), age int, hire_date date,  designation varchar(100),
department_id int, location_id int, salary decimal(10.2));
ALTER TABLE employees ADD COLUMN email varchar(50);
ALTER TABLE employees MODIFY COLUMN designation text;
ALTER TABLE employees DROP COLUMN age;
ALTER TABLE employees RENAME COLUMN hire_date to date_of_joining;
RENAME TABLE departments to departments_Info;
RENAME TABLE location to locations;
ALTER TABLE departments_Info ADD UNIQUE(department_id);
ALTER TABLE departments_Info MODIFY COLUMN department_name varchar(100) NOT NULL, ADD UNIQUE(department_name);
ALTER TABLE locations MODIFY location_id int PRIMARY KEY AUTO_INCREMENT;
ALTER TABLE locations MODIFY location varchar(30) NOT NULL UNIQUE KEY;
ALTER TABLE employees MODIFY employee_id int PRIMARY KEY;
ALTER TABLE employees MODIFY employee_name varchar(50) NOT NULL;
ALTER TABLE employees MODIFY gender enum('M','F') CHECK (gender IN ('M','F'));
ALTER TABLE employees ADD column age int CHECK (age>=18);
ALTER TABLE employees MODIFY date_of_joining date DEFAULT(CURRENT_DATE);
ALTER TABLE departments_Info MODIFY department_id int PRIMARY KEY;
ALTER TABLE employees ADD FOREIGN KEY(department_id) REFERENCES departments_Info(department_id);
ALTER TABLE employees ADD FOREIGN KEY(location_id) REFERENCES locations(location_id);
TRUNCATE TABLE employees;
DROP TABLE employees;
DROP DATABASE employees;

 
 -- assignment 2 
 
USE employees ;
SELECT * FROM employees;
SELECT * FROM departments_info;
SELECT * FROM locations;
SELECT DISTINCT salary FROM employees;
SELECT age AS Employee_Age,salary AS Employee_Salary FROM employees;
SELECT * FROM employees WHERE salary>50000 AND date_of_joining<2016-01-01;
UPDATE employees SET designation='Data_Scientist' WHERE designation IS NULL;
SELECT * FROM employees ORDER BY department_id ASC,salary DESC;
SELECT * FROM employees WHERE date_of_joining=2018 LIMIT 5;
SELECT SUM(salary) AS fin_salsum FROM employees WHERE department_id=(SELECT department_id FROM departments_info WHERE department_name='Finance');
SELECT MIN(age) AS min_age FROM employees;
SELECT MAX(salary) AS max_sal FROM employees GROUP BY location_id;
SELECT AVG(salary) AS avg_sal FROM employees GROUP BY designation WHERE designation LIKE '%Analyst%' GROUP BY designation;
SELECT department_id FROM employees GROUP BY department_id HAVING COUNT(employee_id)<3;
SELECT location_id FROM employees GROUP BY gender HAVING gender='F' AND AVG(age)<30;
SELECT employees.employee_name,employees.designation,departments_info.department_name
FROM employees INNER JOIN departments_info ON employees.department_id=departments_info.department_id;
SELECT departments_info.department_name,COUNT(employees.employee_id) AS total_no_of_employees
FROM employees LEFT JOIN departments_info ON employees.department_id=departments_info.department_id GROUP BY departments_info.department_name;
SELECT employees.employee_name,locations.location
FROM employees RIGHT JOIN locations ON locations.location_id=employees.location_id;

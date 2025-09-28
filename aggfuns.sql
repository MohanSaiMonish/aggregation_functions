CREATE DATABASE company;

USE company;

CREATE TABLE employees (
  id INTEGER PRIMARY KEY,
  name TEXT,
  department TEXT,
  salary REAL,
  age INTEGER,
  bonus REAL
);

INSERT INTO employees VALUES
(1,'Alice','Engineering',85000,29,5000),
(2,'Bob','Sales',55000,35,3000),
(3,'Charlie','Sales',50000,28,2000),
(4,'Diana','HR',60000,42,0),
(5,'Ethan','Engineering',95000,38,7000),
(6,'Fay','Marketing',NULL,26,1500),
(7,'Gina','Marketing',45000,31,0),
(8,'Hank','Engineering',72000,45,4000),
(9,'Ivy','Sales',62000,50,8000),
(10,'John','HR',65000,33,2500);

SELECT COUNT(*) AS total_employees FROM employees;

SELECT COUNT(salary) AS employees_with_salary FROM employees; 
 
SELECT COUNT(DISTINCT department) AS distinct_departments FROM employees;

SELECT SUM(salary) AS total_salary FROM employees;

SELECT ROUND(AVG(salary),2) AS avg_salary FROM employees;

SELECT department,
       COUNT(*) AS emp_count,
       ROUND(AVG(salary),2) AS avg_salary,
       SUM(salary) AS total_salary,
       MAX(salary) AS max_salary
FROM employees
GROUP BY department;

SELECT department, MAX(salary) AS highest_salary
FROM employees
GROUP BY department;

SELECT department, ROUND(AVG(salary),2) AS avg_salary
FROM employees
GROUP BY department
HAVING AVG(salary) > 60000;




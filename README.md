## Explanation of aggfuns.sql

The `aggfuns.sql` file demonstrates the use of SQL aggregate functions on an `employees` table in a sample `company` database. Here is a breakdown of what each section does:

1. **Database and Table Creation**
	- `CREATE DATABASE company;` creates a new database named `company`.
	- `USE company;` switches to the `company` database.
	- `CREATE TABLE employees (...)` defines an `employees` table with columns for id, name, department, salary, age, and bonus.

2. **Data Insertion**
	- `INSERT INTO employees VALUES ...` adds 10 sample employee records with various departments, salaries, ages, and bonuses. Some values (like salary for Fay) are set to `NULL` to demonstrate handling of missing data.

3. **Aggregate Function Queries**
	- `SELECT COUNT(*) AS total_employees FROM employees;` counts all rows in the table (total employees).
	- `SELECT COUNT(salary) AS employees_with_salary FROM employees;` counts only those employees who have a non-NULL salary.
	- `SELECT COUNT(DISTINCT department) AS distinct_departments FROM employees;` counts the number of unique departments.
	- `SELECT SUM(salary) AS total_salary FROM employees;` calculates the total sum of all salaries (ignoring NULLs).
	- `SELECT ROUND(AVG(salary),2) AS avg_salary FROM employees;` computes the average salary, rounded to two decimal places.

4. **Grouped Aggregates**
	- The query with `GROUP BY department` calculates, for each department:
	  - Number of employees (`COUNT(*)`)
	  - Average salary (`AVG(salary)`)
	  - Total salary (`SUM(salary)`)
	  - Maximum salary (`MAX(salary)`)
	- Another query finds the highest salary in each department.
	- The last grouped query lists departments with an average salary greater than 60,000 using the `HAVING` clause.

These queries illustrate how to use aggregate functions like `COUNT`, `SUM`, `AVG`, `MAX`, and `ROUND`, as well as how to group and filter results in SQL.

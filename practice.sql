-- SQL Database Course: practice.sql
-- Run in MySQL / PostgreSQL / SQLite (small syntax changes may apply)

CREATE TABLE departments (id INT PRIMARY KEY, name VARCHAR(100) NOT NULL UNIQUE);
CREATE TABLE employees (
  id INT PRIMARY KEY, name VARCHAR(100) NOT NULL, email VARCHAR(150) UNIQUE,
  salary DECIMAL(10,2) CHECK (salary>=0), hire_date DATE, dept_id INT, manager_id INT,
  FOREIGN KEY (dept_id) REFERENCES departments(id),
  FOREIGN KEY (manager_id) REFERENCES employees(id)
);
INSERT INTO departments VALUES (1,'Engineering'),(2,'Sales'),(3,'HR');
INSERT INTO employees VALUES
 (1,'Asha Sharma','asha@example.com',90000,'2022-01-10',1,NULL),
 (2,'Bikash Thapa','bikash@example.com',60000,'2023-03-15',1,1),
 (3,'Chitra Rai','chitra@example.com',55000,'2023-06-01',2,NULL),
 (4,'Deepak KC','deepak@example.com',75000,'2021-09-20',2,3);

-- Q1: salary > 60000, highest first
SELECT * FROM employees WHERE salary>60000 ORDER BY salary DESC;
-- Q2: employees with department
SELECT e.name,d.name AS department FROM employees e LEFT JOIN departments d ON e.dept_id=d.id;
-- Q3: headcount + avg salary per dept incl empty
SELECT d.name,COUNT(e.id) total,AVG(e.salary) avg_salary FROM departments d LEFT JOIN employees e ON e.dept_id=d.id GROUP BY d.name;
-- Q4: second-highest salary
SELECT MAX(salary) FROM employees WHERE salary<(SELECT MAX(salary) FROM employees);
-- Q5: above dept average (CTE)
WITH da AS (SELECT dept_id,AVG(salary) a FROM employees GROUP BY dept_id)
SELECT e.* FROM employees e JOIN da ON da.dept_id=e.dept_id WHERE e.salary>da.a;
-- Q6: top earner per dept (window)
WITH r AS (SELECT *,ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY salary DESC) rn FROM employees)
SELECT * FROM r WHERE rn=1;
-- Q7: manager pairs (self join)
SELECT e.name employee,m.name manager FROM employees e LEFT JOIN employees m ON e.manager_id=m.id;
-- Q8: duplicates
SELECT email,COUNT(*) c FROM employees GROUP BY email HAVING COUNT(*)>1;
-- Q9: hired in 2023 (sargable)
SELECT * FROM employees WHERE hire_date>='2023-01-01' AND hire_date<'2024-01-01';
-- Q10: index + explain
CREATE INDEX idx_emp_dept_salary ON employees(dept_id,salary DESC);
-- EXPLAIN SELECT * FROM employees WHERE dept_id=1;

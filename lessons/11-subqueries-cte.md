# 11 - Subqueries and CTEs

## Examples
```sql
SELECT * FROM employees WHERE salary>(SELECT AVG(salary) FROM employees);
SELECT * FROM employees WHERE dept_id IN (SELECT id FROM departments WHERE name='Engineering');
SELECT d.name FROM departments d WHERE EXISTS (SELECT 1 FROM employees e WHERE e.dept_id=d.id);
SELECT * FROM (SELECT dept_id,AVG(salary) a FROM employees GROUP BY dept_id) t WHERE a>60000;
WITH dept_avg AS (SELECT dept_id,AVG(salary) a FROM employees GROUP BY dept_id)
SELECT e.name,e.salary,da.a FROM employees e JOIN dept_avg da ON da.dept_id=e.dept_id;
WITH RECURSIVE nums(n) AS (SELECT 1 UNION ALL SELECT n+1 FROM nums WHERE n<10) SELECT * FROM nums;
```
CTEs improve readability, can chain multiple CTEs, recursive CTEs walk hierarchies. Beware NOT IN with NULLs: use NOT EXISTS.

## Exercises
1. Second-highest salary. 2. Above department average. 3. Departments with employees using EXISTS.

## Answers
```sql
SELECT MAX(salary) FROM employees WHERE salary<(SELECT MAX(salary) FROM employees);
WITH da AS (SELECT dept_id,AVG(salary) a FROM employees GROUP BY dept_id)
SELECT e.* FROM employees e JOIN da ON da.dept_id=e.dept_id WHERE e.salary>da.a;
```

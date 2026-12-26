# 05 - DQL: SELECT, WHERE, ORDER BY, LIMIT

## Examples
```sql
SELECT * FROM employees;
SELECT name, salary FROM employees;
SELECT name AS employee, salary*12 AS yearly FROM employees;
SELECT DISTINCT dept_id FROM employees;
SELECT * FROM employees WHERE salary>=60000 AND dept_id=1;
SELECT * FROM employees WHERE dept_id IN (1,2);
SELECT * FROM employees WHERE salary BETWEEN 50000 AND 80000;
SELECT * FROM employees WHERE name LIKE 'A%'; -- % any chars, _ one char
SELECT * FROM employees WHERE manager_id IS NULL; -- never = NULL
SELECT * FROM employees ORDER BY salary DESC, name ASC LIMIT 10 OFFSET 0;
```
Execution order: FROM, JOIN, WHERE, GROUP BY, HAVING, SELECT, DISTINCT, ORDER BY, LIMIT.

## Exercises
1. Top 3 highest-paid employees. 2. Names starting with B. 3. Employees in dept 1 or 2 earning > 55000.

## Answers
```sql
SELECT * FROM employees ORDER BY salary DESC LIMIT 3;
SELECT * FROM employees WHERE name LIKE 'B%';
SELECT * FROM employees WHERE dept_id IN (1,2) AND salary>55000;
```

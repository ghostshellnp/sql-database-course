# 09 - Joins (All Types)

```sql
-- INNER: only matches
SELECT e.name,d.name dept FROM employees e INNER JOIN departments d ON e.dept_id=d.id;
-- LEFT: all employees
SELECT e.name,d.name dept FROM employees e LEFT JOIN departments d ON e.dept_id=d.id;
-- RIGHT: all departments
SELECT e.name,d.name dept FROM employees e RIGHT JOIN departments d ON e.dept_id=d.id;
-- FULL OUTER: all both sides (emulate in MySQL with LEFT UNION RIGHT)
SELECT e.name,d.name FROM employees e FULL OUTER JOIN departments d ON e.dept_id=d.id;
-- CROSS: cartesian product
SELECT e.name,d.name FROM employees e CROSS JOIN departments d;
-- SELF: employee + manager
SELECT e.name employee,m.name manager FROM employees e LEFT JOIN employees m ON e.manager_id=m.id;
-- Anti-join: departments with no employees
SELECT d.* FROM departments d LEFT JOIN employees e ON e.dept_id=d.id WHERE e.id IS NULL;
-- Multi-table
SELECT e.name,d.name,o.amount FROM employees e JOIN departments d ON d.id=e.dept_id JOIN orders o ON o.customer_id=e.id;
```
Warning: joining one-to-many multiplies rows; aggregates then double-count. Pre-aggregate in subquery/CTE.

## Exercises
1. Employees with department names incl. unassigned. 2. Departments with no employees. 3. Employee-manager pairs.

## Answers
See LEFT JOIN, anti-join, and SELF JOIN examples above.

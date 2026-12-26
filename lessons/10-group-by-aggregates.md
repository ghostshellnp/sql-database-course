# 10 - GROUP BY, HAVING, Aggregates

Aggregates: COUNT SUM AVG MIN MAX. WHERE filters rows before grouping; HAVING filters groups.

## Examples
```sql
SELECT dept_id, COUNT(*) headcount, AVG(salary) avg_salary, SUM(salary) payroll, MIN(salary), MAX(salary)
FROM employees GROUP BY dept_id HAVING COUNT(*)>=2 ORDER BY avg_salary DESC;
SELECT COUNT(DISTINCT dept_id), COUNT(manager_id), COUNT(*) FROM employees; -- COUNT(col) ignores NULL
SELECT d.name, COUNT(e.id) total FROM departments d LEFT JOIN employees e ON e.dept_id=d.id GROUP BY d.name;
SELECT dept_id, SUM(CASE WHEN salary>=80000 THEN 1 ELSE 0 END) seniors FROM employees GROUP BY dept_id;
```

## Exercises
1. Average salary per dept. 2. Depts with avg > 70000. 3. Duplicate emails.

## Answers
```sql
SELECT dept_id, AVG(salary) FROM employees GROUP BY dept_id;
SELECT dept_id, AVG(salary) a FROM employees GROUP BY dept_id HAVING AVG(salary)>70000;
SELECT email, COUNT(*) c FROM employees GROUP BY email HAVING COUNT(*)>1;
```

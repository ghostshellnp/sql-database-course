# 12 - Window Functions

Window functions compute over a window without collapsing rows.
ROW_NUMBER (unique), RANK (gaps), DENSE_RANK (no gaps), LAG/LEAD, NTILE, FIRST_VALUE, running SUM.

## Examples
```sql
SELECT name,dept_id,salary,
 ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY salary DESC) rn,
 RANK() OVER (ORDER BY salary DESC) rnk,
 SUM(salary) OVER (PARTITION BY dept_id) dept_payroll,
 SUM(salary) OVER (ORDER BY hire_date ROWS UNBOUNDED PRECEDING) running_total,
 LAG(salary) OVER (ORDER BY hire_date) prev_salary,
 LEAD(salary) OVER (ORDER BY hire_date) next_salary
FROM employees;
WITH ranked AS (SELECT *,ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY salary DESC) rn FROM employees)
SELECT * FROM ranked WHERE rn=1; -- top earner per dept
```

## Exercises
1. Top 3 per department. 2. Salary difference from previous hire. 3. Rank with ties.

## Answers
Use ranked CTE with rn<=3; salary-LAG(salary) OVER (ORDER BY hire_date); DENSE_RANK() OVER (ORDER BY salary DESC).

# 06 - Operators and Functions

Operators: = <> != < > <= >=, AND OR NOT, IN, BETWEEN, LIKE, IS NULL, + - * / %.

## Examples
```sql
SELECT UPPER(name), LOWER(email), LENGTH(name) FROM employees;
SELECT CONCAT(name,' <',email,'>') FROM employees; -- PostgreSQL: name || email
SELECT ROUND(salary,-3), ABS(-5), COALESCE(manager_id,0), NULLIF(salary,0) FROM employees;
SELECT CURRENT_DATE, EXTRACT(YEAR FROM hire_date) FROM employees;
SELECT CASE WHEN salary>=80000 THEN 'Senior' WHEN salary>=60000 THEN 'Mid' ELSE 'Junior' END AS level FROM employees;
SELECT SUBSTRING(name,1,3), TRIM('  hi  '), REPLACE(email,'example','mail') FROM employees;
```

## Exercises
1. Show name in uppercase with salary level. 2. Replace NULL manager with 0. 3. Employees hired in 2023 using date range.

## Answers
```sql
SELECT UPPER(name), CASE WHEN salary>=80000 THEN 'Senior' ELSE 'Other' END FROM employees;
SELECT COALESCE(manager_id,0) FROM employees;
SELECT * FROM employees WHERE hire_date>='2023-01-01' AND hire_date<'2024-01-01';
```

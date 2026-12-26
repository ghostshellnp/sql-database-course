# 13 - Views and Indexes

Views = saved queries as virtual tables. Indexes = lookup structures speeding reads, slowing writes.

## Examples
```sql
CREATE VIEW employee_directory AS
SELECT e.id,e.name,e.email,d.name department FROM employees e LEFT JOIN departments d ON e.dept_id=d.id;
SELECT * FROM employee_directory;
DROP VIEW employee_directory;
-- Materialized view (PostgreSQL) stores results; REFRESH MATERIALIZED VIEW mv;
CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_emp_dept_salary ON employees(dept_id,salary DESC);
CREATE UNIQUE INDEX idx_emp_email ON employees(email);
DROP INDEX idx_emp_dept;
```
Index WHERE/JOIN/ORDER BY columns; composite order matters (leftmost prefix); avoid indexing tiny/low-cardinality tables blindly.

## Exercises
1. View of dept payroll. 2. Index for dept+hire_date queries. 3. View vs materialized view?

## Answers
```sql
CREATE VIEW dept_payroll AS SELECT dept_id,SUM(salary) payroll FROM employees GROUP BY dept_id;
CREATE INDEX idx_emp_dept_hire ON employees(dept_id,hire_date);
-- View runs query each time; materialized stores snapshot needing refresh.
```

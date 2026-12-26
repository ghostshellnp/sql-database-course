# 04 - DML: INSERT, UPDATE, DELETE

DML changes data. Always test UPDATE/DELETE with a SELECT using same WHERE first.

## Examples
```sql
INSERT INTO departments (id,name) VALUES (1,'Engineering'),(2,'Sales'),(3,'HR');
INSERT INTO employees (id,name,email,salary,dept_id) VALUES
 (1,'Asha Sharma','asha@example.com',90000,1),
 (2,'Bikash Thapa','bikash@example.com',60000,1),
 (3,'Chitra Rai','chitra@example.com',55000,2);
INSERT INTO employees (id,name,dept_id) SELECT id+100,name,dept_id FROM employees WHERE dept_id=2;
UPDATE employees SET salary=salary*1.10 WHERE dept_id=1;
UPDATE employees SET email='new@example.com' WHERE id=2;
DELETE FROM employees WHERE id=103;
-- Upsert (PostgreSQL): INSERT ... ON CONFLICT (id) DO UPDATE SET salary=EXCLUDED.salary;
-- MySQL: INSERT ... ON DUPLICATE KEY UPDATE salary=VALUES(salary);
```

## Exercises
1. Insert 2 departments and 4 employees.
2. Give Sales a 5% raise. 3. Delete employees with salary < 30000.

## Answers
```sql
UPDATE employees SET salary=salary*1.05 WHERE dept_id=2;
DELETE FROM employees WHERE salary < 30000;
```

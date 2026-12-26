# 03 - DDL: CREATE, ALTER, DROP, TRUNCATE

DDL (Data Definition Language) defines structure: CREATE, ALTER, DROP, TRUNCATE. Also DCL: GRANT/REVOKE, TCL: COMMIT/ROLLBACK.

## Examples
```sql
CREATE DATABASE school;
CREATE TABLE students (id INT PRIMARY KEY, name VARCHAR(100) NOT NULL, age INT);
ALTER TABLE students ADD COLUMN email VARCHAR(150);
ALTER TABLE students RENAME COLUMN age TO student_age; -- syntax varies
ALTER TABLE students DROP COLUMN student_age;
CREATE TABLE students_backup AS SELECT * FROM students;
TRUNCATE TABLE students_backup; -- all rows gone, table stays, fast
DROP TABLE IF EXISTS students_backup; -- table and data gone
```
DELETE vs TRUNCATE vs DROP: DELETE removes chosen rows (logged, WHERE allowed); TRUNCATE removes all rows fast; DROP removes the table.

## Exercises
1. Create `courses(id, title, credits)`, add `teacher` column.
2. Rename/drop a column. 3. Difference between TRUNCATE and DROP?

## Answers
```sql
CREATE TABLE courses (id INT PRIMARY KEY, title VARCHAR(100), credits INT);
ALTER TABLE courses ADD COLUMN teacher VARCHAR(100);
ALTER TABLE courses DROP COLUMN credits;
-- TRUNCATE empties a table; DROP deletes the table itself.
```

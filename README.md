# SQL Database Course — Beginner to Advanced

A complete, practical SQL course. Learn databases from zero to advanced: design, querying, joins, optimization, security, and real projects. Examples use standard SQL and work with small changes in MySQL, PostgreSQL, and SQLite.

## Table of Contents

1. Introduction to Databases and SQL
2. Data Types
3. SQL Categories: DDL, DML, DQL, DCL, TCL
4. CREATE, ALTER, DROP, TRUNCATE (DDL)
5. INSERT, UPDATE, DELETE (DML)
6. SELECT, WHERE, ORDER BY, LIMIT (DQL)
7. Operators and Functions
8. Constraints
9. Keys
10. Normalization: 1NF, 2NF, 3NF, BCNF
11. Joins: INNER, LEFT, RIGHT, FULL, CROSS, SELF
12. GROUP BY, HAVING, Aggregates
13. Subqueries
14. CTEs (WITH)
15. Window Functions
16. Views
17. Indexes
18. Transactions and ACID
19. Stored Procedures and Functions
20. Triggers
21. Performance Optimization
22. Security
23. Backup and Restore
24. Projects
25. Exercises with Answers
26. Interview Questions and Cheat Sheet

---

## 1. Introduction

A **database** is an organized collection of data. A **DBMS** (Database Management System) such as MySQL, PostgreSQL, SQLite, or SQL Server stores, protects, and queries that data. In a **relational database**, data lives in **tables** (rows = records, columns = fields/attributes), and tables relate through keys.

**SQL** (Structured Query Language) is the standard language to define, manipulate, and query relational data. SQL is declarative: you say *what* you want, not *how* to get it.

Key terms: schema (structure), row/tuple, column/attribute, NULL (missing/unknown value), query, primary key.

Setup: install MySQL/PostgreSQL or use SQLite. Create a practice database:

```sql
CREATE DATABASE school;
USE school; -- MySQL; in PostgreSQL connect to the database instead
```

Sample schema used throughout this course:

```sql
CREATE TABLE departments (
  id INT PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE employees (
  id INT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(150) UNIQUE,
  salary DECIMAL(10,2) CHECK (salary >= 0),
  hire_date DATE,
  dept_id INT,
  manager_id INT,
  FOREIGN KEY (dept_id) REFERENCES departments(id),
  FOREIGN KEY (manager_id) REFERENCES employees(id)
);
```

## 2. Data Types

| Category | Types | Use |
|---|---|---|
| Numeric | INT, BIGINT, SMALLINT, DECIMAL(10,2), FLOAT, DOUBLE | counts, money (use DECIMAL for money) |
| Text | CHAR(n), VARCHAR(n), TEXT | fixed / variable / long text |
| Date/Time | DATE, TIME, DATETIME, TIMESTAMP | dates and times |
| Boolean | BOOLEAN / TINYINT(1) | true/false |
| Other | BLOB, JSON, UUID, ENUM | binary, JSON documents, ids |

Choose the smallest type that fits, store money as DECIMAL, dates as DATE (never as text).

## 3. SQL Categories

- **DDL** Data Definition: CREATE, ALTER, DROP, TRUNCATE
- **DML** Data Manipulation: INSERT, UPDATE, DELETE
- **DQL** Data Query: SELECT
- **DCL** Data Control: GRANT, REVOKE
- **TCL** Transaction Control: COMMIT, ROLLBACK, SAVEPOINT

## 4. DDL: CREATE, ALTER, DROP, TRUNCATE

```sql
CREATE TABLE students (
  id INT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  age INT
);
ALTER TABLE students ADD COLUMN email VARCHAR(150);
ALTER TABLE students MODIFY COLUMN name VARCHAR(200); -- MySQL syntax varies
ALTER TABLE students DROP COLUMN age;
TRUNCATE TABLE students; -- delete all rows, keep table, fast
DROP TABLE students;     -- delete table and data
DROP TABLE IF EXISTS students;
```

## 5. DML: INSERT, UPDATE, DELETE

```sql
INSERT INTO departments (id, name) VALUES (1, 'Engineering'), (2, 'Sales'), (3, 'HR');
INSERT INTO employees (id, name, email, salary, hire_date, dept_id, manager_id) VALUES
  (1, 'Asha Sharma', 'asha@example.com', 90000, '2022-01-10', 1, NULL),
  (2, 'Bikash Thapa', 'bikash@example.com', 60000, '2023-03-15', 1, 1),
  (3, 'Chitra Rai', 'chitra@example.com', 55000, '2023-06-01', 2, NULL);
INSERT INTO employees (id, name) SELECT id + 100, name FROM employees WHERE dept_id = 2;
UPDATE employees SET salary = salary * 1.10 WHERE dept_id = 1;
DELETE FROM employees WHERE id = 103;
```

Always use WHERE with UPDATE/DELETE unless you truly mean every row. Test with SELECT first.

## 6. DQL: SELECT, WHERE, ORDER BY, LIMIT

```sql
SELECT * FROM employees;
SELECT name, salary FROM employees;
SELECT name AS employee_name, salary * 12 AS yearly_salary FROM employees;
SELECT DISTINCT dept_id FROM employees;
SELECT * FROM employees WHERE salary >= 60000 AND dept_id = 1;
SELECT * FROM employees WHERE dept_id IN (1, 2);
SELECT * FROM employees WHERE salary BETWEEN 50000 AND 80000;
SELECT * FROM employees WHERE name LIKE 'A%';      -- starts with A; _ = one char
SELECT * FROM employees WHERE manager_id IS NULL;  -- never use = NULL
SELECT * FROM employees ORDER BY salary DESC, name ASC LIMIT 10 OFFSET 0;
```

Order of execution: FROM → JOIN → WHERE → GROUP BY → HAVING → SELECT → DISTINCT → ORDER BY → LIMIT.

## 7. Operators and Functions

Operators: `= <> != < > <= >=`, AND, OR, NOT, IN, BETWEEN, LIKE, IS NULL, arithmetic `+ - * / %`.

```sql
SELECT UPPER(name), LOWER(email), LENGTH(name), CONCAT(name, ' <', email, '>') FROM employees;
SELECT ROUND(salary), ABS(-5), COALESCE(manager_id, 0) FROM employees;
SELECT CURRENT_DATE, YEAR(hire_date), MONTH(hire_date) FROM employees; -- date functions vary by DBMS
SELECT CASE WHEN salary >= 80000 THEN 'Senior' WHEN salary >= 60000 THEN 'Mid' ELSE 'Junior' END AS level FROM employees;
```

## 8. Constraints

Constraints enforce rules: **NOT NULL, UNIQUE, PRIMARY KEY, FOREIGN KEY, CHECK, DEFAULT**.

```sql
CREATE TABLE orders (
  id INT PRIMARY KEY,
  customer_id INT NOT NULL,
  amount DECIMAL(10,2) NOT NULL CHECK (amount > 0),
  status VARCHAR(20) DEFAULT 'pending',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (customer_id) REFERENCES employees(id) ON DELETE CASCADE ON UPDATE CASCADE
);
```

Referential actions: CASCADE, SET NULL, SET DEFAULT, RESTRICT / NO ACTION.

## 9. Keys

- **Super key**: any column set uniquely identifying a row.
- **Candidate key**: minimal super key.
- **Primary key**: chosen candidate key; unique + NOT NULL; one per table.
- **Alternate key**: candidate key not chosen.
- **Foreign key**: references a primary key in another (or same) table.
- **Composite key**: key made of multiple columns.
- **Surrogate key**: artificial id (auto-increment/UUID) vs **natural key** (email, ISBN).

```sql
CREATE TABLE enrollments (
  student_id INT, course_id INT, enrolled_on DATE,
  PRIMARY KEY (student_id, course_id)
);
```

## 10. Normalization (1NF–3NF, BCNF)

Normalization removes redundancy and update/insert/delete anomalies.

- **1NF**: atomic values, no repeating groups, each row unique. Bad: `phones = '981,982'`. Fix: separate phones table.
- **2NF**: 1NF + no partial dependency on part of a composite key. Move attributes depending on only part of the key to their own table.
- **3NF**: 2NF + no transitive dependency (non-key depends on another non-key). Bad: employee → dept_id → dept_name in employees. Fix: dept_name only in departments.
- **BCNF**: every determinant is a candidate key (stricter 3NF).

Example: unnormalized `order(id, customer_name, customer_city, product1, product2)` → `customers(id, name, city)`, `orders(id, customer_id)`, `order_items(order_id, product_id, qty)`, `products(id, name, price)`.

Denormalize deliberately (reporting tables) only for measured performance needs.

## 11. Joins (All Types)

```sql
-- INNER JOIN: only matches
SELECT e.name, d.name AS department FROM employees e
INNER JOIN departments d ON e.dept_id = d.id;
-- LEFT JOIN: all employees, NULL department if none
SELECT e.name, d.name AS department FROM employees e
LEFT JOIN departments d ON e.dept_id = d.id;
-- RIGHT JOIN: all departments
SELECT e.name, d.name AS department FROM employees e
RIGHT JOIN departments d ON e.dept_id = d.id;
-- FULL OUTER JOIN: all rows both sides (PostgreSQL/SQL Server; emulate in MySQL with UNION)
SELECT e.name, d.name FROM employees e FULL OUTER JOIN departments d ON e.dept_id = d.id;
-- CROSS JOIN: Cartesian product
SELECT e.name, d.name FROM employees e CROSS JOIN departments d;
-- SELF JOIN: employee and manager
SELECT e.name AS employee, m.name AS manager FROM employees e
LEFT JOIN employees m ON e.manager_id = m.id;
-- Anti-join: departments with no employees
SELECT d.* FROM departments d LEFT JOIN employees e ON e.dept_id = d.id WHERE e.id IS NULL;
```

## 12. GROUP BY, HAVING, Aggregates

Aggregates: COUNT, SUM, AVG, MIN, MAX. WHERE filters rows before grouping; HAVING filters groups.

```sql
SELECT dept_id, COUNT(*) AS headcount, AVG(salary) AS avg_salary, SUM(salary) AS payroll
FROM employees GROUP BY dept_id HAVING COUNT(*) >= 2 ORDER BY avg_salary DESC;
SELECT COUNT(DISTINCT dept_id) FROM employees;
```

## 13. Subqueries

```sql
-- Scalar subquery
SELECT * FROM employees WHERE salary > (SELECT AVG(salary) FROM employees);
-- IN subquery
SELECT * FROM employees WHERE dept_id IN (SELECT id FROM departments WHERE name = 'Engineering');
-- EXISTS (correlated)
SELECT d.name FROM departments d WHERE EXISTS (SELECT 1 FROM employees e WHERE e.dept_id = d.id);
-- Derived table in FROM
SELECT * FROM (SELECT dept_id, AVG(salary) AS a FROM employees GROUP BY dept_id) t WHERE t.a > 60000;
```

## 14. CTEs (Common Table Expressions)

```sql
WITH dept_avg AS (
  SELECT dept_id, AVG(salary) AS avg_salary FROM employees GROUP BY dept_id
)
SELECT e.name, e.salary, da.avg_salary FROM employees e JOIN dept_avg da ON da.dept_id = e.dept_id;
-- Recursive CTE: numbers 1..10 / org hierarchy
WITH RECURSIVE nums(n) AS (SELECT 1 UNION ALL SELECT n + 1 FROM nums WHERE n < 10)
SELECT * FROM nums;
```

CTEs improve readability and can be reused; recursive CTEs walk hierarchies (manager chains, categories).

## 15. Window Functions

Window functions compute over a window without collapsing rows: ROW_NUMBER, RANK, DENSE_RANK, LAG, LEAD, SUM() OVER, NTILE.

```sql
SELECT name, dept_id, salary,
  ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY salary DESC) AS rn,
  RANK() OVER (ORDER BY salary DESC) AS salary_rank,
  SUM(salary) OVER (PARTITION BY dept_id) AS dept_payroll,
  LAG(salary) OVER (ORDER BY hire_date) AS prev_salary
FROM employees;
-- Top earner per department
WITH ranked AS (SELECT *, ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY salary DESC) rn FROM employees)
SELECT * FROM ranked WHERE rn = 1;
```

## 16. Views

A view is a saved query presented as a virtual table: simplify queries, restrict columns for security.

```sql
CREATE VIEW employee_directory AS
SELECT e.id, e.name, e.email, d.name AS department FROM employees e LEFT JOIN departments d ON e.dept_id = d.id;
SELECT * FROM employee_directory;
DROP VIEW employee_directory;
```

Materialized views (PostgreSQL) store results physically and need refresh.

## 17. Indexes

Indexes speed reads (like a book index) but slow writes and use space. Index columns used in WHERE, JOIN, ORDER BY; composite index column order matters (leftmost prefix).

```sql
CREATE INDEX idx_employees_dept ON employees(dept_id);
CREATE INDEX idx_employees_dept_salary ON employees(dept_id, salary DESC);
CREATE UNIQUE INDEX idx_employees_email ON employees(email);
DROP INDEX idx_employees_dept;
```

Clustered vs non-clustered, B-tree (default), hash, full-text, partial indexes. Don't index tiny tables or low-cardinality columns blindly.

## 18. Transactions and ACID

A transaction is all-or-nothing work. **ACID**: Atomicity, Consistency, Isolation, Durability.

```sql
START TRANSACTION;
UPDATE accounts SET balance = balance - 100 WHERE id = 1;
UPDATE accounts SET balance = balance + 100 WHERE id = 2;
COMMIT;   -- or ROLLBACK; to undo
SAVEPOINT before_bonus; ROLLBACK TO before_bonus;
```

Isolation levels: READ UNCOMMITTED, READ COMMITTED, REPEATABLE READ, SERIALIZABLE. Problems they prevent: dirty reads, non-repeatable reads, phantom reads, deadlocks (keep transactions short, access rows in consistent order).

## 19. Stored Procedures and Functions

```sql
-- MySQL example
DELIMITER //
CREATE PROCEDURE give_raise(IN p_dept INT, IN p_pct DECIMAL(5,2))
BEGIN
  UPDATE employees SET salary = salary * (1 + p_pct/100) WHERE dept_id = p_dept;
END //
DELIMITER ;
CALL give_raise(1, 10);
CREATE FUNCTION yearly_salary(monthly DECIMAL(10,2)) RETURNS DECIMAL(12,2) DETERMINISTIC RETURN monthly * 12;
```

Procedures perform actions; functions return a value and can be used in SELECT. PostgreSQL uses PL/pgSQL with `CREATE FUNCTION ... LANGUAGE plpgsql`.

## 20. Triggers

Triggers run automatically on INSERT/UPDATE/DELETE (BEFORE/AFTER): auditing, validation, derived values.

```sql
CREATE TABLE salary_audit (id INT PRIMARY KEY, employee_id INT, old_salary DECIMAL(10,2), new_salary DECIMAL(10,2), changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
-- MySQL example
CREATE TRIGGER trg_salary_audit AFTER UPDATE ON employees FOR EACH ROW
INSERT INTO salary_audit (employee_id, old_salary, new_salary) VALUES (NEW.id, OLD.salary, NEW.salary);
```

Use sparingly: hidden logic is hard to debug. Prefer application logic or constraints when possible.

## 21. Performance Optimization

- Read the plan: `EXPLAIN SELECT ...;` / `EXPLAIN ANALYZE ...` (PostgreSQL). Look for full table scans, filesorts, huge row estimates.
- Select only needed columns; avoid `SELECT *` in production code.
- Add indexes for frequent filters/joins; keep statistics updated (ANALYZE).
- Avoid functions on indexed columns in WHERE (`WHERE YEAR(hire_date)=2023` → range on hire_date).
- Avoid N+1 queries; join or batch instead. Paginate with keyset pagination for large tables.
- Use EXISTS instead of COUNT for existence checks; cache hot read-only data.

```sql
EXPLAIN SELECT * FROM employees WHERE dept_id = 1 AND salary > 50000;
```

## 22. Security

- Least privilege: app users get only needed rights; never use root/admin in apps.
- Prevent SQL injection with parameterized queries / prepared statements — never concatenate user input into SQL.
- Hash passwords (bcrypt/argon2) in the app, never store plain text; encrypt sensitive data and connections (TLS).
- Audit access, rotate credentials, patch the DBMS.

```sql
CREATE USER 'app_user'@'localhost' IDENTIFIED BY 'strong-password';
GRANT SELECT, INSERT, UPDATE ON school.employees TO 'app_user'@'localhost';
REVOKE DELETE ON school.employees FROM 'app_user'@'localhost';
```

## 23. Backup and Restore

```bash
# MySQL
mysqldump -u root -p school > school_backup.sql
mysql -u root -p school < school_backup.sql
# PostgreSQL
pg_dump school > school_backup.sql
psql school < school_backup.sql
```

Follow 3-2-1: 3 copies, 2 media, 1 offsite. Test restores regularly; an untested backup is not a backup. Know RPO (data loss window) and RTO (restore time).

## 24. Projects

1. **Library Management**: books, authors, members, loans; overdue report with JOIN + WHERE.
2. **E-commerce**: customers, products, orders, order_items, payments; revenue by month (GROUP BY), top products (window functions).
3. **School/College**: students, courses, enrollments, grades; GPA per student, class rankings.
4. **Hospital**: patients, doctors, appointments, bills; doctor workload report.
5. **Banking**: accounts, transactions; transfer money inside a transaction, audit trigger.
6. **HR Analytics**: employees/departments from this course; salary bands, attrition, manager hierarchy (recursive CTE).

For each project: draw an ER diagram, normalize to 3NF, add constraints/indexes, seed data, write 10 reporting queries.

## 25. Exercises with Answers

**Q1.** List employees earning more than 60000, highest first.
```sql
SELECT * FROM employees WHERE salary > 60000 ORDER BY salary DESC;
```
**Q2.** Count employees per department, including empty departments.
```sql
SELECT d.name, COUNT(e.id) AS total FROM departments d LEFT JOIN employees e ON e.dept_id = d.id GROUP BY d.name;
```
**Q3.** Find the second-highest salary.
```sql
SELECT MAX(salary) FROM employees WHERE salary < (SELECT MAX(salary) FROM employees);
```
**Q4.** Employees earning above their department average.
```sql
WITH da AS (SELECT dept_id, AVG(salary) a FROM employees GROUP BY dept_id)
SELECT e.* FROM employees e JOIN da ON da.dept_id = e.dept_id WHERE e.salary > da.a;
```
**Q5.** Find duplicate emails.
```sql
SELECT email, COUNT(*) c FROM employees GROUP BY email HAVING COUNT(*) > 1;
```
**Q6.** Top 3 earners per department: use ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY salary DESC) and filter rn <= 3 (see Window Functions).

**Q7.** Departments with average salary above 70000.
```sql
SELECT dept_id, AVG(salary) FROM employees GROUP BY dept_id HAVING AVG(salary) > 70000;
```
**Q8.** Employees hired in 2023.
```sql
SELECT * FROM employees WHERE hire_date >= '2023-01-01' AND hire_date < '2024-01-01';
```

## 26. Interview Questions and Cheat Sheet

- DELETE vs TRUNCATE vs DROP: row-by-row logged / all rows fast / removes table.
- WHERE vs HAVING: before vs after grouping. JOIN types and when NULLs appear.
- Primary vs unique key; clustered vs non-clustered index; normalization forms.
- ACID, isolation levels, deadlock handling; how indexes work (B-tree).
- nth highest salary, duplicates, top-N per group (window functions).

```sql
SELECT cols FROM t JOIN u ON ... WHERE ... GROUP BY ... HAVING ... ORDER BY ... LIMIT n;
INSERT INTO t (a,b) VALUES (1,2);  UPDATE t SET a=1 WHERE ...;  DELETE FROM t WHERE ...;
```

## How to Study

Practice daily in MySQL/PostgreSQL/SQLite: type every example, break it, fix it. Build the projects, then read your DBMS documentation. Contributions and corrections are welcome via pull requests.

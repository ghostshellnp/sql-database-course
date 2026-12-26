# 07 - Constraints and Keys

Constraints: NOT NULL, UNIQUE, PRIMARY KEY, FOREIGN KEY, CHECK, DEFAULT.
Keys: super, candidate, primary, alternate, foreign, composite, surrogate (id/UUID) vs natural (email/ISBN).

## Examples
```sql
CREATE TABLE orders (
 id INT PRIMARY KEY,
 customer_id INT NOT NULL,
 amount DECIMAL(10,2) CHECK (amount>0),
 status VARCHAR(20) DEFAULT 'pending',
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY (customer_id) REFERENCES employees(id) ON DELETE CASCADE ON UPDATE CASCADE
);
CREATE TABLE enrollments (student_id INT, course_id INT, enrolled_on DATE,
 PRIMARY KEY (student_id, course_id));
ALTER TABLE employees ADD CONSTRAINT uq_email UNIQUE (email);
```
Referential actions: CASCADE, SET NULL, SET DEFAULT, RESTRICT/NO ACTION.

## Exercises
1. Create books with ISBN unique, price check >0. 2. Composite PK example. 3. Primary vs unique key?

## Answers
```sql
CREATE TABLE books (id INT PRIMARY KEY, isbn VARCHAR(20) UNIQUE, price DECIMAL(10,2) CHECK(price>0));
-- Primary: one per table, NOT NULL. Unique: many allowed, may allow NULL (DBMS-dependent).
```

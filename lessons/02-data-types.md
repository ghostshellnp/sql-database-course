# 02 - Data Types

## Objectives
Choose correct types for numbers, text, dates, booleans, JSON.

| Category | Types | Use |
|---|---|---|
| Numeric | INT, BIGINT, SMALLINT, DECIMAL(10,2), FLOAT, DOUBLE | counts; DECIMAL for money |
| Text | CHAR(n), VARCHAR(n), TEXT | fixed, variable, long text |
| Date/Time | DATE, TIME, DATETIME, TIMESTAMP | dates/times |
| Boolean | BOOLEAN | true/false |
| Other | BLOB, JSON, UUID, ENUM | binary, documents, ids |

## Examples
```sql
CREATE TABLE products (
  id BIGINT PRIMARY KEY,
  sku CHAR(8) UNIQUE,
  name VARCHAR(100) NOT NULL,
  description TEXT,
  price DECIMAL(10,2) NOT NULL,
  in_stock BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  attributes JSON
);
INSERT INTO products (id, sku, name, price) VALUES (1,'SKU00001','Notebook',150.00);
SELECT CAST(price AS INT), CAST('2026-12-26' AS DATE) FROM products;
```
Rules: smallest fitting type; money=DECIMAL not FLOAT; dates=DATE not text; avoid storing lists in one column.

## Exercises
1. Design an `employees` table with id, name, email, salary, hire_date, active.
2. Why is DECIMAL better than FLOAT for salary?
3. Convert text '42' to integer.

## Answers
```sql
CREATE TABLE employees (id INT PRIMARY KEY, name VARCHAR(100), email VARCHAR(150), salary DECIMAL(10,2), hire_date DATE, active BOOLEAN);
-- DECIMAL is exact; FLOAT is approximate and causes rounding errors.
SELECT CAST('42' AS INT); -- PostgreSQL: '42'::int
```

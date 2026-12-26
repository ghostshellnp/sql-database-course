# 08 - Normalization: 1NF, 2NF, 3NF, BCNF

Normalization removes redundancy and insert/update/delete anomalies.
- **1NF**: atomic values, no repeating groups. Bad: phones='981,982'.
- **2NF**: 1NF + no partial dependency on part of composite key.
- **3NF**: 2NF + no transitive dependency. Bad: employees.dept_name depends on dept_id.
- **BCNF**: every determinant is a candidate key.

## Example
Unnormalized: order(id, customer_name, customer_city, product1, product2)
Normalized:
```sql
CREATE TABLE customers (id INT PRIMARY KEY, name VARCHAR(100), city VARCHAR(100));
CREATE TABLE products (id INT PRIMARY KEY, name VARCHAR(100), price DECIMAL(10,2));
CREATE TABLE orders (id INT PRIMARY KEY, customer_id INT REFERENCES customers(id));
CREATE TABLE order_items (order_id INT, product_id INT, qty INT, PRIMARY KEY(order_id,product_id));
```
Denormalize only deliberately for measured reporting performance.

## Exercises
1. Normalize student(id,name,course1,course2). 2. Which normal form removes transitive dependency?

## Answers
```sql
CREATE TABLE students (id INT PRIMARY KEY, name VARCHAR(100));
CREATE TABLE courses (id INT PRIMARY KEY, title VARCHAR(100));
CREATE TABLE enrollments (student_id INT, course_id INT, PRIMARY KEY(student_id,course_id));
-- 3NF removes transitive dependencies.
```

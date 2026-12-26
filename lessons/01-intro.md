# 01 - Introduction to Databases and SQL

## Objectives
- Understand databases, DBMS, tables, rows, columns
- Know relational vs non-relational databases
- Run your first SQL queries

## Concepts
A **database** is an organized collection of data. A **DBMS** (MySQL, PostgreSQL, SQLite, SQL Server) stores and queries it. In a **relational database**, data is in **tables**: rows are records, columns are fields. Tables relate through keys. **SQL** is the standard declarative language: say what you want, not how.

Terms: schema, row/tuple, column/attribute, NULL (unknown), query, primary key.

## Examples
```sql
CREATE DATABASE school;
USE school; -- MySQL
CREATE TABLE students (id INT PRIMARY KEY, name VARCHAR(100), age INT);
INSERT INTO students VALUES (1, 'Asha Sharma', 21), (2, 'Bikash Thapa', 23);
SELECT * FROM students;
SELECT name FROM students WHERE age >= 22;
```

## Exercises
1. Create a database `shop` and a `products` table (id, name, price).
2. Insert 3 products and select all of them.
3. Select products with price > 100.

## Answers
```sql
CREATE DATABASE shop;
CREATE TABLE products (id INT PRIMARY KEY, name VARCHAR(100), price DECIMAL(10,2));
INSERT INTO products VALUES (1,'Pen',50),(2,'Notebook',150),(3,'Bag',1200);
SELECT * FROM products;
SELECT * FROM products WHERE price > 100;
```

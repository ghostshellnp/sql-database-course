# SQL Database Course

A beginner-friendly SQL database course with practical lessons and examples. Learn how to create tables, insert data, query records, filter results, join tables, and summarize data.

## Lessons

1. CREATE - Create databases and tables
2. INSERT - Add new records
3. SELECT - Read data from tables
4. WHERE - Filter records with conditions
5. ORDER BY and LIMIT - Sort and limit results
6. UPDATE and DELETE - Modify and remove records
7. JOIN - Combine data from multiple tables
8. GROUP BY and HAVING - Group and summarize data
9. Aggregate functions - COUNT, SUM, AVG, MIN, MAX
10. Constraints and keys - PRIMARY KEY, FOREIGN KEY, UNIQUE, NOT NULL

## 1. CREATE TABLE

```sql
CREATE TABLE students (
  id INT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100) UNIQUE,
  age INT,
  course_id INT
);

CREATE TABLE courses (
  id INT PRIMARY KEY,
  title VARCHAR(100) NOT NULL
);
```

## 2. INSERT

```sql
INSERT INTO courses (id, title) VALUES (1, 'SQL Basics');
INSERT INTO students (id, name, email, age, course_id)
VALUES (1, 'Asha Sharma', 'asha@example.com', 21, 1);
```

## 3. SELECT

```sql
SELECT * FROM students;
SELECT name, email FROM students;
```

## 4. WHERE

```sql
SELECT * FROM students WHERE age >= 18;
SELECT * FROM students WHERE name LIKE 'A%';
SELECT * FROM students WHERE age BETWEEN 18 AND 25;
```

## 5. ORDER BY and LIMIT

```sql
SELECT * FROM students ORDER BY name ASC LIMIT 10;
```

## 6. UPDATE and DELETE

```sql
UPDATE students SET age = 22 WHERE id = 1;
DELETE FROM students WHERE id = 1;
```

## 7. JOIN

```sql
SELECT students.name, courses.title
FROM students
INNER JOIN courses ON students.course_id = courses.id;

-- LEFT JOIN keeps all students, even without a course
SELECT students.name, courses.title
FROM students
LEFT JOIN courses ON students.course_id = courses.id;
```

## 8. GROUP BY and HAVING

```sql
SELECT course_id, COUNT(*) AS total_students
FROM students
GROUP BY course_id
HAVING COUNT(*) > 5;
```

## 9. Aggregate Functions

```sql
SELECT COUNT(*) AS total, AVG(age) AS average_age,
       MIN(age) AS youngest, MAX(age) AS oldest
FROM students;
```

## Practice

- Create a books table and insert 5 books.
- Select books published after 2020 using WHERE.
- Join books with an authors table.
- Count books per author using GROUP BY.

## How to Use

Run the examples in MySQL, PostgreSQL, or SQLite. Start with CREATE and INSERT, then practice each lesson in order.

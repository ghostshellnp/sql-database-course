# 24 - Secret: Regex in SQL

Patterns: ^ start, $ end, . any, * + ? quantifiers, [a-z], \d digit, \w word, | or, () group.
Regex usually cannot use normal indexes (except anchored prefix / trigram GIN in PostgreSQL pg_trgm).

## Examples
```sql
-- PostgreSQL: ~ match, ~* case-insensitive, !~ not match
SELECT * FROM employees WHERE email ~ '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$';
SELECT * FROM employees WHERE name ~* '^a';
SELECT REGEXP_REPLACE(phone,'[^0-9]','','g') FROM employees;
-- MySQL
SELECT * FROM employees WHERE email REGEXP '^[A-Za-z0-9._%+-]+@example\\.com$';
SELECT REGEXP_REPLACE(phone,'[^0-9]','') FROM employees;
```

## Exercises
Validate emails, find names ending in 'a', strip non-digits from phone.
## Answers
See examples above; validate in app + CHECK constraint for defense in depth.

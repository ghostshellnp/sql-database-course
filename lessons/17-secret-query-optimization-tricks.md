# 17 - Secret: Query Optimization Tricks

## Tricks
- Sargable predicates: no function on indexed column. Bad `WHERE YEAR(hire_date)=2023`, good range.
- Avoid SELECT *, implicit casts (`WHERE varchar_col=123`), leading-wildcard LIKE '%abc' (full-text/trigram instead).
- EXISTS beats COUNT for existence; NOT EXISTS beats NOT IN (NULL trap).
- Keyset pagination beats OFFSET on deep pages.
- Pre-aggregate before joining one-to-many to avoid double counting.
- UNION ALL beats UNION when duplicates impossible. OR -> UNION/index merge sometimes.
- Covering indexes: include SELECT columns. Batch updates in chunks, avoid huge transactions.

## Examples
```sql
SELECT * FROM employees WHERE hire_date>='2023-01-01' AND hire_date<'2024-01-01';
SELECT * FROM employees WHERE id>1000 ORDER BY id LIMIT 20; -- keyset
SELECT d.name FROM departments d WHERE NOT EXISTS (SELECT 1 FROM employees e WHERE e.dept_id=d.id);
EXPLAIN ANALYZE SELECT * FROM employees WHERE dept_id=1; -- PostgreSQL
```

## Exercises
Rewrite: YEAR() filter, NOT IN, OFFSET 100000 pagination.
## Answers
Range predicate; NOT EXISTS; WHERE id>last_id ORDER BY id LIMIT n.

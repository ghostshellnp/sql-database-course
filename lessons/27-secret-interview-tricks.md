# 27 - Secret: Interview Tricks

## Classic questions with answers
```sql
-- nth highest salary
SELECT DISTINCT salary FROM employees ORDER BY salary DESC LIMIT 1 OFFSET 2; -- 3rd
-- duplicates
SELECT email,COUNT(*) FROM employees GROUP BY email HAVING COUNT(*)>1;
-- delete duplicates keep lowest id (MySQL)
DELETE e1 FROM employees e1 JOIN employees e2 ON e1.email=e2.email AND e1.id>e2.id;
-- top N per group: ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY salary DESC)
-- employees earning more than manager
SELECT e.name FROM employees e JOIN employees m ON e.manager_id=m.id WHERE e.salary>m.salary;
-- consecutive days / gaps-and-islands: ROW_NUMBER difference grouping
-- customers with no orders: LEFT JOIN ... WHERE o.id IS NULL
```
Concepts: DELETE/TRUNCATE/DROP, WHERE vs HAVING, JOIN types, keys, normalization, ACID, indexes/B-tree, clustered vs non-clustered, UNION vs UNION ALL, COUNT(*) vs COUNT(col), NULL traps with NOT IN, execution order.
Trick: clarify ties, NULLs, duplicates before coding; state index/performance tradeoffs.

## Exercises
Solve nth salary, duplicates, top-3 per dept, no-orders customers without looking.
## Answers
See queries above.

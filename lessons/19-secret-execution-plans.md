# 19 - Secret: Execution Plans

The optimizer chooses scan/join order from statistics and cost estimates.

## Reading plans
```sql
EXPLAIN SELECT * FROM employees WHERE dept_id=1;
EXPLAIN ANALYZE SELECT e.name,d.name FROM employees e JOIN departments d ON d.id=e.dept_id; -- PostgreSQL, actually runs it
EXPLAIN FORMAT=TREE SELECT * FROM employees; -- MySQL
```
Look for: Seq Scan/full table scan on big tables, Index Scan/Index Only Scan (good), Nested Loop (small), Hash Join (large equality), Merge Join (sorted), Sort, HashAggregate, rows estimated vs actual (bad estimates = stale stats/skew), loops, buffers, filter rows removed.
Fixes: indexes, ANALYZE, rewrite predicate, reduce rows early, avoid SELECT *, check data types match join columns.

## Exercises
Explain 3 queries before/after adding an index; note scan type and rows.
## Answers
Expect Seq Scan -> Index Scan and lower cost/time after a selective index.

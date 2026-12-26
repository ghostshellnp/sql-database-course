# 26 - Secret: Recursive Queries

Recursive CTE = anchor + UNION ALL + recursive step + termination. Uses: org chart, category tree, bill of materials, date series, graph traversal. Guard cycles with path array/depth limit.

## Examples
```sql
WITH RECURSIVE org AS (
 SELECT id,name,manager_id,1 depth FROM employees WHERE manager_id IS NULL
 UNION ALL
 SELECT e.id,e.name,e.manager_id,o.depth+1 FROM employees e JOIN org o ON e.manager_id=o.id
) SELECT * FROM org ORDER BY depth,name;
WITH RECURSIVE dates(d) AS (SELECT DATE '2026-01-01' UNION ALL SELECT d+1 FROM dates WHERE d<'2026-01-31')
SELECT * FROM dates; -- syntax varies; MySQL: DATE_ADD(d,INTERVAL 1 DAY)
```

## Exercises
Category tree with path, all reports under a manager, generate 1..100.
## Answers
Anchor roots, join children, carry path/depth; filter subtree by starting id.

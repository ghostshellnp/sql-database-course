# 18 - Secret: Indexing Deep Dive

B-tree indexes: sorted tree, O(log n) lookup, range scans. Clustered (table order, usually PK) vs secondary/non-clustered. Hash: equality only. GiST/GIN (PostgreSQL): JSON, full-text, arrays. Partial, expression, covering indexes.

## Examples
```sql
CREATE INDEX idx_dept_salary ON employees(dept_id,salary DESC); -- leftmost prefix: dept, dept+salary
CREATE INDEX idx_active ON employees(email) WHERE active=true; -- partial, PostgreSQL
CREATE INDEX idx_lower_email ON employees(LOWER(email)); -- expression
CREATE INDEX idx_cover ON employees(dept_id) INCLUDE (name,salary); -- PostgreSQL covering
CREATE INDEX idx_json ON events USING GIN (data); -- JSONB
```
Selectivity/cardinality matters; redundant indexes hurt writes; rebuild/reindex bloated indexes; ANALYZE statistics; check unused indexes before dropping.

## Exercises
Design indexes for: dept+salary report, login by lower(email), active users only.
## Answers
See composite, expression, and partial examples above.

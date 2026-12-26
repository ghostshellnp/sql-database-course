# 20 - Secret: Locking and Concurrency

Shared (read) vs exclusive (write) locks; row, gap, table, advisory locks. MVCC lets readers not block writers (PostgreSQL/MySQL InnoDB snapshots).

## Examples
```sql
START TRANSACTION;
SELECT * FROM accounts WHERE id=1 FOR UPDATE; -- lock row
SELECT * FROM jobs WHERE status='pending' ORDER BY id LIMIT 1 FOR UPDATE SKIP LOCKED; -- job queue pattern
SELECT * FROM employees WHERE id=1 FOR SHARE; -- PostgreSQL / LOCK IN SHARE MODE MySQL
UPDATE accounts SET balance=balance-100 WHERE id=1 AND balance>=100; -- atomic check, optimistic style
UPDATE products SET stock=stock-1, version=version+1 WHERE id=5 AND version=3; -- optimistic locking
COMMIT;
```
Deadlocks: two transactions wait on each other; DB kills one. Prevent: short transactions, consistent lock order, indexes (less rows locked), retry.

## Exercises
Build a job queue claim query; explain SKIP LOCKED; optimistic vs pessimistic locking.
## Answers
FOR UPDATE SKIP LOCKED claim; optimistic checks version at write, pessimistic locks upfront.

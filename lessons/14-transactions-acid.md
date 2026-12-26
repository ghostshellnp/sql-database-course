# 14 - Transactions and ACID

ACID: Atomicity, Consistency, Isolation, Durability.
Isolation: READ UNCOMMITTED, READ COMMITTED, REPEATABLE READ, SERIALIZABLE. Prevents dirty/non-repeatable/phantom reads at increasing cost.

## Examples
```sql
START TRANSACTION;
UPDATE accounts SET balance=balance-100 WHERE id=1;
UPDATE accounts SET balance=balance+100 WHERE id=2;
COMMIT; -- or ROLLBACK;
START TRANSACTION;
SAVEPOINT before_bonus;
UPDATE employees SET salary=salary+1000 WHERE dept_id=1;
ROLLBACK TO before_bonus;
COMMIT;
SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;
```
Keep transactions short; access rows in consistent order to avoid deadlocks; retry on deadlock/serialization failure.

## Exercises
1. Transfer 500 between accounts atomically. 2. Explain ACID. 3. Dirty read?

## Answers
See transfer example; dirty read = reading uncommitted data that may roll back.

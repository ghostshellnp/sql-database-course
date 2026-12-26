# 16 - Performance, Security, Backup

## Performance
EXPLAIN plans, indexes, select needed columns, avoid functions on indexed columns, avoid N+1, keyset pagination, EXISTS over COUNT.
```sql
EXPLAIN SELECT * FROM employees WHERE dept_id=1 AND salary>50000;
SELECT * FROM employees WHERE hire_date>='2023-01-01' AND hire_date<'2024-01-01';
```
## Security
Least privilege, parameterized queries (never concatenate input: SQL injection), hash passwords (bcrypt/argon2), TLS, audit, patch.
```sql
CREATE USER 'app_user'@'localhost' IDENTIFIED BY 'strong-password';
GRANT SELECT,INSERT,UPDATE ON school.employees TO 'app_user'@'localhost';
REVOKE DELETE ON school.employees FROM 'app_user'@'localhost';
```
## Backup
```bash
mysqldump -u root -p school > backup.sql
mysql -u root -p school < backup.sql
pg_dump school > backup.sql
psql school < backup.sql
```
3-2-1 rule, test restores, know RPO/RTO.

## Exercises
1. Explain a slow query. 2. Grant read-only access. 3. Backup and restore practice DB.

## Answers
Use EXPLAIN + index; GRANT SELECT only; test restore into a scratch database.

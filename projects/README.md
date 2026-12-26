# SQL Projects

For each project: ER diagram, normalize to 3NF, constraints, indexes, seed data, 10 reporting queries, explain one slow query.

## 1. Library Management
Tables: authors, books, members, loans. Queries: overdue books, most borrowed, members with active loans.
```sql
SELECT b.title,m.name,l.due_date FROM loans l JOIN books b ON b.id=l.book_id JOIN members m ON m.id=l.member_id WHERE l.returned_at IS NULL AND l.due_date<CURRENT_DATE;
```
## 2. E-commerce
Tables: customers, products, orders, order_items, payments. Queries: revenue by month, top products, repeat customers, AOV.
```sql
SELECT DATE_TRUNC('month',created_at) month,SUM(amount) revenue FROM orders GROUP BY 1 ORDER BY 1;
```
## 3. School / College
Tables: students, courses, enrollments, grades. Queries: GPA per student, class rank (window), course enrollment counts.
## 4. Hospital
Tables: patients, doctors, appointments, bills. Queries: doctor workload, unpaid bills, daily appointments.
## 5. Banking
Tables: customers, accounts, transactions. Transfer in a transaction, audit trigger, balance checks with CHECK.
## 6. HR Analytics
Employees/departments: salary bands, manager hierarchy (recursive CTE), attrition, top earners per dept.

## Capstone Checklist
- [ ] Schema + ER diagram
- [ ] Seed data (100+ rows)
- [ ] Constraints and indexes with EXPLAIN evidence
- [ ] Views for reports
- [ ] Backup/restore tested
- [ ] README with setup and sample output

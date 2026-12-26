# 25 - Secret: Pivot and Unpivot

Pivot: rows -> columns (reports). Unpivot: columns -> rows (normalize wide data).

## Examples
```sql
-- Conditional aggregation pivot (portable)
SELECT dept_id,
 SUM(CASE WHEN EXTRACT(MONTH FROM hire_date)=1 THEN 1 ELSE 0 END) jan_hires,
 SUM(CASE WHEN EXTRACT(MONTH FROM hire_date)=2 THEN 1 ELSE 0 END) feb_hires
FROM employees GROUP BY dept_id;
-- PostgreSQL FILTER
SELECT dept_id, COUNT(*) FILTER (WHERE salary>=80000) seniors FROM employees GROUP BY dept_id;
-- Unpivot with UNION ALL
SELECT id,'jan' month,jan_sales sales FROM monthly_sales
UNION ALL SELECT id,'feb',feb_sales FROM monthly_sales;
-- PostgreSQL crosstab (tablefunc) and SQL Server PIVOT/UNPIVOT also exist.
```

## Exercises
Pivot order status counts per customer; unpivot q1-q4 sales columns.
## Answers
SUM(CASE WHEN status='paid' THEN 1 ELSE 0 END) etc; UNION ALL per quarter column.

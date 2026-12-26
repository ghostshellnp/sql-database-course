# 15 - Stored Procedures, Functions, Triggers

Procedures perform actions (CALL), functions return values usable in SELECT, triggers run automatically on INSERT/UPDATE/DELETE.

## Examples (MySQL)
```sql
DELIMITER //
CREATE PROCEDURE give_raise(IN p_dept INT, IN p_pct DECIMAL(5,2))
BEGIN UPDATE employees SET salary=salary*(1+p_pct/100) WHERE dept_id=p_dept; END //
DELIMITER ;
CALL give_raise(1,10);
CREATE FUNCTION yearly(monthly DECIMAL(10,2)) RETURNS DECIMAL(12,2) DETERMINISTIC RETURN monthly*12;
CREATE TABLE salary_audit (id INT PRIMARY KEY, employee_id INT, old_salary DECIMAL(10,2), new_salary DECIMAL(10,2), changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
CREATE TRIGGER trg_audit AFTER UPDATE ON employees FOR EACH ROW
INSERT INTO salary_audit(employee_id,old_salary,new_salary) VALUES (NEW.id,OLD.salary,NEW.salary);
```
PostgreSQL: PL/pgSQL functions + trigger functions. Use triggers sparingly: hidden logic, hard debugging.

## Exercises
1. Procedure to list dept employees. 2. Audit trigger on DELETE. 3. Procedure vs function?

## Answers
Procedure: actions/multiple results; function: single value in expressions. Delete trigger uses OLD values.

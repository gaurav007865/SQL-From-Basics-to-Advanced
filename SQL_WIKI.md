# SQL Wiki — Detailed Learning Notes

This wiki is the detailed reference for the SQL Daily Practice repository. It is designed to grow alongside the daily SQL exercises. Examples use **MySQL 8+** unless stated otherwise.


## 1. What is SQL?
**SQL (Structured Query Language)** is a language used to define, query, manipulate, and manage data in relational databases. It lets you retrieve information, insert new records, update existing records, delete records, create tables, define relationships, and manage transactions.

### DBMS and RDBMS
- **DBMS:** Software for storing and managing data.
- **RDBMS:** A database system that stores data in related tables and supports relational concepts such as keys and constraints.
- **Database:** A structured collection of data.
- **Table:** Data organized into rows and columns.
- **Row/record:** One entry in a table.
- **Column/field:** A particular attribute stored for each record.


## 2. SQL Command Categories

| Category | Purpose | Common commands |
|---|---|---|
| DQL | Retrieve data | `SELECT` |
| DML | Add/change/remove table data | `INSERT`, `UPDATE`, `DELETE` |
| DDL | Define or change database objects | `CREATE`, `ALTER`, `DROP`, `TRUNCATE` |
| DCL | Manage permissions | `GRANT`, `REVOKE` |
| TCL | Manage transactions | `COMMIT`, `ROLLBACK`, `SAVEPOINT` |

Classification can vary slightly across learning resources and database products.


## 3. Example Practice Schema
The examples below use these tables conceptually:

```sql
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    department_id INT,
    salary DECIMAL(10, 2),
    hire_date DATE,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);
```

Example data can be inserted into a disposable practice database. Keep real or confidential data out of public repositories.


## 4. SELECT — Read Data
```sql
-- All columns
SELECT * FROM employees;

-- Specific columns
SELECT employee_name, salary FROM employees;

-- Unique values
SELECT DISTINCT department_id FROM employees;

-- Alias (temporary output heading)
SELECT employee_name AS name, salary AS monthly_salary
FROM employees;
```
Prefer selecting only the columns you need rather than relying on `SELECT *` in reusable queries.


## 5. WHERE — Filter Rows
```sql
SELECT * FROM employees
WHERE salary > 50000;

SELECT * FROM employees
WHERE department_id = 3 AND salary >= 40000;

SELECT * FROM employees
WHERE department_id = 2 OR department_id = 4;

SELECT * FROM employees
WHERE NOT department_id = 5;
```
Operators include `=`, `<>` (not equal), `!=` (supported by MySQL), `>`, `<`, `>=`, and `<=`.


## 6. Filtering Helpers
```sql
-- Match one of these values
SELECT * FROM employees
WHERE department_id IN (1, 2, 3);

-- Range (inclusive endpoints)
SELECT * FROM employees
WHERE salary BETWEEN 30000 AND 60000;

-- Pattern matching
SELECT * FROM employees
WHERE employee_name LIKE 'A%';
```
`LIKE` wildcards:
- `%` matches zero or more characters.
- `_` matches one character.


## 7. Sorting and Limiting
```sql
SELECT * FROM employees
ORDER BY salary DESC;

SELECT * FROM employees
ORDER BY department_id ASC, salary DESC;

SELECT * FROM employees
ORDER BY salary DESC
LIMIT 5;
```
`ASC` is ascending; `DESC` is descending. `LIMIT` is MySQL syntax and is not identical across all SQL products.


## 8. NULL Values
`NULL` represents a missing, unknown, or unavailable value. Use `IS NULL` rather than `= NULL`.
```sql
SELECT * FROM employees WHERE department_id IS NULL;
SELECT * FROM employees WHERE department_id IS NOT NULL;

SELECT employee_name, COALESCE(salary, 0) AS salary_value
FROM employees;
```
`COALESCE` returns the first non-NULL value in its argument list.


## 9. Aggregate Functions
Aggregate functions calculate values across a group of rows.
```sql
SELECT COUNT(*) AS employee_count FROM employees;
SELECT SUM(salary) AS total_salary FROM employees;
SELECT AVG(salary) AS average_salary FROM employees;
SELECT MIN(salary), MAX(salary) FROM employees;
```
- `COUNT(*)` counts rows.
- `COUNT(column)` counts non-NULL values in that column.
- `SUM`, `AVG`, `MIN`, and `MAX` are commonly used for numeric analysis (with type-specific behavior).


## 10. GROUP BY and HAVING
`GROUP BY` combines rows into groups for aggregate calculations. `HAVING` filters groups after aggregation.
```sql
SELECT department_id, COUNT(*) AS employee_count,
       AVG(salary) AS average_salary
FROM employees
GROUP BY department_id;

SELECT department_id, AVG(salary) AS average_salary
FROM employees
GROUP BY department_id
HAVING AVG(salary) > 50000;
```
Use `WHERE` to filter individual rows before grouping and `HAVING` to filter aggregated groups.


## 11. CASE — Conditional Results
```sql
SELECT employee_name, salary,
       CASE
           WHEN salary >= 80000 THEN 'High'
           WHEN salary >= 50000 THEN 'Medium'
           ELSE 'Low'
       END AS salary_band
FROM employees;
```


## 12. String Functions
Common MySQL functions:
```sql
SELECT UPPER(employee_name) FROM employees;
SELECT LOWER(employee_name) FROM employees;
SELECT CONCAT(employee_name, ' - ', department_id) FROM employees;
SELECT LENGTH(employee_name) FROM employees;
SELECT TRIM(employee_name) FROM employees;
SELECT SUBSTRING(employee_name, 1, 3) FROM employees;
```
Function names, behavior, and string-length definitions may vary across databases.


## 13. Date and Time Basics
```sql
SELECT CURDATE();
SELECT NOW();
SELECT YEAR(hire_date), MONTH(hire_date) FROM employees;
SELECT DATEDIFF(CURDATE(), hire_date) AS days_since_hire
FROM employees;
```
Use date functions appropriate to your SQL dialect and be mindful of time zones when working with timestamps.


## 14. INSERT, UPDATE, DELETE
```sql
INSERT INTO departments (department_id, department_name)
VALUES (10, 'Analytics');

UPDATE employees
SET salary = 55000
WHERE employee_id = 101;

DELETE FROM employees
WHERE employee_id = 101;
```
**Safety:** Before running `UPDATE` or `DELETE`, verify the target rows with a `SELECT` using the same `WHERE` condition. Avoid running data-changing queries without a filter unless you intentionally want to affect every row.


## 15. DDL — Create and Modify Objects
```sql
CREATE TABLE sample_table (
    id INT PRIMARY KEY,
    title VARCHAR(100) NOT NULL
);


ALTER TABLE sample_table
ADD created_at DATETIME;

-- Remove a table definition and its data (irreversible without backup)
-- DROP TABLE sample_table;
```
Difference (general):
- `DROP` removes a database object.
- `TRUNCATE` removes all rows while retaining the table definition (details vary by DB).
- `DELETE` removes rows and can use a `WHERE` clause.


## 16. Keys and Constraints
- **Primary key:** Uniquely identifies each row; cannot be NULL.
- **Foreign key:** Enforces a relationship to a referenced key.
- **Unique:** Prevents duplicate values (NULL handling varies by DB).
- **NOT NULL:** Requires a value.
- **CHECK:** Enforces a condition where supported.
- **DEFAULT:** Supplies a default value if omitted.

Example:
```sql
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(120) NOT NULL,
    price DECIMAL(10,2) CHECK (price >= 0),
    active BOOLEAN DEFAULT TRUE
);
```


## 17. JOINs
JOINs retrieve related data from more than one table.\n
### INNER JOIN
Returns matching rows based on the join condition.
```sql
SELECT e.employee_name, d.department_name
FROM employees AS e
INNER JOIN departments AS d
    ON e.department_id = d.department_id;
```

### LEFT JOIN
Returns all rows from the left table and matching rows from the right. Unmatched right-side columns are NULL.
```sql
SELECT e.employee_name, d.department_name
FROM employees AS e
LEFT JOIN departments AS d
    ON e.department_id = d.department_id;
```

### RIGHT JOIN
Returns all rows from the right table and matching rows from the left. Use it only when it makes the query easier to read; many right joins can be rewritten as left joins by swapping table order.

### SELF JOIN
A table joined to itself. Useful for employee-manager relationships, hierarchy, and comparisons within the same table.

Always check the join keys and whether the relationship is one-to-one, one-to-many, or many-to-many to avoid unintended duplicate rows.


## 18. UNION and UNION ALL
```sql
SELECT employee_name AS person FROM employees
UNION
SELECT department_name AS person FROM departments;

SELECT employee_name AS person FROM employees
UNION ALL
SELECT department_name AS person FROM departments;
```
Both queries must return the same number of columns with compatible data types. `UNION` removes duplicate result rows; `UNION ALL` keeps them.


## 19. Subqueries
A subquery is a query nested inside another SQL statement.
```sql
SELECT employee_name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);
```
Subqueries can appear in `SELECT`, `FROM`, or `WHERE` depending on the query and database. Learn scalar, multi-row, and correlated subqueries.


## 20. EXISTS
`EXISTS` tests whether a subquery returns at least one row.
```sql
SELECT d.department_id, d.department_name
FROM departments AS d
WHERE EXISTS (
    SELECT 1
    FROM employees AS e
    WHERE e.department_id = d.department_id
);
```


## 21. Common Table Expressions (CTEs)
CTEs make complex queries easier to organize and read.
```sql
WITH department_pay AS (
    SELECT department_id, AVG(salary) AS average_salary
    FROM employees
    GROUP BY department_id
)
SELECT * FROM department_pay
WHERE average_salary > 50000;
```
A CTE is defined with `WITH` and can be referenced by the query that follows. Recursive CTEs can be used for hierarchical or sequence problems.


## 22. Window Functions
Window functions calculate values across related rows while keeping the individual rows in the result.
```sql
SELECT employee_name, department_id, salary,
       ROW_NUMBER() OVER (
           PARTITION BY department_id
           ORDER BY salary DESC
       ) AS row_num,
       RANK() OVER (
           PARTITION BY department_id
           ORDER BY salary DESC
       ) AS salary_rank
FROM employees;
```
- `ROW_NUMBER()` assigns a unique sequence within the window.
- `RANK()` assigns ranks and leaves gaps after ties.
- `DENSE_RANK()` assigns ranks without gaps after ties.
- `PARTITION BY` divides rows into groups for the window calculation.
- `ORDER BY` inside `OVER()` defines the calculation order.


## 23. Views
A view is a saved query that can be used like a virtual table (subject to database rules).
```sql
CREATE VIEW department_summary AS
SELECT department_id, COUNT(*) AS employee_count,
       AVG(salary) AS average_salary
FROM employees
GROUP BY department_id;

SELECT * FROM department_summary;
```
Views can simplify repeated queries and help control which columns are exposed. They do not automatically guarantee performance improvements.


## 24. Indexes and Performance Basics
Indexes can help the database find rows faster, but they also require storage and can slow down writes.
```sql
CREATE INDEX idx_employees_department
ON employees(department_id);
```
General tips:
- Select only columns needed.
- Check join and filter columns.
- Avoid applying functions to indexed columns in filters when it prevents efficient index use.
- Use `EXPLAIN` to inspect query plans in supported databases.
- Avoid creating indexes without measuring the workload.


## 25. Transactions
Transactions group database operations so they can be committed or rolled back together.
```sql
START TRANSACTION;
UPDATE employees
SET salary = salary + 1000
WHERE department_id = 2;

-- Inspect results before committing if working interactively.
COMMIT;
-- Use ROLLBACK instead of COMMIT to cancel uncommitted changes.
```
ACID properties (high-level):
- **Atomicity:** Transaction succeeds as a unit or is rolled back.
- **Consistency:** Rules and constraints remain satisfied.
- **Isolation:** Concurrent transactions are controlled according to the isolation level.
- **Durability:** Committed changes persist.

Practice transactions in a disposable database and understand autocommit behavior before using them.


## 26. Query Execution Order (Conceptual)
A useful conceptual order for a SELECT query is:
1. `FROM` / `JOIN`
2. `WHERE`
3. `GROUP BY`
4. `HAVING`
5. `SELECT`
6. `DISTINCT`
7. `ORDER BY`
8. `LIMIT`

The written order of clauses differs from the logical processing order. Details and optimizer behavior can differ by database.


## 27. Practice Challenge Ideas
### Beginner
- Find all employees.
- Show employee names and salaries.
- Find employees with salary above a chosen threshold.
- List unique departments.
- Find names beginning with a chosen letter.

### Intermediate
- Count employees per department.
- Find departments with more than a specified number of employees.
- Find the average salary by department.
- Display employees and department names using joins.
- Find employees earning above the company average.

### Advanced
- Rank employees by salary within each department.
- Find the second-highest salary (consider ties).
- Identify departments with no employees.
- Compare current and previous values using a window function.
- Use a CTE to make a multi-step analysis query readable.


## 28. Daily Documentation Template
Copy this section into the relevant daily note and fill it in:
```markdown
# Day XX — Topic

## Concepts
- 

## Syntax / Notes
```sql
-- Syntax examples
```

## Queries practiced
```sql
-- My practice queries
```

## Exercises
- [ ] Exercise 1
- [ ] Exercise 2
- [ ] Exercise 3

## Mistakes / Lessons
- 

## Summary
- 
```


## 29. Git Commit Convention
Keep commits short, clear, and day-specific. Examples:
```text
Day 01: database fundamentals
Day 02: SELECT and DISTINCT
Day 03: filtering with WHERE
Day 08: aggregate functions practice
Day 18: INNER JOIN exercises
```
Example workflow:
```bash
git add .
git commit -m "Day 03: practice WHERE conditions"
git push origin main
```


## 30. Glossary
| Term | Meaning |
|---|---|
| Query | A request to retrieve or manipulate data |
| Schema | Structure/namespace of database objects, depending on the DB system |
| Primary key | Unique row identifier |
| Foreign key | Relationship enforced against a referenced key |
| Constraint | Rule applied to table data |
| Aggregate | Calculation across a set of rows |
| Join | Combines rows from tables based on a relationship/condition |
| Subquery | Query nested inside another query |
| CTE | Named query expression defined with `WITH` |
| Index | Data structure that may speed up lookups |
| Transaction | A group of operations managed as a unit |


## Further Learning
- [Official MySQL Reference Manual](https://dev.mysql.com/doc/)
- [SQLBolt](https://sqlbolt.com/)
- [W3Schools SQL Tutorial](https://www.w3schools.com/sql/)

---

*Keep adding verified notes and working examples as each topic is practiced. Test SQL in a learning database before using it on production data.*

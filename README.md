# SQL Daily Practice & Learning Repository

A day-wise repository documenting my SQL learning journey, hands-on practice, queries, exercises, and progress. Each day's folder or file contains the concepts studied, example queries, and practice tasks.


## Goals
- Build a strong SQL foundation, from basic queries to advanced database concepts.
- Practice writing readable, accurate, and reusable queries.
- Learn to retrieve, filter, aggregate, and analyze data.
- Track learning consistently with daily GitHub commits.
- Build a portfolio that demonstrates practical SQL skills.

## Tech Stack
- **SQL dialect:** MySQL (examples are primarily written for MySQL 8+)
- **Database / practice environment:** MySQL Workbench, command line, or another compatible SQL editor
- **Version control:** Git and GitHub

> Some syntax may differ between MySQL, PostgreSQL, SQL Server, SQLite, and Oracle. Notes will mention differences when relevant.


## Repository Structure
```text
sql-daily-practice/
├── README.md
├── SQL_WIKI.md
├── Day-01/                 # Introduction and database fundamentals
│   └── queries.sql
├── Day-02/                 # SELECT, DISTINCT, aliases
│   └── queries.sql
├── Day-03/                 # WHERE and filtering operators
│   └── queries.sql
└── ...
```

If keeping the repository simpler, daily files can instead be named `Day-01.sql`, `Day-02.sql`, etc.


## Day-wise Learning Roadmap

| Day | Topics | Status |
|---|---|---|
| Day 01 | SQL, databases, DBMS vs RDBMS, database/table basics | ⬜ |
| Day 02 | `SELECT`, `DISTINCT`, column aliases | ⬜ |
| Day 03 | `WHERE`, comparison operators, `AND`, `OR`, `NOT` | ⬜ |
| Day 04 | `IN`, `BETWEEN`, `LIKE`, wildcards | ⬜ |
| Day 05 | `ORDER BY`, `LIMIT`, sorting and pagination | ⬜ |
| Day 06 | `NULL`, `IS NULL`, `IS NOT NULL`, `COALESCE` | ⬜ |
| Day 07 | Review + beginner practice queries | ⬜ |
| Day 08 | Aggregate functions: `COUNT`, `SUM`, `AVG`, `MIN`, `MAX` | ⬜ |
| Day 09 | `GROUP BY` | ⬜ |
| Day 10 | `HAVING` and aggregate filtering | ⬜ |
| Day 11 | Conditional logic: `CASE` | ⬜ |
| Day 12 | String functions | ⬜ |
| Day 13 | Date and time functions | ⬜ |
| Day 14 | Review + aggregation exercises | ⬜ |
| Day 15 | Primary keys, foreign keys, constraints | ⬜ |
| Day 16 | `INSERT`, `UPDATE`, `DELETE` | ⬜ |
| Day 17 | `CREATE`, `ALTER`, `DROP`, `TRUNCATE` | ⬜ |
| Day 18 | Relationships and joins: `INNER JOIN` | ⬜ |
| Day 19 | `LEFT JOIN`, `RIGHT JOIN`, self joins | ⬜ |
| Day 20 | `UNION`, `UNION ALL` | ⬜ |
| Day 21 | Review + join practice | ⬜ |
| Day 22 | Subqueries | ⬜ |
| Day 23 | Correlated subqueries, `EXISTS` | ⬜ |
| Day 24 | Common Table Expressions (CTEs), `WITH` | ⬜ |
| Day 25 | Window functions: `ROW_NUMBER`, `RANK`, `DENSE_RANK` | ⬜ |
| Day 26 | Window aggregates, `PARTITION BY` | ⬜ |
| Day 27 | Views | ⬜ |
| Day 28 | Indexes and query performance basics | ⬜ |
| Day 29 | Transactions, `COMMIT`, `ROLLBACK`, ACID basics | ⬜ |
| Day 30 | Mini project + revision + final documentation | ⬜ |


## Daily Log Template
Use this template for each day's notes or commit description:

```markdown
## Day XX — Topic

### What I learned
- Concept 1
- Concept 2

### Queries practiced
```sql
-- Add queries here
```

### Practice tasks
- [ ] Task 1
- [ ] Task 2

### Key takeaway
A short summary of what I understood today.
```


## Sample Dataset
For practice, use a small database with tables such as:
- `employees` — employee ID, name, department, salary, hire date
- `departments` — department ID, department name
- `customers` — customer details
- `orders` — order details, customer ID, order date, amount
- `products` — product details, price, category

Avoid committing sensitive, confidential, or real personal data.


## How to Run the SQL Files
1. Install and open MySQL 8+ (or your preferred SQL database).
2. Create or select a practice database.
3. Open the day's `.sql` file in your SQL editor.
4. Execute the queries in order.
5. Review the output and try the practice tasks independently.


## Daily GitHub Workflow
```bash
# Check what changed
git status

# Stage today's files
git add Day-XX/ README.md SQL_WIKI.md

# Commit with a day-specific message
git commit -m "Day XX: practice <topic>"

# Push to GitHub
git push origin main
```

For a new repository, connect the remote once:
```bash
git remote add origin https://github.com/<username>/<repository>.git
git branch -M main
git push -u origin main
```

## Progress Tracker
Update the roadmap's status column as you complete topics:
- ⬜ Not started
- 🟡 In progress
- ✅ Completed

## Detailed Documentation
See **[SQL_WIKI.md](SQL_WIKI.md)** for detailed notes, explanations, syntax examples, practice guidelines, and a glossary.


## Learning Resources
- [MySQL Documentation](https://dev.mysql.com/doc/)
- [SQLBolt – Interactive SQL lessons](https://sqlbolt.com/)
- [W3Schools SQL Tutorial](https://www.w3schools.com/sql/)


## Disclaimer
This repository is for learning and practice. Queries should be tested in a safe practice database before being used on real or production data.


## Progress
I am updating this repository regularly as I learn SQL, practice queries, and solve exercises day by day.

# SOP-04: Database (SQLite) Usage Guide

| | |
|---|---|
| **Document owner** | L&D Analytics |
| **Applies to** | Anyone querying the dataset via SQL |
| **Review cycle** | As needed |

## 1. Purpose

Describes how to query the pre-built, pre-loaded `data/database/client_ld.db`
-- there is nothing to build; it ships ready to query.

## 2. What's inside

All 57 tables, fully loaded, with foreign keys enforced and verified (zero
violations -- see SOP-03) plus a set of pre-built analytical views
(`database/views.sql`). The full DDL is in `database/schema.sql` and
`database/indexes.sql` if you want to see exactly how a table or index is
defined.

### A note on one circular relationship

`departments.department_head_employee_id` references `employees`, and
`employees.department_id` references `departments` -- a genuine circular
foreign-key dependency, which is why both columns are nullable. This is a
deliberate, documented property of the data model, not an error.

## 3. Querying the database

```bash
sqlite3 data/database/client_ld.db
```

```sql
.tables                          -- list all 57 tables (and pre-built views)
.schema employees                -- see a table's DDL
SELECT COUNT(*) FROM employees;  -- row count

-- Example: active headcount by department
SELECT d.department_name, COUNT(*) AS headcount
FROM employees e
JOIN departments d ON e.department_id = d.department_id
WHERE e.employment_status = 'Active'
GROUP BY d.department_name
ORDER BY headcount DESC;
```

## 4. Connecting from Python or a BI tool

```python
import sqlite3, pandas as pd
conn = sqlite3.connect("data/database/client_ld.db")
df = pd.read_sql("SELECT * FROM employee_engagement LIMIT 100", conn)
```

Any SQLite-compatible BI tool (DB Browser for SQLite, Metabase, etc.) can
open `client_ld.db` directly -- no server process is required.

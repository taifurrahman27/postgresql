# Online Course Enrollment Database (SQL Practice)

A PostgreSQL practice project: a small online course enrollment system with three related tables and 15 exercises covering core SQL.

## Database design

```mermaid
erDiagram
    students ||--o{ enrollments : "has"
    courses  ||--o{ enrollments : "has"

    students {
        int student_id PK
        varchar first_name
        varchar last_name
        varchar email
        varchar phone "nullable"
        varchar country
        date enrollment_date
    }
    courses {
        int course_id PK
        varchar course_title
        varchar category
        decimal price
        varchar instructor
        int published_year
    }
    enrollments {
        int enrollment_id PK
        int student_id FK
        int course_id FK
        date enrollment_date
        int progress_percentage "nullable"
        decimal paid_amount
    }
```

`enrollments` is a junction table: one student can take many courses, and one course can have many students.

## Project structure

| File          | Purpose                                        |
| ------------- | ---------------------------------------------- |
| `schema.sql`  | Drops and creates the three tables             |
| `data.sql`    | Inserts 10 students, 8 courses, 15 enrollments |
| `queries.sql` | Solutions to the 15 practice questions         |

## How to run

1. Create a database:
   ```bash
   psql -U postgres -c "CREATE DATABASE course_db;"
   ```
2. Load the schema and data:
   ```bash
   psql -U postgres -d course_db -f schema.sql
   psql -U postgres -d course_db -f data.sql
   ```
3. Open `queries.sql` in pgAdmin, Beekeeper Studio or VS Code and run the queries one at a time.

Re-running `schema.sql` and `data.sql` resets everything to the original data.

## Topics covered

- `COALESCE` for handling NULL values
- `ORDER BY`, `LIMIT` and `OFFSET` (pagination)
- `UPDATE` and `DELETE` with `WHERE` and `IS NULL`
- Aggregates: `SUM`, `AVG`, `COUNT` with `GROUP BY` and `HAVING`
- Foreign keys and referential integrity
- `INNER`, `LEFT`, `RIGHT` and `FULL JOIN`
- Date functions with `EXTRACT`

## What I learned

- `WHERE` filters rows before grouping; `HAVING` filters groups after aggregation.
- `= NULL` never matches; use `IS NULL`.
- `COUNT(column)` ignores NULLs, so a LEFT JOIN with `COUNT(e.student_id)` shows 0 for empty groups.
- A foreign key blocks inserts that reference rows that do not exist.
- PostgreSQL supports `FULL JOIN`; MySQL does not.

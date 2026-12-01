# gmc-university-sql

Normalized relational database design (3NF) and SQL queries for a university information system covering students, instructors, courses, and enrollments.

## Schema & Normalization (3NF)

- **1NF**: All columns store atomic values and every table has a primary key (`student_id`, `instructor_id`, `course_id`, and composite `(student_id, course_id)` on `enrollments`).
- **2NF**: No partial dependencies on composite keys. In `enrollments`, `grade` depends on the full `(student_id, course_id)` key, while student details (`name`, `email`, `age`) and course details (`title`, `credits`, `instructor_id`) live in their own tables.
- **3NF**: No transitive dependencies. `courses` references `instructors` via `instructor_id` rather than duplicating instructor names or departments in `courses`.

### Tables & Constraints

- `students`: `student_id` (PK), `name` (`NOT NULL`), `email` (`NOT NULL`, `UNIQUE`), `age` (`NOT NULL`, `CHECK (age > 17)`).
- `instructors`: `instructor_id` (PK), `name` (`NOT NULL`), `department` (`NOT NULL`).
- `courses`: `course_id` (PK), `title` (`NOT NULL`, `UNIQUE`), `credits` (`NOT NULL`, `CHECK (credits BETWEEN 1 AND 6)`), `instructor_id` (FK → `instructors`).
- `enrollments`: composite PK `(student_id, course_id)`, `grade` (`CHECK (grade IN ('A', 'B', 'C', 'D', 'F') OR grade IS NULL)`), foreign keys to `students` and `courses` with `ON DELETE CASCADE`.

## Files

- `schema.sql` — Table definitions, keys, and constraints
- `seed.sql` — Sample rows (4 students, 3 instructors, 4 courses, 5 enrollments)
- `queries.sql` — All 5 required queries (joins, left join for unenrolled students, update, delete)

## Run with SQLite

```bash
sqlite3 -header -column university.db <<'EOF'
PRAGMA foreign_keys = ON;
.read schema.sql
.read seed.sql
.read queries.sql
EOF
```

The scripts also use standard ANSI SQL compatible with PostgreSQL and MySQL 8+.

# DVD Rental - PostgreSQL SQL Practice

Questions and solutions I wrote while learning PostgreSQL, using the `dvdrental` sample database.
Each question is written as a comment, followed by my own query.

## Tools
- PostgreSQL (running on Docker)
- pgAdmin 4

## Database
This project uses **dvdrental**, the official PostgreSQL sample database.

- [Download the database (dvdrental.zip)](https://neon.com/postgresqltutorial/dvdrental.zip)
- [Database info and schema](https://neon.com/postgresql/getting-started/sample-database)
- [Printable ER diagram (PDF)](https://neon.com/postgresqltutorial/printable-postgresql-sample-database-diagram.pdf)

### Setup (pgAdmin 4)
1. Extract `dvdrental.zip` to get `dvdrental.tar`.
2. In pgAdmin, go to **Databases → Create → Database** and create an empty database named `dvdrental`.
3. Right-click it → **Restore...** → select `dvdrental.tar` → **Restore**.

Step-by-step guide: [Load Sample Database](https://neon.com/postgresql/getting-started/load-postgresql-sample-database)

## Topics
| File | Topics |
|---|---|
| `01_select_order_by.sql` | SELECT, AS, ORDER BY, DISTINCT, DISTINCT ON |
| `02_where_like_null.sql` | WHERE, BETWEEN, LIKE / ILIKE, NOT, IS NULL |
| `03_limit_offset.sql` | LIMIT, OFFSET, FETCH FIRST |
| `04_functions.sql` | String and math functions |
| `05_dates_interval.sql` | Date functions, INTERVAL |
| `06_cast_case.sql` | CAST, COALESCE, NULLIF, CASE |

More files will be added as I learn new topics (GROUP BY, JOINs, subqueries...).

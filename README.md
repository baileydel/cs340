# CS340: Introduction to Databases

My work from CS340 at Oregon State University: SQL activities and assignments, a Python and MySQL assignment, an analytical database, and the group project. Everything targets MySQL or MariaDB.

## Layout

```
activities/     Short weekly activities
assignments/    Graded assignments
project/        Group project, one folder per step
```

## Activities

| Folder | What's in it |
| --- | --- |
| [`activities/activity-2`](activities/activity-2) | A Python class that creates a `diagnostic` table, inserts a row and reads it back, to check that Python can talk to MySQL. |
| [`activities/activity-4-6`](activities/activity-4-6) | Activities 4 to 6. Creates the `Customers`, `TermsCode` and `Invoices` tables, adds sample rows and runs a few queries. |
| [`activities/activity-7`](activities/activity-7) | Activity 7. The same invoice database with `Products` and `InvoiceDetails` added, plus sample data. |
| [`activities/activity-8-9`](activities/activity-8-9) | Activities 8 and 9. Five `SELECT` queries on the invoice database using joins, grouping and ordering. |

## Assignments

| Folder | What's in it |
| --- | --- |
| [`assignments/basic-sql`](assignments/basic-sql) | Eight queries on the `bsg` sample database: selects with filters, an insert, an update, a delete and a `CREATE TABLE`. |
| [`assignments/intermediate-sql`](assignments/intermediate-sql) | Three queries on a clients, employees and projects database: creating the four tables, inserting data, and a join across them. |
| [`assignments/advanced-sql`](assignments/advanced-sql) | Five harder queries on a film rental database, using subqueries, outer joins and aggregates. |
| [`assignments/plsql`](assignments/plsql) | Ten exercises on the `bsg` database covering stored procedures, a function, a trigger and a view. |
| [`assignments/python-crud`](assignments/python-crud) | The Python CRUD assignment. `python_crud.py` has a class that reads, counts, adds, updates and deletes rows in the people and certifications tables. `bsg_db.sql` has the same queries in plain SQL. |
| [`assignments/analytical-database`](assignments/analytical-database) | Turns the Adventure Bikes 2014 sales database into a star schema. The seven numbered scripts run in order: create the dimension and fact views, create the analytical tables, export and load the data as CSV, add the keys, and export a flattened view for a BI report. The source database dump and the exported CSV files are included. |

## Group project

Bill's PC Storage Network is a database for Pokemon trainers to manage their storage boxes and Pokedex entries. It was a two-person project (Group 47).

| Folder | What's in it |
| --- | --- |
| [`project/step-3-final`](project/step-3-final) | Step 3 final. The schema with sample data (`DDL.sql`), the queries (`DML.sql`), a Python class that runs them (`main.py`), a script that exercises every operation (`run_main.py`), saved output (`CLI_OUT.txt`) and the project report. |
| [`project/step-4-draft`](project/step-4-draft) | Step 4 draft. The same project with the queries moved into stored procedures (`PLSQL.sql`). |

Both project folders have their own `README.txt` with setup steps. They read the database login from a `.env` file, which is not in this repo, so you need to create one as described there.

The earlier Step 3 draft is in its own repo: [cs340-project-step3](https://github.com/baileydel/cs340-project-step3).

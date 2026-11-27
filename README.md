# CS340: Introduction to Databases

My work from CS340 at Oregon State University: SQL activities and assignments, a Python and MySQL assignment, an analytical database, and the group project. Everything targets MySQL or MariaDB.

## Activities

| Folder or file | What's in it |
| --- | --- |
| `activity2` | A Python class that creates a `diagnostic` table, inserts a row and reads it back, to check that Python can talk to MySQL. |
| `activity456.sql` | Activities 4 to 6. Creates the `Customers`, `TermsCode` and `Invoices` tables, adds sample rows and runs a few queries. |
| `activity7.sql` | Activity 7. The same invoice database with `Products` and `InvoiceDetails` added, plus sample data. |
| `Activity89` | Activities 8 and 9. Five `SELECT` queries on the invoice database using joins, grouping and ordering. |

## Assignments

| Folder | What's in it |
| --- | --- |
| `Basic SQL Assignment` | Eight queries on the `bsg` sample database: selects with filters, an insert, an update, a delete and a `CREATE TABLE`. |
| `Advanced SQL Assignment` | Five harder queries on a film rental database, using subqueries, outer joins and aggregates. |
| `intermediate_quiz_starter_code` | Three queries on a clients, employees and projects database: creating the four tables, inserting data, and a join across them. |
| `PLSQL Assignment` | Ten exercises on the `bsg` database covering stored procedures, a function, a trigger and a view. |
| `PYTHON` | The Python CRUD assignment. `python_crud.py` has a class that reads, counts, adds, updates and deletes rows in the people and certifications tables. `bsg_db.sql` has the same queries in plain SQL. |
| `analytical` | Turns the Adventure Bikes 2014 sales database into a star schema. The seven numbered scripts run in order: create the dimension and fact views, create the analytical tables, export and load the data as CSV, add the keys, and export a flattened view for a BI report. The source database dump and the exported CSV files are included. |

## Group project

Bill's PC Storage Network is a database for Pokemon trainers to manage their storage boxes and Pokedex entries. It was a two-person project (Group 47).

| Folder | What's in it |
| --- | --- |
| `CS340_Step3Final` | Step 3 final. The schema with sample data (`DDL.sql`), the queries (`DML.sql`), a Python class that runs them (`main.py`), a script that exercises every operation (`run_main.py`), saved output (`CLI_OUT.txt`) and the project report. |
| `Group47_Step4_Draft` | Step 4 draft. The same project with the queries moved into stored procedures (`PLSQL.sql`). |

Both project folders have their own `README.txt` with setup steps. They read the database login from a `.env` file, which is not in this repo, so you need to create one as described there.

The earlier Step 3 draft is in its own repo: [cs340-project-step3](https://github.com/baileydel/cs340-project-step3).

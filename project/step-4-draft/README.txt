Team __init__ to Win It: Bill's PC Storage Network
CS340 Project Step 4 Draft – Group #47

Bailey Delker – Technical Lead
Josh Paredez – Creative Lead

Acknowledgements and Citations
All project design decisions, database structures, and application code were developed by the project team unless otherwise noted.
The project was developed for CS340 at Oregon State University using CS340 reference materials. All work is original. No AI used. 

OVERVIEW
--------
Project Description
Bill's PC Storage Network is a database-driven application that allows Pokemon trainers to manage their Pokémon storage boxes and Pokedex entries.
The system stores trainer information, PC boxes, individual Pokemon, and Pokemon species. It also tracks whether each trainer has seen or caught a particular species. 
The database helps replace scattered spreadsheets and paper records with a centralized and consistent system.

FILES
-----
DDL.sql                     Data definition file, creates database tables.
DML.sql                     The queries main.py runs: a CALL to a stored procedure for each operation.
PLSQL.sql                   Stored procedures for reading Pokedex data and for adding, updating, and deleting entries.

main.py                     Contains PokedexQueries class. Connects to MySQL and executes the queries when called.
run_main.py                 Calls PokedexQueries functions, using sample data to run CRUD operations 

CLI_OUT.txt                 Saved sample output from run_main.py

.env                        Database connection settings read by main.py. Fill in your MySQL username and password.

Group 47 Step 4 Draft.pdf


Installation and Dependencies
-----------------------------
1. Install Python 3 and MySQL.
       Note: MySQL 8.0.16 or newer OR MariaDB 10.2.1 or newer will work
       
2. Install the MySQL connector and python-dotenv:

       pip install mysql-connector-python python-dotenv

Optional: XAMPP (Apache and MySQL/MariaDB)

Database Setup (MySQL)
----------------------
1. Log in to MySQL from the project folder:

       mysql -u root -p

2. Create the 'pokemon' database, DDL.sql does not create the database, only the tables.

       CREATE DATABASE pokemon;
       USE pokemon;
       SOURCE DDL.sql;
       SOURCE PLSQL.sql;


Database Setup (XAMPP)
----------------------
Open the XAMPP Control Panel.
Start Apache and MySQL.
Open phpMyAdmin at http://localhost/phpmyadmin.

Ensure that MySQL is running through XAMPP.

1. Create a new database named pokemon.
2. Select the pokemon database.

Navigate to the Import tab.
Select the provided DDL.sql file and click Import.
Confirm the tables exist.

With the pokemon database still selected, go back to the Import tab.
Select the provided PLSQL.sql file and click Import.

Open the Routines tab and confirm these procedures are listed:
    reset_database, add_pokedex_entry, update_pokedex_entry, delete_pokedex_entry,
    get_all_trainers, get_all_boxes, get_all_species, get_all_pokemon,
    get_all_pokedex_entries, get_pokedex_count_by_trainer, get_trainer_id, get_species_id

Database Configuration
--------------------
The app reads its MySQL connection settings from the .env file in the project folder.

Open .env in a text editor and fill in your values before running the app:

DB_HOST       Database host (defaults to localhost).
DB_USER       MySQL username (required).
DB_PASSWORD   MySQL password (required).
DB_NAME       Database name (defaults to pokemon).

Alternatively, set the same names as environment variables in your terminal.
Variables set in the terminal take priority over the .env file.

Example (Windows PowerShell):
    $env:DB_HOST = "localhost"
    $env:DB_USER = "root"
    $env:DB_PASSWORD = "your_password"
    $env:DB_NAME = "pokemon"


DATABASE TABLES
---------------
Trainers         Trainers and their hometowns.
Boxes            Numbered storage boxes, each owned by a trainer.
Species          Species names, primary and secondary types.
Pokemon          Individual Pokemon, each with a species, level, and box.
PokedexEntries   Links trainers to species with a status of seen or caught.

For more information on the Tables see Section 'Sample Data' inside of 'Group 47 Step 4 Draft.pdf'


Running the program:
--------------
From the project folder:
       py run_main.py
       OR
       python run_main.py


WHAT THE PROGRAM DOES
---------------------
Expected Output
When successfully executed, the program displays:

All registered trainers and their hometowns.
Storage boxes associated with each trainer and their Pokémon counts.
All stored Pokemon and their information.
All Pokemon species and their types.
Pokedex entries organized by trainer and by species.
The number of species recorded by each trainer.
The number of trainers who have recorded each species.
The program also demonstrates database modification operations:

INSERT: Ash sees an Onix and receives a new Pokedex entry.
UPDATE: Ash catches the Onix, changing its status from seen to caught.
DELETE: Ash forgets the Onix, removing the corresponding Pokedex entry.

INVALID OPERATIONS:
Update an entry that does not exist
Delete an entry that does not exist

Add a duplicate entry
Update an entry to an invalid status
Delete using an invalid trainerID

See CLI_OUT.txt for the captured command-line output.
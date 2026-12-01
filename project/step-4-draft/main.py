# CS340 Project Step 4 Draft
# Group 47: Bailey Delker, Josh Paredez
# Bill's PC Storage Network

# Citations:
# All work in this project is our own original work and ideas, no AI was used.

import os
import mysql.connector
from mysql.connector import Error
from dotenv import load_dotenv

# Read DB settings from the .env file
load_dotenv()

class PokedexQueries:
    def __init__(self):
        self.__connection = mysql.connector.connect(
            host= os.getenv("DB_HOST", "localhost"),
            user= os.getenv("DB_USER"),
            password= os.getenv("DB_PASSWORD"),
            database= os.getenv("DB_NAME", "pokemon")
        )
        self.__cursor = self.__connection.cursor()
        self.__columns = ()

    def _commit(self):
        self.__connection.commit()

    def _rollback(self):
        self.__connection.rollback()

    def close_connection(self):
        if self.__cursor is not None:
            self.__cursor.close()
        
        if self.__connection.is_connected():
            self.__connection.close()

    # Column names from the most recent read
    def get_column_names(self):
        return self.__columns

    # Reset database to sample data
    def reset_database(self):
        try: 
            self.__cursor.callproc('reset_database')
            self.__connection.commit()
            print("Database successfully reset.")
            return 1
        except Error as error:
            self._rollback() 
            print(f'Database reset failed: {error}\n')
            return -1

    # READ
    # Each read calls its stored procedure from PLSQL.sql and returns a list of rows,
    # or None if a DB error occurs.
    def _call_read(self, procedure, args=()):
        """
        Call a read-only stored procedure and return the rows of its result set.
        Also remembers that result's column names for get_column_names().
        """
        try:
            self.__cursor.callproc(procedure, args)
            rows = []
            self.__columns = ()
            for result in self.__cursor.stored_results():
                rows = result.fetchall()
                self.__columns = result.column_names
            return rows
        except Error as error:
            print(f'Read failed: {error}')
            return None

    def get_all_trainers(self):
        return self._call_read('get_all_trainers')

    def get_all_boxes(self):
        return self._call_read('get_all_boxes')

    def get_all_species(self):
        return self._call_read('get_all_species')

    def get_all_pokemon(self):
        """
        Retrive all Pokemon, including their nicknames, box slot numbers, 
        trainers, levels, and species types.

        Returns a list of tuples containing Pokemon information.
        """
        return self._call_read('get_all_pokemon')

    def get_all_pokedex_entries(self, mode):
        if mode not in ('byt', 'bys'):
            print(f"Invalid mode: {mode}. Use 'byt' or 'bys'.")
            return []
        return self._call_read('get_all_pokedex_entries', (mode,))


    def get_pokedex_count_by_trainer(self, mode):
        if mode not in ('byt', 'bys'):
            print(f"Invalid mode: {mode}. Use 'byt' or 'bys'.")
            return []
        return self._call_read('get_pokedex_count_by_trainer', (mode,))

    # ID lookups, so callers can use names instead of hard-coded IDs
    # Each returns the ID, or None if no match is found or a DB error occurs
    def get_trainer_id(self, trainerName):
        rows = self._call_read('get_trainer_id', (trainerName,))
        return rows[0][0] if rows else None


    def get_species_id(self, speciesName):
        rows = self._call_read('get_species_id', (speciesName,))
        return rows[0][0] if rows else None


    # CREATE, UPDATE, DELETE
    # Each returns -1 if DB error occurs
    def add_pokedex_entry(self, trainerID, speciesID, status):
        try:
            result_args = self.__cursor.callproc(
                'add_pokedex_entry', (trainerID, speciesID, status, 0)
            )
            return result_args[3]
        except Error as error:
            self._rollback()
            print(f'Insert failed: {error}')
            return -1


    def update_pokedex_entry(self, trainerID, speciesID, status):
        """
        Update status of an existing Pokedex entry. 
        Returns:
        1: Entry successfully updated
        0: Pokedex entry doesn't exist
        2: Entry already has the requested status
        -1: DB error
        """
        try:
            result_args = self.__cursor.callproc(
                'update_pokedex_entry', (trainerID, speciesID, status, 0)
            )
            return result_args[3]
        
        except Error as error:
            self._rollback()
            print(f'Update failed: {error}')
            return -1


    def delete_pokedex_entry(self, trainerID, speciesID):
        """
        Delete a Trainer's Pokedex entry and all Pokemon of that species 
        belonging to that Trainer. 
        Returns: Number of entries deleted (1 or 0)
        Return -1 indicates database error
        """
        try:
            result_args = self.__cursor.callproc(
                'delete_pokedex_entry', (trainerID, speciesID, 0)
            )
            return result_args[2]
        
        except Error as error:
            self._rollback()
            print(f'Delete failed: {error}')
            return -1

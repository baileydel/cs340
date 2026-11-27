# CS340 Project Step 3 Final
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

    def _commit(self):
        self.__connection.commit()

    def _rollback(self):
        self.__connection.rollback()

    def close_connection(self):
        if self.__cursor is not None:
            self.__cursor.close()
        
        if self.__connection.is_connected():
            self.__connection.close()

    # Column names from the most recent query
    def get_column_names(self):
        return self.__cursor.column_names

    # READ
    def get_all_trainers(self):
        query = '''
            SELECT trainerName, hometown FROM Trainers;
            '''
        try:
            self.__cursor.execute(query)
            results = self.__cursor.fetchall()
            return results
        except Error as error:
            print(f'Read failed: {error}')
            return None
        

    def get_all_boxes(self):
        query = '''
            SELECT Trainers.trainerName, Boxes.boxNumber, COUNT(Pokemon.pokemonID) AS pokemonCount FROM Trainers
            INNER JOIN Boxes ON Boxes.trainerID = Trainers.trainerID
            LEFT JOIN Pokemon ON Pokemon.boxID = Boxes.boxID
            GROUP BY Trainers.trainerID, Boxes.boxID
            ORDER BY Trainers.trainerName ASC, Boxes.boxNumber ASC;
            '''
        try: 
            self.__cursor.execute(query)
            results = self.__cursor.fetchall()
            return results
        except Error as error:
            print(f'Read failed: {error}')
            return None


    def get_all_species(self):
        query = '''
            SELECT speciesName, primaryType, secondaryType FROM Species
            ORDER BY speciesName ASC;
            '''
        try:
            self.__cursor.execute(query)
            results = self.__cursor.fetchall()
            return results
        except Error as error:
            print(f'Read failed: {error}')
            return None
        

    def get_all_pokemon(self):
        """
        Retrive all Pokemon, including their nicknames, box slot numbers, 
        trainers, levels, and species types.

        Returns a list of tuples containing Pokemon information.
        """

        query = '''
            SELECT 
                Species.speciesName, 
                Pokemon.nickname, 
                Trainers.trainerName, 
                Pokemon.level, 
                Pokemon.slotNumber,
                Species.primaryType, 
                Species.secondaryType 
            FROM Pokemon
            INNER JOIN Species ON Species.speciesID = Pokemon.speciesID
            INNER JOIN Boxes ON Boxes.boxID = Pokemon.boxID
            INNER JOIN Trainers ON Trainers.trainerID = Boxes.trainerID
            ORDER BY 
                Trainers.trainerName ASC,
                Species.speciesName ASC,
                Pokemon.pokemonID ASC;
            '''
        try: 
            self.__cursor.execute(query)
            results = self.__cursor.fetchall()
            return results
        except Error as error:
            print(f'Read failed: {error}')
            return None


    def get_all_pokedex_entries(self, mode):
        if mode == 'byt':
            query = '''
            SELECT Trainers.trainerName, Species.speciesName, PokedexEntries.status 
            FROM PokedexEntries
            INNER JOIN Trainers ON Trainers.trainerID = PokedexEntries.trainerID
            INNER JOIN Species ON Species.speciesID = PokedexEntries.speciesID
            ORDER BY Trainers.trainerName ASC, Species.speciesName ASC;
            '''
        elif mode == 'bys':
            query = '''
            SELECT Species.speciesName, Trainers.trainerName, PokedexEntries.status 
            FROM PokedexEntries
            INNER JOIN Trainers on Trainers.trainerID = PokedexEntries.trainerID
            INNER JOIN Species on Species.speciesID = PokedexEntries.speciesID
            ORDER BY Species.speciesName ASC, Trainers.trainerName ASC;
            '''
        else:
            print(f"Invalid mode: {mode}. Use 'byt' or 'bys'.")
            return []

        try:
            self.__cursor.execute(query)
            results = self.__cursor.fetchall()
            return results
        except Error as error:
            print(f'Read failed: {error}')
            return None


    def get_pokedex_count_by_trainer(self, mode):
        if mode == 'byt':
            query = '''
            SELECT Trainers.trainerName, COUNT(PokedexEntries.speciesID) as 'total_entries' 
            FROM Trainers
            LEFT JOIN PokedexEntries ON PokedexEntries.trainerID = Trainers.trainerID
            GROUP BY Trainers.trainerID;
            '''
        elif mode == 'bys':
            query = '''
            SELECT Species.speciesName, COUNT(PokedexEntries.trainerID) as 'total_entries' 
            FROM Species
            LEFT JOIN PokedexEntries ON PokedexEntries.speciesID = Species.speciesID
            GROUP BY Species.speciesID;
            '''
        else:
            print(f"Invalid mode: {mode}. Use 'byt' or 'bys'.")
            return []

        try:
            self.__cursor.execute(query)
            results = self.__cursor.fetchall()
            return results
        except Error as error:
            print(f'Read failed: {error}')
            return None


    # ID lookups, so callers can use names instead of hard-coded IDs
    # Each returns the ID, or None if no match is found or a DB error occurs
    def get_trainer_id(self, trainerName):
        query = '''
            SELECT trainerID FROM Trainers
            WHERE trainerName = %s
        '''
        try:
            self.__cursor.execute(query, (trainerName,))
            row = self.__cursor.fetchone()
            return row[0] if row else None
        except Error as error:
            print(f'Read failed: {error}')
            return None


    def get_species_id(self, speciesName):
        query = '''
            SELECT speciesID FROM Species
            WHERE speciesName = %s
        '''
        try:
            self.__cursor.execute(query, (speciesName,))
            row = self.__cursor.fetchone()
            return row[0] if row else None
        except Error as error:
            print(f'Read failed: {error}')
            return None


    # CREATE, UPDATE, DELETE
    # Each returns -1 if DB error occurs
    def add_pokedex_entry(self, trainerID, speciesID, status):
        query = '''
        INSERT INTO PokedexEntries (trainerID, speciesID, status)
            VALUES (%s, %s, %s)
        '''
        try:
            self.__cursor.execute(query, (trainerID, speciesID, status))
            self._commit()
            return self.__cursor.rowcount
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
        # Checks if entry exists
        check_query = '''
            SELECT status FROM PokedexEntries
            WHERE trainerID = %s
            AND speciesID = %s
        '''

        update_query = '''
        UPDATE PokedexEntries
            SET status = %s
            WHERE trainerID = %s
            AND speciesID = %s
        '''
        try:
            self.__cursor.execute(check_query, (trainerID, speciesID))
            existing_entry = self.__cursor.fetchone()
            # No matching entry found
            if existing_entry is None:
                return 0
            # Status is already set to parameter
            if existing_entry[0] == status:
                return 2

            # If entry found and status is different, update status
            self.__cursor.execute(update_query, (status, trainerID, speciesID))
            self._commit()
            return self.__cursor.rowcount
        
        except Error as error:
            self._rollback()
            print(f'Update failed: {error}')
            return -1



    def delete_pokedex_entry(self, trainerID, speciesID):
        query = '''
        DELETE FROM PokedexEntries
        WHERE trainerID = %s
        AND speciesID = %s
        '''
        try:
            self.__cursor.execute(query, (trainerID, speciesID))
            results = self.__cursor.rowcount
            self._commit()
            return results
        except Error as error:
            self._rollback()
            print(f'Delete failed: {error}')
            return -1

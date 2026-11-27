-- CS340 Project Step 4 Draft
-- Group 47: Bailey Delker, Josh Paredez
-- Bill's PC Storage Network

-- Citations:
-- All work in this project is our own original work and ideas, no AI was used.

-- ---------- RESET ----------

-- Drop and recreate all tables with the sample data
-- Method: reset_database
CALL reset_database();

-- ---------- READ ----------

-- All trainer names and hometowns
-- Method: get_all_trainers
-- OUTPUT: trainerName, hometown
CALL get_all_trainers();

-- All boxes with the owner's trainer name and how many Pokemon each holds
-- Method: get_all_boxes
-- OUTPUT: trainerName, boxNumber, pokemonCount
CALL get_all_boxes();

-- All species names and types
-- Method: get_all_species
-- OUTPUT: speciesName, primaryType, secondaryType
CALL get_all_species();

-- All Pokemon with nickname, trainer, level, box slot and species types
-- Method: get_all_pokemon
-- OUTPUT: speciesName, nickname, trainerName, level, slotNumber, primaryType, secondaryType
CALL get_all_pokemon();

-- All Pokedex entries, by trainer ('byt') or by species ('bys')
-- Method: get_all_pokedex_entries
CALL get_all_pokedex_entries('byt');
CALL get_all_pokedex_entries('bys');

-- Entries per trainer ('byt') or trainers per species ('bys')
-- Method: get_pokedex_count_by_trainer
CALL get_pokedex_count_by_trainer('byt');
CALL get_pokedex_count_by_trainer('bys');

-- Look up IDs by name
-- Methods: get_trainer_id, get_species_id
-- Placeholders filled in by the Python driver: @trainerName, @speciesName
CALL get_trainer_id(@trainerName);
CALL get_species_id(@speciesName);

-- ---------- CREATE, UPDATE, DELETE ----------

-- Create a Pokedex entry
-- Method: add_pokedex_entry
-- Placeholders filled in by the Python driver: @trainerID, @speciesID, @status
-- @result: 1 = inserted, -1 = database error (for example a duplicate entry)
CALL add_pokedex_entry(@trainerID, @speciesID, @status, @result);

-- Update a Pokedex entry's status
-- Method: update_pokedex_entry
-- Placeholders filled in by the Python driver: @trainerID, @speciesID, @status
-- @result: 1 = updated, 0 = no such entry, 2 = already has that status, -1 = database error
CALL update_pokedex_entry(@trainerID, @speciesID, @status, @result);

-- Delete a Pokedex entry and that trainer's Pokemon of that species
-- Method: delete_pokedex_entry
-- Placeholders filled in by the Python driver: @trainerID, @speciesID
-- @result: number of entries deleted (1 or 0), -1 = database error
CALL delete_pokedex_entry(@trainerID, @speciesID, @result);

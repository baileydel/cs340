-- CS340 Project Step 3 Final
-- Group 47: Bailey Delker, Josh Paredez
-- Bill's PC Storage Network

-- Citations:
-- This DML.sql was done by Bailey
-- All work in this project is our own original work and ideas, no AI was used.

-- Lists all Trainers' names and hometowns
-- METHOD: get_all_trainers()
-- OUTPUT: trainerName, hometown
SELECT trainerName, hometown FROM Trainers;

-- Lists all boxes with the owner's trainer name.
-- METHOD: get_all_boxes()
-- OUTPUT: trainerName, boxNumber, pokemonCount
SELECT Trainers.trainerName, Boxes.boxNumber, COUNT(Pokemon.pokemonID) AS pokemonCount FROM Trainers
INNER JOIN Boxes ON Boxes.trainerID = Trainers.trainerID
LEFT JOIN Pokemon ON Pokemon.boxID = Boxes.boxID
GROUP BY Trainers.trainerID, Boxes.boxID
ORDER BY Trainers.trainerName ASC, Boxes.boxNumber ASC;

-- Lists all Pokemon
-- METHOD: get_all_pokemon()
-- OUTPUT: speciesName, nickname, trainerName, level, slotNumber, primaryType, secondaryType
-- ORDER: trainerName ASC, speciesName ASC, pokemonID ASC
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

-- Lists all Species names and types
-- METHOD: get_all_species()
-- OUTPUT: speciesName, primaryType, secondaryType
-- ORDER: speciesName ASC
SELECT speciesName, primaryType, secondaryType 
FROM Species
ORDER BY speciesName ASC;

-- Lists Pokedex Entries with Trainer and Species names
-- METHOD: get_all_pokedex_entries('byt')
-- OUTPUT: trainer, species, status, ordered by trainer
SELECT Trainers.trainerName, Species.speciesName, PokedexEntries.status 
FROM PokedexEntries
INNER JOIN Trainers on Trainers.trainerID = PokedexEntries.trainerID
INNER JOIN Species on Species.speciesID = PokedexEntries.speciesID
ORDER BY Trainers.trainerName ASC, Species.speciesName ASC;

-- Lists Pokedex Entries with Trainer and Species names
-- METHOD: get_all_pokedex_entries('bys')
-- OUTPUT: species, trainer, status, ordered by species
SELECT Species.speciesName, Trainers.trainerName, PokedexEntries.status 
FROM PokedexEntries
INNER JOIN Trainers on Trainers.trainerID = PokedexEntries.trainerID
INNER JOIN Species on Species.speciesID = PokedexEntries.speciesID
ORDER BY Species.speciesName ASC, Trainers.trainerName ASC;

-- Lists Number of species seen/caught per trainer
-- METHOD: get_pokedex_count_by_trainer('byt')
-- OUTPUT: trainerName, caught/seen
SELECT Trainers.trainerName, COUNT(PokedexEntries.speciesID) as 'total_entries' 
FROM Trainers
LEFT JOIN PokedexEntries ON PokedexEntries.trainerID = Trainers.trainerID
GROUP BY Trainers.trainerID;

-- Lists Number of trainers who have seen/caught per species
-- METHOD: get_pokedex_count_by_trainer('bys')
-- OUTPUT: speciesName, caught/seen
SELECT Species.speciesName, COUNT(PokedexEntries.trainerID) as 'total_entries' 
FROM Species
LEFT JOIN PokedexEntries ON PokedexEntries.speciesID = Species.speciesID
GROUP BY Species.speciesID;

-- Looks up a Trainer's ID by name
-- METHOD: get_trainer_id()
-- Place holder value that is filled in by Python driver: @trainerName
SELECT trainerID FROM Trainers
    WHERE trainerName = @trainerName;

-- Looks up a Species' ID by name
-- METHOD: get_species_id()
-- Place holder value that is filled in by Python driver: @speciesName
SELECT speciesID FROM Species
    WHERE speciesName = @speciesName;

-- Creates a new PokedexEntry
-- Method: add_pokedex_entry
-- Place holder values that are filled in by Python driver: @trainerID, @speciesID, @status
INSERT INTO PokedexEntries (trainerID, speciesID, status)
    VALUES (@trainerID, @speciesID, @status);

-- Updates a PokedexEntry
-- Checks whether the entry exists and whether its status
-- already matches before attempting the UPDATE query. 
-- Method: update_pokedex_entry
-- Place holder values that are filled in by Python driver: @trainerID, @speciesID, @status
SELECT status FROM PokedexEntries
    WHERE trainerID = @trainerID
    AND speciesID = @speciesID;

UPDATE PokedexEntries
    SET status = @status
    WHERE trainerID = @trainerID
    AND speciesID = @speciesID;

-- Deletes a PokedexEntry
-- Method: delete_pokedex_entry
-- Place holder values that are filled in by Python driver: @trainerID, @speciesID
DELETE FROM PokedexEntries
    WHERE trainerID = @trainerID
    AND speciesID = @speciesID;
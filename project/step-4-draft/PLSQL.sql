-- CS340 Project Step 4 Draft
-- Group 47: Bailey Delker, Josh Paredez
-- Bill's PC Storage Network

-- Citations:
-- All work in this project is our own original work and ideas, no AI was used.

DELIMITER //

-- Stored procedure for add_pokedex_entry()
DROP PROCEDURE IF EXISTS add_pokedex_entry//

CREATE PROCEDURE add_pokedex_entry(
    IN p_trainerID INT,
    IN p_speciesID INT,
    IN p_status VARCHAR(10),
    OUT p_result INT
)
BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN 
        ROLLBACK;
        SET p_result = -1;
    END;

    START TRANSACTION;

    INSERT INTO PokedexEntries (trainerID, speciesID, status)
    VALUES (p_trainerID, p_speciesID, p_status); 
    SET p_result = ROW_COUNT();

    COMMIT; 

END//


-- Stored procedure for update
DROP PROCEDURE IF EXISTS update_pokedex_entry//

CREATE PROCEDURE update_pokedex_entry(
    IN p_trainerID INT,
    IN p_speciesID INT,
    IN p_status VARCHAR(10),
    OUT p_result INT
)
BEGIN
    DECLARE v_existing_status VARCHAR(10);
    DECLARE v_not_found BOOLEAN DEFAULT FALSE;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_not_found = TRUE;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN 
        ROLLBACK;
        SET p_result = -1;
    END;

    START TRANSACTION;

    -- Check if entry exists
    SELECT status INTO v_existing_status
    FROM PokedexEntries
    WHERE trainerID = p_trainerID
    AND speciesID = p_speciesID;

    -- Entry doesn't exist
    IF v_not_found THEN
        SET p_result = 0;       
    -- Entry already has requested status
    ELSEIF v_existing_status = p_status THEN
        SET p_result = 2;
    ELSE
        -- Update existing entry
        UPDATE PokedexEntries
        SET status = p_status
        WHERE trainerID = p_trainerID
        AND speciesID = p_speciesID;

        SET p_result = ROW_COUNT();
    END IF;

    COMMIT; 

END//

-- Stored procedure to delete pokedex entry()
DROP PROCEDURE IF EXISTS delete_pokedex_entry//

CREATE PROCEDURE delete_pokedex_entry(
    IN p_trainerID INT,
    IN p_speciesID INT,
    OUT p_result INT
)
BEGIN 
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK; 
        SET p_result = -1;
    END;

    START TRANSACTION;

    -- Delete Pokemon associated with entry
    DELETE Pokemon FROM Pokemon
    INNER JOIN Boxes ON Boxes.boxID = Pokemon.boxID
    WHERE Boxes.trainerID = p_trainerID
    AND Pokemon.speciesID = p_speciesID;

    -- Delete Pokedex entry
    DELETE FROM PokedexEntries
    WHERE trainerID = p_trainerID
    AND speciesID = p_speciesID;

    SET p_result = ROW_COUNT();

    COMMIT;

END//


-- ---------- READ: SELECT queries converted to stored procedures ----------
-- Called by main.py through cursor.callproc()

-- Get all Trainer names and hometowns
-- OUTPUT: trainerName, hometown
DROP PROCEDURE IF EXISTS get_all_trainers //
CREATE PROCEDURE get_all_trainers()
BEGIN
    SELECT trainerName, hometown FROM Trainers;
END //

-- Get all boxes with the owner's trainer name.
-- OUTPUT: trainerName, boxNumber, pokemonCount
DROP PROCEDURE IF EXISTS get_all_boxes //
CREATE PROCEDURE get_all_boxes()
BEGIN
    SELECT 
        Trainers.trainerName, 
        Boxes.boxNumber, 
        COUNT(Pokemon.pokemonID) AS pokemonCount 
    FROM Trainers
    INNER JOIN Boxes 
        ON Boxes.trainerID = Trainers.trainerID
    LEFT JOIN Pokemon 
        ON Pokemon.boxID = Boxes.boxID
    GROUP BY 
        Trainers.trainerID, 
        Boxes.boxID
    ORDER BY 
        Trainers.trainerName ASC, 
        Boxes.boxNumber ASC;
END //

-- Get all species names and types
-- OUTPUT: speciesName, primaryType, secondaryType
-- ORDER: speciesName ASC
DROP PROCEDURE IF EXISTS get_all_species //
CREATE PROCEDURE get_all_species()
BEGIN
    SELECT
        speciesName, 
        primaryType, 
        secondaryType 
    FROM Species
    ORDER BY speciesName ASC;
END //

-- Get all Pokemon
-- OUTPUT: speciesName, nickname, trainerName, level, slotNumber, primaryType, secondaryType
-- ORDER: trainerName ASC, speciesName ASC, pokemonID ASC
DROP PROCEDURE IF EXISTS get_all_pokemon //
CREATE PROCEDURE get_all_pokemon()
BEGIN
    SELECT 
        Species.speciesName, 
        Pokemon.nickname,
        Trainers.trainerName, 
        Pokemon.level, 
        Pokemon.slotNumber,
        Species.primaryType, 
        Species.secondaryType 
    FROM Pokemon
    INNER JOIN Species 
        ON Species.speciesID = Pokemon.speciesID
    INNER JOIN Boxes 
        ON Boxes.boxID = Pokemon.boxID
    INNER JOIN Trainers 
        ON Trainers.trainerID = Boxes.trainerID
    ORDER BY
        Trainers.trainerName ASC,
        Species.speciesName ASC,
        Pokemon.pokemonID ASC;

END // 

-- Get all Pokedex Entries with Trainer and Species names
DROP PROCEDURE IF EXISTS get_all_pokedex_entries //
CREATE PROCEDURE get_all_pokedex_entries(
    IN p_mode VARCHAR(3)
)
BEGIN
    IF p_mode = 'byt' THEN
    -- OUTPUT: trainer, species, status, ordered by trainer
        SELECT 
            Trainers.trainerName, 
            Species.speciesName, 
            PokedexEntries.status 
        FROM PokedexEntries
        INNER JOIN Trainers 
            ON Trainers.trainerID = PokedexEntries.trainerID
        INNER JOIN Species 
            ON Species.speciesID = PokedexEntries.speciesID
        ORDER BY 
            Trainers.trainerName ASC, 
            Species.speciesName ASC;

    ELSEIF p_mode = 'bys' THEN
    -- OUTPUT: species, trainer, status, ordered by species
        SELECT 
            Species.speciesName, 
            Trainers.trainerName, 
            PokedexEntries.status 
        FROM PokedexEntries
        INNER JOIN Trainers 
            ON Trainers.trainerID = PokedexEntries.trainerID
        INNER JOIN Species 
            ON Species.speciesID = PokedexEntries.speciesID
        ORDER BY 
            Species.speciesName ASC, 
            Trainers.trainerName ASC;

    ELSE
    -- Invalid mode selected
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Invalid mode. Please use byt or bys.';
    END IF;
END //

-- Lists Number of species seen/caught per trainer
DROP PROCEDURE IF EXISTS get_pokedex_count_by_trainer //
CREATE PROCEDURE get_pokedex_count_by_trainer(
    IN p_mode VARCHAR(3)
)
BEGIN
    IF p_mode = 'byt' THEN
    -- OUTPUT: trainerName, total_entries
        SELECT 
            Trainers.trainerName, 
            COUNT(PokedexEntries.speciesID) as 'total_entries' 
        FROM Trainers
        LEFT JOIN PokedexEntries 
            ON PokedexEntries.trainerID = Trainers.trainerID
        GROUP BY Trainers.trainerID;

    ELSEIF p_mode = 'bys' THEN
    -- OUTPUT: speciesName, caught/seen
        SELECT 
            Species.speciesName, 
            COUNT(PokedexEntries.trainerID) as 'total_entries' 
        FROM Species
        LEFT JOIN PokedexEntries 
            ON PokedexEntries.speciesID = Species.speciesID
        GROUP BY Species.speciesID;

    ELSE
    -- Invalid mode selected
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid mode. Please use byt or bys.';
    END IF;
END //

-- Get Trainer's ID by name
DROP PROCEDURE IF EXISTS get_trainer_id //
CREATE PROCEDURE get_trainer_id(
    IN p_trainerName VARCHAR(50)
)
BEGIN
    SELECT trainerID 
    FROM Trainers
    WHERE trainerName = p_trainerName;

END //

-- Get Species' ID by name
DROP PROCEDURE IF EXISTS get_species_id //
CREATE PROCEDURE get_species_id(
    IN p_speciesName VARCHAR(15)
)
BEGIN
    SELECT speciesID 
    FROM Species
    WHERE speciesName = p_speciesName;

END //

DELIMITER ;
-- CS340 Project Step 4 Draft
-- Group 47: Bailey Delker, Josh Paredez
-- Bill's PC Storage Network

-- Citations:
-- All work in this project is our own original work and ideas, no AI was used.

-- Stored procedure to reset all values to sample data
DELIMITER // 

DROP PROCEDURE IF EXISTS reset_database//
CREATE PROCEDURE reset_database()
BEGIN 

    -- Drop existing tables
    SET FOREIGN_KEY_CHECKS = 0;

    SET @sql = 'DROP TABLE IF EXISTS PokedexEntries';
    PREPARE stmt FROM @sql;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;

    SET @sql = 'DROP TABLE IF EXISTS Pokemon';
    PREPARE stmt FROM @sql;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;

    SET @sql = 'DROP TABLE IF EXISTS Species';
    PREPARE stmt FROM @sql;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;

    SET @sql = 'DROP TABLE IF EXISTS Boxes';
    PREPARE stmt FROM @sql;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;

    SET @sql = 'DROP TABLE IF EXISTS Trainers';
    PREPARE stmt FROM @sql;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;

    SET FOREIGN_KEY_CHECKS = 1;

    -- Recreate tables
    SET @sql = '
        CREATE TABLE Trainers (
        trainerID INT NOT NULL AUTO_INCREMENT,
        trainerName VARCHAR(50) NOT NULL,
        hometown VARCHAR(50) DEFAULT NULL,
        PRIMARY KEY (trainerID),
        UNIQUE INDEX trainerID_UNIQUE (trainerID),
        UNIQUE INDEX trainerName_UNIQUE (trainerName)
    ) ENGINE = InnoDB
    ';
    PREPARE stmt FROM @sql;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;

    SET @sql = '
        CREATE TABLE Boxes (
        boxID INT NOT NULL AUTO_INCREMENT,
        trainerID INT NOT NULL,
        boxNumber TINYINT NOT NULL,
        PRIMARY KEY (boxID),
        UNIQUE INDEX boxID_UNIQUE (boxID),
        UNIQUE INDEX unique_trainer_box (trainerID, boxNumber),
        INDEX fk_Boxes_Trainers1_idx (trainerID),
        FOREIGN KEY (trainerID) REFERENCES Trainers(trainerID)
            ON DELETE CASCADE ON UPDATE CASCADE,
        CHECK (boxNumber BETWEEN 1 AND 10)
    ) ENGINE = InnoDB
    ';
    PREPARE stmt FROM @sql;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;

    SET @sql = '
        CREATE TABLE Species (
        speciesID INT NOT NULL AUTO_INCREMENT,
        speciesName VARCHAR(15) NOT NULL,
        primaryType VARCHAR(15) NOT NULL,
        secondaryType VARCHAR(15) DEFAULT NULL,
        PRIMARY KEY (speciesID),
        UNIQUE INDEX speciesID_UNIQUE (speciesID),
        UNIQUE INDEX speciesName_UNIQUE (speciesName)
    ) ENGINE = InnoDB
    ';
    PREPARE stmt FROM @sql;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;

    SET @sql = '
        CREATE TABLE Pokemon (
        pokemonID INT NOT NULL AUTO_INCREMENT,
        boxID INT NOT NULL,
        speciesID INT NOT NULL,
        nickname VARCHAR(15) DEFAULT NULL,
        level TINYINT NOT NULL DEFAULT 1,
        slotNumber TINYINT NOT NULL,
        PRIMARY KEY (pokemonID),
        UNIQUE INDEX pokemonID_UNIQUE (pokemonID),
        UNIQUE INDEX unique_box_slot (boxID, slotNumber),
        INDEX fk_Pokemon_Boxes1_idx (boxID),
        INDEX fk_Pokemon_Species1_idx (speciesID),
        FOREIGN KEY (boxID) REFERENCES Boxes(boxID)
            ON DELETE CASCADE ON UPDATE CASCADE,
        FOREIGN KEY (speciesID) REFERENCES Species(speciesID)
            ON DELETE RESTRICT ON UPDATE CASCADE,
        CHECK (level BETWEEN 1 AND 100),
        CHECK (slotNumber BETWEEN 1 AND 30)
    ) ENGINE = InnoDB
    ';
    PREPARE stmt FROM @sql;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;

    SET @sql = '
        CREATE TABLE PokedexEntries (
        pokedexID INT NOT NULL AUTO_INCREMENT,
        trainerID INT NOT NULL,
        speciesID INT NOT NULL,
        status VARCHAR(10) NOT NULL,
        PRIMARY KEY (pokedexID),
        UNIQUE INDEX pokedexID_UNIQUE (pokedexID),
        UNIQUE INDEX unique_trainer_species (trainerID, speciesID),
        INDEX fk_Trainers_has_Species_Species1_idx (speciesID),
        INDEX fk_Trainers_has_Species_Trainers1_idx (trainerID),
        FOREIGN KEY (trainerID) REFERENCES Trainers(trainerID)
            ON DELETE CASCADE ON UPDATE CASCADE,
        FOREIGN KEY (speciesID) REFERENCES Species(speciesID)
            ON DELETE CASCADE ON UPDATE CASCADE,
        CHECK (status IN (''seen'', ''caught''))
    ) ENGINE = InnoDB
    ';
    PREPARE stmt FROM @sql;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;

    -- Restore sample data to Trainers
    INSERT INTO Trainers (trainerName, hometown) VALUES
        ('Ash', 'Pallet Town'),
        ('Misty', 'Cerulean City'),
        ('Brock', 'Pewter City'),
        ('Gary', 'Pallet Town');

    -- Get trainerIDs
    SELECT trainerID INTO @ash
    FROM Trainers WHERE trainerName = 'Ash'; 

    SELECT trainerID INTO @misty
    FROM Trainers WHERE trainerName = 'Misty'; 

    SELECT trainerID INTO @brock
    FROM Trainers WHERE trainerName = 'Brock'; 

    SELECT trainerID INTO @gary
    FROM Trainers WHERE trainerName = 'Gary';

    -- Restore sample data to Boxes
    INSERT INTO Boxes (trainerID, boxNumber) VALUES
        (@ash, 1),
        (@ash, 2),
        (@misty, 1),
        (@brock, 1),
        (@gary, 1);

    -- Get box IDs
    SELECT boxID INTO @ash_box_1
    FROM Boxes
    WHERE trainerID = @ash AND boxNumber = 1;

    SELECT boxID INTO @misty_box_1
    FROM Boxes
    WHERE trainerID = @misty AND boxNumber = 1;

    SELECT boxID INTO @brock_box_1
    FROM Boxes
    WHERE trainerID = @brock AND boxNumber = 1;

    SELECT boxID INTO @gary_box_1
    FROM Boxes
    WHERE trainerID = @gary AND boxNumber = 1;

    -- Restore sample Species entries
    INSERT INTO Species (speciesName, primaryType, secondaryType) VALUES
        ('Pikachu', 'Electric', NULL),
        ('Starmie', 'Water', 'Psychic'),
        ('Onix', 'Rock', 'Ground'),
        ('Bulbasaur', 'Grass', 'Poison'),
        ('Eevee', 'Normal', NULL);

    -- Get Species IDs
    SELECT speciesID INTO @pikachu
    FROM Species WHERE speciesName = 'Pikachu';

    SELECT speciesID INTO @starmie
    FROM Species WHERE speciesName = 'Starmie';

    SELECT speciesID INTO @onix
    FROM Species WHERE speciesName = 'Onix';

    SELECT speciesID INTO @bulbasaur
    FROM Species WHERE speciesName = 'Bulbasaur';

    SELECT speciesID INTO @eevee
    FROM Species WHERE speciesName = 'Eevee';

    -- Restore sample data to Pokemon table
    INSERT INTO Pokemon (boxID, speciesID, nickname, level, slotNumber) VALUES
        (@ash_box_1, @pikachu, NULL, 25, 1),
        (@ash_box_1, @bulbasaur, NULL, 18, 2),
        (@misty_box_1, @starmie, NULL, 21, 1),
        (@brock_box_1, @onix, 'Bedrock', 14, 1),
        (@gary_box_1, @eevee, NULL, 20, 1);

    -- Restore sample data to PokedexEntries
    INSERT INTO PokedexEntries (trainerID, speciesID, status) VALUES
        (@ash, @pikachu, 'caught'),
        (@ash, @bulbasaur, 'caught'),
        (@misty, @starmie, 'caught'),
        (@misty, @pikachu, 'seen'),
        (@brock, @onix, 'caught'),
        (@gary, @eevee, 'caught');

END// 

DELIMITER ;

CALL reset_database();
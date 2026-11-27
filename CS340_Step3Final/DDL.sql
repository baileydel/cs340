-- CS340 Project Step 3 Final
-- Group 47: Bailey Delker, Josh Paredez
-- Bill's PC Storage Network

-- Citations:
-- This DDL.sql was done by Bailey
-- All work in this project is our own original work and ideas, no AI was used.

SET FOREIGN_KEY_CHECKS = 0;
SET AUTOCOMMIT = 0;

DROP TABLE IF EXISTS PokedexEntries;
DROP TABLE IF EXISTS Pokemon;
DROP TABLE IF EXISTS Species;
DROP TABLE IF EXISTS Boxes;
DROP TABLE IF EXISTS Trainers;

-- Trainers
CREATE TABLE Trainers (
    trainerID INT NOT NULL AUTO_INCREMENT,
    trainerName VARCHAR(50) NOT NULL,
    hometown VARCHAR(50) DEFAULT NULL,
    PRIMARY KEY (trainerID),
    UNIQUE INDEX trainerID_UNIQUE (trainerID),
    UNIQUE INDEX trainerName_UNIQUE (trainerName)
) ENGINE = InnoDB;

INSERT INTO Trainers (trainerName, hometown) VALUES
    ('Ash', 'Pallet Town'),
    ('Misty', 'Cerulean City'),
    ('Brock', 'Pewter City'),
    ('Gary', 'Pallet Town');

-- save trainerID's as variables
SET @ash   = (SELECT trainerID FROM Trainers WHERE trainerName = 'Ash');
SET @misty = (SELECT trainerID FROM Trainers WHERE trainerName = 'Misty');
SET @brock = (SELECT trainerID FROM Trainers WHERE trainerName = 'Brock');
SET @gary  = (SELECT trainerID FROM Trainers WHERE trainerName = 'Gary');

-- Boxes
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
) ENGINE = InnoDB;

INSERT INTO Boxes (trainerID, boxNumber) VALUES
    (@ash, 1),
    (@ash, 2),
    (@misty, 1),
    (@brock, 1),
    (@gary, 1);

SET @ash_box_1   = (SELECT boxID FROM Boxes WHERE trainerID = @ash   AND boxNumber = 1);
SET @misty_box_1 = (SELECT boxID FROM Boxes WHERE trainerID = @misty AND boxNumber = 1);
SET @brock_box_1 = (SELECT boxID FROM Boxes WHERE trainerID = @brock AND boxNumber = 1);
SET @gary_box_1  = (SELECT boxID FROM Boxes WHERE trainerID = @gary  AND boxNumber = 1);

-- Species
CREATE TABLE Species (
    speciesID INT NOT NULL AUTO_INCREMENT,
    speciesName VARCHAR(15) NOT NULL,
    primaryType VARCHAR(15) NOT NULL,
    secondaryType VARCHAR(15) DEFAULT NULL,
    PRIMARY KEY (speciesID),
    UNIQUE INDEX speciesID_UNIQUE (speciesID),
    UNIQUE INDEX speciesName_UNIQUE (speciesName)
) ENGINE = InnoDB;

INSERT INTO Species (speciesName, primaryType, secondaryType) VALUES
    ('Pikachu', 'Electric', NULL),
    ('Starmie', 'Water', 'Psychic'),
    ('Onix', 'Rock', 'Ground'),
    ('Bulbasaur', 'Grass', 'Poison'),
    ('Eevee', 'Normal', NULL);

SET @pikachu   = (SELECT speciesID FROM Species WHERE speciesName = 'Pikachu');
SET @starmie   = (SELECT speciesID FROM Species WHERE speciesName = 'Starmie');
SET @onix      = (SELECT speciesID FROM Species WHERE speciesName = 'Onix');
SET @bulbasaur = (SELECT speciesID FROM Species WHERE speciesName = 'Bulbasaur');
SET @eevee     = (SELECT speciesID FROM Species WHERE speciesName = 'Eevee');

-- Pokemon (30 slots per box, level 1-100)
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
    -- can't delete a species while pokemon of it are still stored
    FOREIGN KEY (speciesID) REFERENCES Species(speciesID)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CHECK (level BETWEEN 1 AND 100),
    CHECK (slotNumber BETWEEN 1 AND 30)
) ENGINE = InnoDB;

INSERT INTO Pokemon (boxID, speciesID, nickname, level, slotNumber) VALUES
    (@ash_box_1, @pikachu, NULL, 25, 1),
    (@ash_box_1, @bulbasaur, NULL, 18, 2),
    (@misty_box_1, @starmie, NULL, 21, 1),
    (@brock_box_1, @onix, 'Bedrock', 14, 1),
    (@gary_box_1, @eevee, NULL, 20, 1);

-- PokedexEntries (M:M between Trainers and Species)
CREATE TABLE PokedexEntries (
    pokedexID INT NOT NULL AUTO_INCREMENT,
    trainerID INT NOT NULL,
    speciesID INT NOT NULL,
    status VARCHAR(10) NOT NULL,
    PRIMARY KEY (pokedexID),
    UNIQUE INDEX pokedexID_UNIQUE (pokedexID),
    -- a trainer can only have one entry per species
    UNIQUE INDEX unique_trainer_species (trainerID, speciesID),
    INDEX fk_Trainers_has_Species_Species1_idx (speciesID),
    INDEX fk_Trainers_has_Species_Trainers1_idx (trainerID),
    FOREIGN KEY (trainerID) REFERENCES Trainers(trainerID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (speciesID) REFERENCES Species(speciesID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CHECK (status IN ('seen', 'caught'))
) ENGINE = InnoDB;

INSERT INTO PokedexEntries (trainerID, speciesID, status) VALUES
    (@ash, @pikachu, 'caught'),
    (@ash, @bulbasaur, 'caught'),
    (@misty, @starmie, 'caught'),
    (@misty, @pikachu, 'seen'),
    (@brock, @onix, 'caught'),
    (@gary, @eevee, 'caught');

SET FOREIGN_KEY_CHECKS = 1;
COMMIT;
-- Note: Only use single-line comments in this file.

-- Citation for the following code:
-- Date: 11/9/2026
-- Copied from /OR/ Adapted from /OR/ Based on 
-- All code in query4.sql is original.
-- Source URL: 
-- If AI tools were used:
-- No AI tools were used in query4.sql

-- Leave the following query code untouched
DROP PROCEDURE IF EXISTS sp_insert_person;
DELIMITER //

-- ------- Write your code below this line -----------

CREATE PROCEDURE sp_insert_person(
    IN i_fname VARCHAR(255),
    IN i_lname VARCHAR(255),
    IN i_age INT,
    IN i_homeworld INT,
    IN cert_id INT,
    OUT person_id INT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        -- In case of an error, set the person_id to -99
        SET person_id = -99;
        ROLLBACK;
    END;

    START TRANSACTION;
    
    -- Insert into bsg_people table
    INSERT INTO bsg_people (fname, lname, homeworld, age)
        VALUES (i_fname, i_lname, i_homeworld, i_age);

    -- Get the last inserted id
    SELECT LAST_INSERT_ID() INTO person_id;
    
    -- Insert into bsg_cert_people table
    INSERT INTO bsg_cert_people (cid, pid)
        VALUES (cert_id, person_id);

    COMMIT;
END //


-- ------- Do not alter query code below this line -----------
DELIMITER ;
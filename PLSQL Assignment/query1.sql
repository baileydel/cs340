-- Note: Only use single-line comments in this file.

-- Citation for the following code:
-- Date: 11/9/2026
-- Copied from /OR/ Adapted from /OR/ Based on 
-- Most of the code in query1.sql is original.
-- Source URL: 
-- If AI tools were used:
-- Claude helped me understand the syntax of how to get the time from a string
--      "How do I convert a string HHMM to an Hour in MYSQL"


-- Leave the following query code untouched
DROP PROCEDURE IF EXISTS sp_query1;
DELIMITER //

-- ------- Write your code below this line -----------
CREATE PROCEDURE sp_query1 (IN timeNow VARCHAR(4), OUT greeting VARCHAR(50))
BEGIN
    DECLARE current_hour INT;
    DECLARE formatted_time TIME;
    
    -- Validate input format
    IF LENGTH(timeNow) != 4 OR timeNow NOT REGEXP '^[0-2][0-9][0-5][0-9]$' THEN
        SET greeting = 'Invalid time format. Please use HHMM.';
    ELSE

        SET formatted_time = MAKETIME(LEFT(timeNow, 2), RIGHT(timeNow, 2), 0);
        SET current_hour = HOUR(formatted_time);

        IF current_hour > 23 THEN
            SET greeting = 'Invalid time format. Please use HHMM.';

        ELSEIF current_hour < 6 THEN
            SET greeting = 'My it''s late, shouldn''t you be in bed?';
        ELSEIF current_hour < 12 THEN
            SET greeting = 'Good morning';
        ELSEIF current_hour < 17 THEN
            SET greeting = 'Good afternoon';
        ELSE
            SET greeting = 'Good evening';
        END IF;
    END IF;
END //
-- ------- Do not alter query code below this line -----------
DELIMITER ;
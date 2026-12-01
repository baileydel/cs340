-- Note: Only use single-line comments in this file.

-- Citation for the following code:
-- Date: 11/9/2026
-- Copied from /OR/ Adapted from /OR/ Based on 
-- All code in query9.sql is original.
-- Source URL: 
-- If AI tools were used:
-- No AI tools were used in query9.sql


-- Leave the following query code untouched
DROP TRIGGER IF EXISTS trigger_after_cert_person_inserted;
DELIMITER //

-- ------- Write your code below this line -----------
CREATE TRIGGER trigger_after_cert_person_inserted AFTER
    INSERT ON bsg_cert_people FOR EACH ROW

    BEGIN
        CALL sp_update_cert_count_totals();
    END//
-- ------- Do not alter query code below this line -----------
DELIMITER ;
-- Note: Only use single-line comments in this file.

-- Citation for the following code:
-- Date: 11/9/2026
-- Copied from /OR/ Adapted from /OR/ Based on 
-- All code in query8.sql is original.
-- Source URL: 
-- If AI tools were used:
-- No AI tools were used in query8.sql


-- Leave the following query code untouched
DROP PROCEDURE IF EXISTS sp_update_cert_count_totals;
DELIMITER //

-- ------- Write your code below this line -----------
CREATE PROCEDURE sp_update_cert_count_totals()
BEGIN
    UPDATE bsg_cert
    SET cert_total = (SELECT COUNT(*) FROM bsg_cert_people
    WHERE bsg_cert_people.cid = bsg_cert.id);
END //


-- ------- Do not alter query code below this line -----------
DELIMITER ;
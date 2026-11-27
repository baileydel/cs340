-- Note: Only use single-line comments in this file.

-- Citation for the following code:
-- Date: 11/9/2026
-- Copied from /OR/ Adapted from /OR/ Based on 
-- All code in query3.sql is original.
-- Source URL: 
-- If AI tools were used:
-- No AI tools were used in query3.sql

-- Leave the following query code untouched
Drop TABLE IF EXISTS diag_function_cert_use;
CREATE TABLE diag_function_cert_use (
    used INT DEFAULT 0
);

INSERT INTO diag_function_cert_use (used) VALUES (0)
ON DUPLICATE KEY UPDATE used = used;

DELIMITER //
DROP FUNCTION  IF EXISTS func_cert_count;

-- ------- Write your code below this line -----------
CREATE FUNCTION func_cert_count(cert_title VARCHAR(255)) 
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE cert_count INT;
    SET @id = (SELECT id FROM bsg_cert WHERE title = cert_title);

    -- SELECT query to get the certificate count
    SET cert_count = (SELECT COUNT(*) FROM bsg_cert_people WHERE cid = @id);

    -- Increment the used attribute
    UPDATE diag_function_cert_use SET used = used + 1;
    RETURN cert_count;
END //


-- ------- Do not alter query code below this line -----------
DELIMITER ;
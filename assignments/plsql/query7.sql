-- Note: Only use single-line comments in this file.

-- Citation for the following code:
-- Date: 11/9/2026
-- Copied from /OR/ Adapted from /OR/ Based on 
-- All code in query7.sql is original.
-- Source URL: 
-- If AI tools were used:
-- No AI tools were used in query7.sql


-- Leave the following query code untouched
DROP PROCEDURE  IF EXISTS sp_modify_cert_table;
DELIMITER //

-- ------- Write your code below this line -----------
CREATE PROCEDURE sp_modify_cert_table()
BEGIN
    -- Add the new column cert_total to bsg_cert table
    ALTER TABLE bsg_cert ADD cert_total INT DEFAULT 0;
    
END //


-- ------- Do not alter query code below this line -----------
DELIMITER ;

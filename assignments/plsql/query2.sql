-- Note: Only use single-line comments in this file.

-- Citation for the following code:
-- Date: 11/9/2026
-- Copied from /OR/ Adapted from /OR/ Based on 
-- All code in query2.sql is original.
-- Source URL: 
-- If AI tools were used:
-- No AI tools were used in query2.sql


-- Leave the following query code untouched
DROP VIEW IF EXISTS v_cert_people;

-- ------- Write your code below this line -----------
CREATE VIEW v_cert_people AS
SELECT 
    bsg_cert.title, bsg_people.fname, bsg_people.lname, bsg_planets.name AS 'planet_name'
FROM 
    bsg_people
JOIN 
    bsg_cert_people ON bsg_cert_people.pid = bsg_people.id
JOIN 
   bsg_cert ON bsg_cert.id = bsg_cert_people.cid
LEFT JOIN 
    bsg_planets ON bsg_planets.id = bsg_people.homeworld
ORDER BY 
    fname ASC;


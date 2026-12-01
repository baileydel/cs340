--
-- Join people fname, lname with certs through bsg_cert_people.
-- If mode is by person (byp): output columns are (*fname, lname, cert).
-- If mode is by cert (byc): output columns are (cert*, fname, lname).
-- Default is byc. *Orderby.
-- 

SYSTEM cls;


-- If mode is by person (byp): output columns are (*fname, lname, cert).
SELECT bsg_people.fname, bsg_people.lname, bsg_cert.title FROM bsg_people
INNER JOIN bsg_cert_people ON bsg_cert_people.pid = bsg_people.id
INNER JOIN bsg_cert ON bsg_cert.id = bsg_cert_people.cid
ORDER BY bsg_people.fname;

-- If mode is by cert (byc): output columns are (cert*, fname, lname).
SELECT bsg_cert.title, bsg_people.fname, bsg_people.lname FROM bsg_people
INNER JOIN bsg_cert_people ON bsg_cert_people.pid = bsg_people.id
INNER JOIN bsg_cert ON bsg_cert.id = bsg_cert_people.cid
ORDER BY bsg_people.fname;

-- Count certifications grouped by person (byp) -output *fname, lname, count
SELECT bsg_people.fname, bsg_people.lname, COUNT(bsg_people.id) AS count FROM bsg_people
LEFT JOIN bsg_cert_people ON bsg_cert_people.pid = bsg_people.id
GROUP BY (bsg_people.id)
ORDER BY bsg_people.id ASC;

-- Count people grouped by certificate (byc) -output *cert, count
SELECT bsg_cert.title, COUNT(bsg_cert_people.pid) AS count FROM bsg_cert
LEFT JOIN bsg_cert_people ON bsg_cert_people.cid = bsg_cert.id
GROUP BY (bsg_cert.id)

-- Insert cert-person pair into bsg_cert_people.
INSERT INTO bsg_cert_people (cid, pid) VALUES (1, 1)



;







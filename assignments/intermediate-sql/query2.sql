INSERT INTO client(first_name, last_name, email)
VALUES 
    ('Sara', 'Smith', 'smiths@hello.com'),
    ('Miguel', 'Cabrera', 'mc@hello.com'),
    ('Bo', 'Chan''g', 'bochang@hello.com');

INSERT INTO employee(first_name, last_name, start_date, email)
VALUES 
    ('Ananya', 'Jaiswal', '2008-04-10', 'ajaiswal@hello.com'),
    ('Michael', 'Fern', '2015-07-19', 'michaelf@hello.com'),
    ('Abdul', 'Rehman', '2018-02-27', 'rehman@hello.com');

SET @sara = (SELECT id FROM client WHERE first_name = 'Sara' AND last_name = 'Smith');
SET @bo = (SELECT id FROM client WHERE first_name = 'Bo' AND last_name = 'Chan''g');
SET @miguel = (SELECT id FROM client WHERE first_name = 'Miguel' AND last_name = 'Cabrera');

INSERT INTO project(cid, title, comments)
VALUES
    (@sara, 'Diamond', 'Should be done by Jan 2019'),
    (@bo, 'Chan''g', 'Ongoing maintenance'),
    (@miguel, 'The Robinson Project', NULL);

SET @ananya = (SELECT id FROM employee WHERE first_name = 'Ananya' AND last_name = 'Jaiswal');
SET @aproject = (SELECT id FROM project WHERE title = 'Chan''g');

SET @michael = (SELECT id FROM employee WHERE first_name = 'Michael' AND last_name = 'Fern');
SET @mproject = (SELECT id FROM project WHERE title = 'The Robinson Project');

SET @abdul = (SELECT id FROM employee WHERE first_name = 'Abdul' AND last_name = 'Rehman');
SET @abproject = (SELECT id FROM project WHERE title = 'Diamond');
    
INSERT INTO works_on(eid, pid, due_date)
VALUES
    (@ananya, @aproject, '2020-11-19'),
    (@michael, @mproject, '2020-12-05'),
    (@abdul, @abproject, '2021-01-01');
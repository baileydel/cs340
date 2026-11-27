-- Write the query to create the 4 tables below.
DROP TABLE IF EXISTS works_on;
DROP TABLE IF EXISTS project;
DROP TABLE IF EXISTS employee;
DROP TABLE IF EXISTS client;

CREATE TABLE client (
    id int(11) NOT NULL AUTO_INCREMENT,
    first_name varchar(255) NOT NULL,
    last_name varchar(255) NOT NULL,
    email varchar(255) NOT NULL,
    CONSTRAINT full_name UNIQUE (first_name, last_name),
    PRIMARY KEY (id)
);

CREATE TABLE employee  (
    id int(11) NOT NULL AUTO_INCREMENT,
    first_name varchar(255) NOT NULL,
    last_name varchar(255) NOT NULL,
    start_date DATE NOT NULL,
    email varchar(255) NOT NULL,
    CONSTRAINT full_name UNIQUE (first_name, last_name),
    PRIMARY KEY (id)
);

CREATE TABLE project (
    id int(11) NOT NULL AUTO_INCREMENT,
    title varchar(255) UNIQUE NOT NULL,
    comments TEXT,
    cid int,
    FOREIGN KEY (cid) REFERENCES client(id),
    PRIMARY KEY (id)
);

CREATE TABLE works_on (
    pid int(11) NOT NULL,
    eid int(11) NOT NULL ,
    due_date DATE NOT NULL,
    FOREIGN KEY (pid) REFERENCES project(id),
    FOREIGN KEY (eid) REFERENCES employee(id),
    PRIMARY KEY (eid, pid)
);
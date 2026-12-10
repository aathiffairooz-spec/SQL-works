CREATE DATABASE test_db;
USE test_db;

CREATE TABLE tutor(
    tutor_id INT,
    tutor_name char(10),
    address VARCHAR(30),
    email VARCHAR(100)
);
DROP TABLE tutor;

CREATE TABLE tutor(
    tutor_id int PRIMARY key,
    tutor_name VARCHAR(10),
    address VARCHAR(30),
    email VARCHAR(100)
);
ALTER TABLE tutor
ADD CONSTRAINT UNIQUE (email);

ALTER TABLE tutor
MODIFY tutor_name VARCHAR(50);

ALTER TABLE tutor
RENAME COLUMN address TO addr;

ALTER TABLE tutor
ADD COLUMN gender CHAR(1) AFTER addr,
ADD COLUMN phone VARCHAR(10);




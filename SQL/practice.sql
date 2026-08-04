--Create DB
CREATE DATABASE first_database;

--Drop / Delete DB
DROP DATABASE second_database;

--Create Table
CREATE TABLE first_table ();
CREATE TABLE second_table ();

CREATE TABLE characters ();
CREATE TABLE more_info ();

--Drop / Delete Table
DROP TABLE second_table;
DROP TABLE first_table;
   
--Add columns to the table
ALTER TABLE second_table ADD COLUMN first_column INT;
ALTER TABLE second_table ADD COLUMN id INT;
ALTER TABLE second_table ADD COLUMN age INT;
ALTER TABLE second_table ADD COLUMN name VARCHAR(30);
ALTER TABLE characters ADD COLUMN character_id SERIAL;
ALTER TABLE characters ADD COLUMN name VARCHAR(30) NOT NULL;
ALTER TABLE characters ADD COLUMN homeland VARCHAR(60);
ALTER TABLE characters ADD COLUMN favorite_color VARCHAR(30);

--Set PRIMARY KEY to the table
ALTER TABLE characters ADD PRIMARY KEY (name);
ALTER TABLE characters ADD PRIMARY KEY (character_id);

ALTER TABLE more_info ADD COLUMN more_info_id SERIAL;
ALTER TABLE more_info ADD COLUMN birthday DATE;
ALTER TABLE more_info ADD COLUMN height INT;
ALTER TABLE more_info ADD COLUMN weight DECIMAL(4, 1);

--Set PRIMARY KEY to the table
ALTER TABLE more_info ADD PRIMARY KEY (more_info_id);

--Set FOREIGN KEY to the table
--(ALTER TABLE table_name ADD COLUMN column_name DATATYPE REFERENCES referenced_table_name(referenced_column_name);)
ALTER TABLE more_info ADD COLUMN character_id INT REFERENCES characters(character_id);

--Enforce one-to-one relationship between the two tables
ALTER TABLE more_info ADD UNIQUE (character_id);

--Row should not be null
ALTER TABLE more_info ALTER COLUMN character_id SET NOT NULL;

--Drop / delete a constraint from a column of the table
ALTER TABLE characters DROP CONSTRAINT characters_pkey(contraint name);


--Drop / delete column from the table
ALTER TABLE second_table DROP COLUMN age;
ALTER TABLE second_table DROP COLUMN first_column;
ALTER TABLE second_table DROP COLUMN username;
ALTER TABLE second_table DROP COLUMN id;

--Rename / Update column in the table
ALTER TABLE second_table RENAME COLUMN name TO username;

--Insert / add data into the table
INSERT INTO second_table (id, username) VALUES (1, 'Samus');
INSERT INTO second_table (id, username) VALUES (2, 'Mario');
INSERT INTO second_table (id, username) VALUES (3, 'Luigi');

INSERT INTO characters (name, homeland, favorite_color) VALUES ('Mario', 'Mushroom Kingdom', 'Red');
INSERT INTO characters (name, homeland, favorite_color) VALUES ('Peach', 'Mushroom Kingdom', 'Pink');
INSERT INTO characters (name, homeland, favorite_color) VALUES ('Luigi', 'Mushroom Kingdom', 'Green');

INSERT INTO characters (name, homeland, favorite_color) VALUES ('Toadstool', 'Mushroom Kingdom', 'Red'), ('Bowser', 'Mushroom Kingdom', 'Green');
INSERT INTO characters (name, homeland, favorite_color) VALUES ('Daisy', 'Sarasaland', 'Yellow'), ('Yoshi', 'Dinosaur Land', 'Green');

--Add data into the table(more_info) with foreign key
INSERT INTO more_info (birthday, height, weight, character_id) VALUES ('1981-07-09', 155, 64.5, 1);
INSERT INTO more_info (birthday, height, weight, character_id) VALUES ('1983-07-14', 175, 48.8, 2);
INSERT INTO more_info (birthday, height, weight, character_id) VALUES ('1985-10-18', 173, 52.2, 3);
INSERT INTO more_info (birthday, height, weight, character_id) VALUES ('1950-01-10', 66, 35.6, 4);
INSERT INTO more_info (birthday, height, weight, character_id) VALUES ('1990-10-29', 258, 300, 5);
INSERT INTO more_info (birthday, height, weight, character_id) VALUES ('1989-07-31', NULL, NULL 6);
INSERT INTO more_info (birthday, height, weight, character_id) VALUES ('1990-04-13', 162, 59.1 7);

--View data from the table
(SELECT columns FROM table_name);
SELECT * FROM second_table;

SELECT * FROM characters;
SELECT character_id, name FROM characters WHERE name = 'Toad';

SELECT * FROM more_info;


--Drop / Delete the row / data from the table
DELETE FROM second_table WHERE username = 'Luigi';
DELETE FROM second_table WHERE username = 'Mario';
DELETE FROM second_table WHERE username = 'Samus';

--Rename / Update the database
ALTER DATABASE first_database RENAME TO mario_database;

--Update the data of a column in the table
UPDATE characters SET favorite_color = 'Orange' WHERE name = 'Daisy';
UPDATE characters SET favorite_color = 'Blue' WHERE character_id = 4;
UPDATE characters SET favorite_color = 'Yellow' WHERE character_id = 5;
UPDATE characters SET homeland = 'Koopa Kingdom' WHERE character_id = 5;
UPDATE characters SET name = 'Mario' WHERE character_id = 1;

----Sort the rows of the table in on the basis of character_id s
SELECT * FROM characters ORDER BY character_id;
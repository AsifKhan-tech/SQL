--Create DB
CREATE DATABASE first_database;

--Drop / Delete DB
DROP DATABASE second_database;

--Rename / Update the database
ALTER DATABASE first_database RENAME TO mario_database;




-----/// first & second table ///-----
--Create Table
CREATE TABLE first_table ();
CREATE TABLE second_table ();
--Drop / Delete Table
DROP TABLE second_table;
DROP TABLE first_table;
--Add columns to the table
ALTER TABLE second_table ADD COLUMN first_column INT;
ALTER TABLE second_table ADD COLUMN id INT;
ALTER TABLE second_table ADD COLUMN age INT;
ALTER TABLE second_table ADD COLUMN name VARCHAR(30);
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

--Drop / Delete the row / data from the table
DELETE FROM second_table WHERE username = 'Luigi';
DELETE FROM second_table WHERE username = 'Mario';
DELETE FROM second_table WHERE username = 'Samus';

--get data from the table
SELECT * FROM second_table;




--///// characters & more_info tables /////--

--///////////// characters Table in mario_database////////////////--

--create table
CREATE TABLE characters ();

ALTER TABLE characters ADD COLUMN character_id SERIAL;
ALTER TABLE characters ADD COLUMN name VARCHAR(30) NOT NULL;
ALTER TABLE characters ADD COLUMN homeland VARCHAR(60);
ALTER TABLE characters ADD COLUMN favorite_color VARCHAR(30);
--Set PRIMARY KEY to the table
ALTER TABLE characters ADD PRIMARY KEY (name);
--Drop / delete a constraint from a column of the table
ALTER TABLE characters DROP CONSTRAINT characters_pkey(contraint name);
ALTER TABLE characters ADD PRIMARY KEY (character_id);

INSERT INTO characters (name, homeland, favorite_color) VALUES ('Mario', 'Mushroom Kingdom', 'Red');
INSERT INTO characters (name, homeland, favorite_color) VALUES ('Luigi', 'Mushroom Kingdom', 'Green');
INSERT INTO characters (name, homeland, favorite_color) VALUES ('Peach', 'Mushroom Kingdom', 'Pink');

INSERT INTO characters (name, homeland, favorite_color) VALUES ('Toadstool', 'Mushroom Kingdom', 'Red'), ('Bowser', 'Mushroom Kingdom', 'Green');
INSERT INTO characters (name, homeland, favorite_color) VALUES ('Daisy', 'Sarasaland', 'Yellow'), ('Yoshi', 'Dinosaur Land', 'Green');

--Update the data of a column in the table
UPDATE characters SET favorite_color = 'Orange' WHERE name = 'Daisy';
UPDATE characters SET name = 'Toad' WHERE favorite_color = 'Red';

UPDATE characters SET name = 'Mario' WHERE character_id = 1;
UPDATE characters SET favorite_color = 'Blue' WHERE character_id = 4;
UPDATE characters SET favorite_color = 'Yellow' WHERE character_id = 5;
UPDATE characters SET homeland = 'Koopa Kingdom' WHERE character_id = 5;

----Sort the rows of the table in on the basis of character_id 
SELECT * FROM characters ORDER BY character_id;

SELECT * FROM characters;
SELECT character_id FROM characters;
SELECT character_id, name FROM characters;
SELECT character_id, name FROM characters WHERE name = 'Toad';
SELECT character_id, name FROM characters WHERE name = 'Bowser';
SELECT character_id, name FROM characters WHERE name = 'Daisy';
SELECT character_id, name FROM characters WHERE name = 'Yoshi';

--///////////// more_info Table in mario_database ////////////////--

--create table
CREATE TABLE more_info ();
--Add this column in more_info table
ALTER TABLE more_info ADD COLUMN more_info_id SERIAL;
--Make it this column unique & not null setting primary key to the table
ALTER TABLE more_info ADD PRIMARY KEY (more_info_id);
ALTER TABLE more_info ADD COLUMN birthday DATE;
ALTER TABLE more_info ADD COLUMN height INT;
ALTER TABLE more_info ADD COLUMN weight DECIMAL(4, 1);
--Set FOREIGN KEY to the table
--(ALTER TABLE table_name ADD COLUMN column_name DATATYPE REFERENCES referenced_table_name(referenced_column_name);)
ALTER TABLE more_info ADD COLUMN character_id INT REFERENCES characters(character_id);
--Enforce one-to-one relationship between the two tables
ALTER TABLE more_info ADD UNIQUE (character_id);
--Row should not be null
ALTER TABLE more_info ALTER COLUMN character_id SET NOT NULL;


--Add data into the table(more_info) with foreign key
INSERT INTO more_info (birthday, height, weight, character_id) VALUES ('1981-07-09', 155, 64.5, 1);
INSERT INTO more_info (birthday, height, weight, character_id) VALUES ('1983-07-14', 175, 48.8, 2);
INSERT INTO more_info (birthday, height, weight, character_id) VALUES ('1985-10-18', 173, 52.2, 3);
INSERT INTO more_info (birthday, height, weight, character_id) VALUES ('1950-01-10', 66, 35.6, 4);
INSERT INTO more_info (birthday, height, weight, character_id) VALUES ('1990-10-29', 258, 300, 5);
INSERT INTO more_info (birthday, height, weight, character_id) VALUES ('1989-07-31', NULL, NULL, 6);
INSERT INTO more_info (birthday, height, weight, character_id) VALUES ('1990-04-13', 162, 59.1, 7);

--View data from the table
SELECT * FROM more_info;

--Rename the column
ALTER TABLE more_info RENAME COLUMN height TO height_in_cm;
ALTER TABLE more_info RENAME COLUMN weight TO weight_in_kg;



--///////////// sounds Table in mario_database ////////////////--

--create table
CREATE TABLE sounds(sound_id SERIAL PRIMARY KEY);

--Alter table, add column
ALTER TABLE sounds ADD COLUMN filename VARCHAR(40) NOT NULL UNIQUE;

--Add foreign key
ALTER TABLE sounds ADD COLUMN character_id INT NOT NULL REFERENCES characters(character_id);

--See the data
SELECT * FROM characters ORDER BY character_id;

--insert data 
INSERT INTO sounds(filename, character_id) VALUES('its-a-me.wav', 1);
INSERT INTO sounds(filename, character_id) VALUES('yippee.wav', 1);
INSERT INTO sounds(filename, character_id) VALUES('ha-ha.wav', 2);
INSERT INTO sounds(filename, character_id) VALUES('oh-yeah.wav', 2);
INSERT INTO sounds(filename, character_id) VALUES('yay.wav', 3), ('woo-hoo.wav', 3);
INSERT INTO sounds(filename, character_id) VALUES('mm-hmm.wav', 3), ('yahoo.wav', 1);

--see/view all data
SELECT * FROM sounds;

--///////////// actions Table in mario_database ////////////////--

--create table
CREATE TABLE actions(action_id SERIAL PRIMARY KEY);

--Alter table, add column
ALTER TABLE actions ADD COLUMN action VARCHAR(20) NOT NULL UNIQUE;

--insert data 
INSERT INTO actions(action) VALUES('run'); 
INSERT INTO actions(action) VALUES('jump'); 
INSERT INTO actions(action) VALUES('duck'); 

--see/view all data
SELECT * FROM actions;


--///////////// character_actions Table in mario_database ////////////////--

--create table
CREATE TABLE character_actions();

--Alter table, add column
ALTER TABLE character_actions ADD COLUMN character_id INT NOT NULL;
ALTER TABLE character_actions ADD COLUMN action_id INT NOT NULL;

--Add foreign key
ALTER TABLE character_actions ADD FOREIGN KEY(character_id) REFERENCES characters(character_id);
ALTER TABLE character_actions ADD FOREIGN KEY(action_id) REFERENCES actions(action_id);

--Add composite primary key(key from two columns)
ALTER TABLE character_actions ADD PRIMARY KEY(character_id, action_id);

--insert data 
INSERT INTO character_actions(character_id, action_id) VALUES(7, 1), (7, 2), (7, 3);
INSERT INTO character_actions(character_id, action_id) VALUES(6, 1), (6, 2), (6, 3);
INSERT INTO character_actions(character_id, action_id) VALUES(5, 1), (5, 2), (5, 3);
INSERT INTO character_actions(character_id, action_id) VALUES(4, 1), (4, 2), (4, 3);
INSERT INTO character_actions(character_id, action_id) VALUES(3, 1), (3, 2), (3, 3);
INSERT INTO character_actions(character_id, action_id) VALUES(2, 1), (2, 2), (2, 3);
INSERT INTO character_actions(character_id, action_id) VALUES(1, 1), (1, 2), (1, 3);

--see/view data
SELECT * FROM character_actions;

--JOIN all
--SELECT columns FROM table_1 FULL JOIN table_2 ON table_1.primary_key_column = table_2.foreign_key_column;

SELECT * FROM characters FULL JOIN more_info ON characters.character_id = more_info.character_id;

SELECT * FROM characters FULL JOIN sounds ON characters.character_id = sounds.character_id;

--SELECT columns FROM junction_table
--FULL JOIN table_1 ON junction_table.foreign_key_column = table_1.primary_key_column
--FULL JOIN table_2 ON junction_table.foreign_key_column = table_2.primary_key_column;

SELECT * FROM character_actions FULL JOIN characters ON character_actions.character_id = characters.character_id FULL JOIN actions ON character_actions.action_id = actions.action_id;





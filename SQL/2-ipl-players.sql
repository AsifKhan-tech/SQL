-- CREATE TABLE IF NOT EXISTS ipl_players (
--     player_id SERIAL PRIMARY KEY,
--     player_name VARCHAR(100) NOT NULL,
--     player_team VARCHAR(50),

--     player_role VARCHAR(50),
--     Player_score INT CHECK(player_score > 0),
--     Player_wickets_taken INT CHECK(Player_wickets_taken > 0),

--     auction_price_crores INT
-- )

-- ALTER TABLE ipl_players
-- ADD COLUMN player_nickname VARCHAR(50)



-- INSERT INTO ipl_players (
--     player_name, 
--     player_team, 
--     player_role, 
--     Player_score, 
--     Player_wickets_taken, 
--     auction_price_crores, 
--     player_nickname
-- ) VALUES 
-- ('Virat Kohli', 'RCB', 'Batter', 7263, 4, 15, 'King Kohli'),
-- ('MS Dhoni', 'CSK', 'Wicketkeeper Batter', 5082, 1, 12, 'Thala'),
-- ('Rohit Sharma', 'MI', 'Batter', 6211, 15, 16, 'Hitman'),
-- ('Jasprit Bumrah', 'MI', 'Bowler', 57, 145, 12, 'Boom Boom'),
-- ('Ravindra Jadeja', 'CSK', 'Allrounder', 2677, 152, 16, 'Jaddu'),
-- ('Rashid Khan', 'GT', 'Bowling Allrounder', 443, 139, 15, 'Karamati Khan'),
-- ('Hardik Pandya', 'MI', 'Allrounder', 2309, 53, 15, 'Kung Fu Pandya'),
-- ('Suryakumar Yadav', 'MI', 'Batter', 3249, 1, 8, 'SKY'),
-- ('Yuzvendra Chahal', 'RR', 'Bowler', 37, 187, 6, 'Yuzi'),
-- ('KL Rahul', 'LSG', 'Wicketkeeper Batter', 4163, 1, 17, 'Kamaal Lajawab'),
-- ('Mystery', NULL, 'Batter', 1, 1, 1.00, 'Googly');

-- SELECT * FROM ipl_players;

--SELECT player_name, player_team, player_nickname FROM ipl_players;  

--filtering(WHERE clause)

-- SELECT * FROM ipl_players WHERE player_team = 'MI';

--SELECT player_name,player_nickname, auction_price_crores FROM ipl_players WHERE auction_price_crores > 10;

-- Logical Operators (AND, OR)
--SELECT * FROM ipl_players WHERE player_wickets_taken > 10 AND player_role = 'Allrounder';
--SELECT * FROM ipl_players WHERE player_team = 'MI' OR player_team = 'GT';


--Pattern Matching
--SELECT * FROM ipl_players WHERE player_name LIKE '_a%'; --Match that player whose name 3rd letter is `a`.It's case sensitive ILIKE:-case In-sensitive 


--SELECT * FROM ipl_players WHERE player_team IN ('RCB', 'CSK', 'LSG', 'RR');

--SELECT * FROM ipl_players WHERE auction_price_crores BETWEEN 10 AND 15;

-- SELECT * FROM ipl_players WHERE player_team != 'MI';
--SELECT * FROM ipl_players WHERE player_team <> 'MI';

--sorting

--SELECT player_name, player_nickname, auction_price_crores 
--FROM ipl_players 
--ORDER BY auction_price_crores DESC;

--SELECT player_name, player_nickname, player_team, auction_price_crores 
--FROM ipl_players 
--ORDER BY player_team ASC, auction_price_crores DESC;

--Pagination
--SELECT player_name, player_nickname, player_team, auction_price_crores
--FROM ipl_players
--ORDER BY auction_price_crores DESC
--LIMIT 3; --It will only fetch 3 rows after sorting OFFSET=0


--SELECT player_name, player_nickname, player_team, auction_price_crores
--FROM ipl_players
--ORDER BY auction_price_crores DESC
--LIMIT 3 OFFSET 3; --It will first see for the OFFSET and skip them fetch according to limit

-- MODIFYING DATA AT RUNTIME
--SELECT 
    --player_name, player_nickname, auction_price_crores
    --(auction_price_crores * 100) AS auction_price_in_lakhs
--FROM ipl_players;

--SELECT
    --player_name, player_nickname, auction_price_crores, (auction_price_crores + 2) AS new_auction_price
--FROM ipl_players;

--HOW CAN WE GET DISTINCT DATA FROM THE TABLE
        -- SELECT DISTINCT player_role FROM ipl_players;

--DQL: Data Query Language        

-- DELETE FROM ipl_players
-- WHERE player_id NOT IN (
--     SELECT MIN(player_id)
--     FROM ipl_players
--     GROUP BY player_name
-- );

-- Remove duplicate data from the table
--  GROUP BY player_name: Create a group of same name of players 
-- SELECT MIN(player_id): Select smaller id(player_id) from every group
-- DELETE ... WHERE player_id NOT IN: Those rows' id in not in group, deleted

--Status
--Create databae
--Create Schema/Table
--Alter/Update table
--Insert data in teh table
--Read data(*)
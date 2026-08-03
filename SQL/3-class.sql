-- CREATE TABLE IF NOT EXISTS canteen_menu (
--     item_id SERIAL PRIMARY KEY,
--     item_name VARCHAR(100),
--     category VARCHAR(50),

--     price INT NOT NULL,
--     is_available BOOLEAN DEFAULT TRUE
-- );

-- INSERT INTO canteen_menu 
-- (item_name, category, price)
--  VALUES
-- ('Veg Sandwich', 'Snacks', 50),
-- ('Chicken Burger', 'Snacks', 80),
-- ('French Fries', 'Snacks', 60),
-- ('Paneer Tikka', 'Snacks', 90),
-- ('Cold Coffee', 'Beverages', 70),
-- ('Lemonade', 'Beverages', 40),
-- ('Mango Shake', 'Beverages', 80),
-- ('Chocolate Milkshake', 'Beverages', 90),
-- ('Veg Pizza', 'Main Course', 150),
-- ('Chicken Biryani', 'Main Course', 200);

-- UPDATE canteen_menu
-- SET price = 100
-- WHERE item_name = 'Chocolate Milkshake';

-- UPDATE canteen_menu
-- SET price = price - 5 (Mutation)
-- WHERE category = 'Snacks';

-- UPDATE canteen_menu
-- SET is_available = FALSE
-- WHERE item_name = 'Chicken Burger';

-- UPDATE canteen_menu
-- SET is_available = FALSE, price = price + 10
-- WHERE item_name = 'Chicken Burger';

--DRY RUN(Before update & delete)
-- SELECT * FROM canteen_menu
-- WHERE item_name = 'Chicken Burger';

-- DELETE FROM canteen_menu
-- WHERE item_name = 'Lemonade';

-- DELETE FROM canteen_menu === TRUNCATE canteen_menu;(Empty the table)

-- SELECT * FROM canteen_menu;

--DML: Data Manipulation Language
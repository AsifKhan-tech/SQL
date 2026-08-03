-- If you have created table before without describing any column.
ALTER TABLE table_name ADD COLUMN column_name data_type;
ALTER TABLE second_table ADD COLUMN first_column INT;

-- If there is need to delete any column:
ALTER TABLE table_name DROP COLUMN column_name;

-- If there is need to rename any column:
ALTER TABLE table_name RENAME COLUMN column_name TO new_name;

-- ALTER TABLE table_name RENAME COLUMN column_name TO new_name;
ALTER TABLE table_name RENAME COLUMN column_name TO new_name;

-- If there is need to insert the data:
INSERT INTO table_name(column_1, column_2) VALUES(value1, value2);

-- INSERT INTO table_name(column_1, column_2) VALUES(value1, value2);
INSERT INTO table_name(column_1, column_2) VALUES(value1, value2);

-- Rename the database:
ALTER DATABASE old_db_name RENAME TO new_db_name; 

-- Drop the database:
DROP DATABASE db_name;

-- Delete a row from the table:
DELETE FROM table_name 
WHERE condition;

--Example
DELETE FROM employees 
WHERE employee_id = 5;

--Delete multiple rows from the table:
DELETE FROM employees 
WHERE employee_id IN (3, 5, 8);

DELETE FROM orders 
WHERE order_date < '2026-01-01';


DELETE FROM products 
WHERE stock_count BETWEEN 1 AND 10;

--Delete by a Shared Condition
DELETE FROM customers 
WHERE status = 'inactive';

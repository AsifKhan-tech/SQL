 CREATE TABLE IF NOT EXISTS students(
     student_id SERIAL PRIMARY KEY, --SERIAL is auto incrented integer, PRIMARY KEY is always unique & not null
     first_name VARCHAR(50) NOT NULL, -- VARCHAR is string and it can store data only(50) bytes
    last_name VARCHAR(50),

     email VARCHAR(322) UNIQUE NOT NULL,
    phone_number VARCHAR(10) UNIQUE,
    country_code VARCHAR(4),

     age INT CHECK(age > 12), --CHECK validate on column level whenever something insert in the column, CHECK took that value and compare it

     current_status VARCHAR(20) DEFAULT 'active', CHECK(current_status IN ('active', 'graduated', 'dropped-out')), --if current status is empty, take default value, ()array in SSQL
     masterji_handle VARCHAR(50) UNIQUE,

     has_joined_masterji BOOLEAN DEFAULT FALSE,

     current_score INT DEFAULT 0 CHECK(current_score >= 0 AND current_score <= 100),

     enrollment_date DATE DEFAULT CURRENT_DATE -- CURRENT_DATE is a reserved variable in SQL, it will automatically fill the current date when insert the record
-- );

ALTER TABLE students -- REMOVE OR ADD SOMETHING (UPDATE)
ADD COLUMN batch_name VARCHAR(50) DEFAULT 'web dev 2026'

--DDL(DATA DEFINITION LANGUAGE): IT'S A LANGUAGE WHICH WE USE TO DEFINE THE STRUCTURE IN A SQL DATABASE




-- CREATE TABLE IF NOT EXISTS products(
-- product_id SERIAL PRIMARY KEY,
-- product_name VARCHAR(50) NOT NULL,
-- category VARCHAR(50) NOT NULL,
-- price INT,
-- origin VARCHAR(50) NOT NULL
-- );


-- CREATE TABLE IF NOT EXISTS sales(
-- sale_id SERIAL PRIMARY KEY,
-- quantity INT NOT NULL,
-- sale_date DATE,

-- product_id INT REFERENCES products(product_id)
-- );

INSERT INTO products (product_name, category, price, origin) VALUES 
('Ice Cream', 'Food', 2.50, 'India'),
('Pizza Margherita', 'Food', 12.00, 'Italy'),
('Sushi', 'Food', 18.75, 'Japan'),
('T-Shirt', 'Clothing', 25.00, 'USA'),
('Jeans', 'Clothing', 60.00, 'Argentina'),
('Coffee', 'Beverages', 5.00, 'France'),
('Juice', 'Beverages', 5.00, 'Colombia');



INSERT INTO sales (product_id, quantity, sale_date ) VALUES
(1, 2, '2025-07-18'),
(2, 3, '2025-02-13'),
(6, 10, '2025-06-08'),
(5, 8, '2025-01-10'),
(2, 1, '2025-05-15');


 
 --inner join

 SELECT *
FROM products
INNER JOIN sales
  ON products.product_id = sales.product_id;


--full outer join
 SELECT *
FROM products
FULL OUTER JOIN sales
  ON products.product_id = sales.product_id;

  --left join
  SELECT *
FROM products
LEFT JOIN sales
  ON products.product_id = sales.product_id;

  --right join
  SELECT *
FROM products
RIGHT JOIN sales
  ON products.product_id = sales.product_id;


   --To view more details about table

database=> \c table_name

--If you have created table before without describing any column.

ALTER TABLE table_name ADD COLUMN column_name data_type;

--If there is need to delete any column:

ALTER TABLE table_name DROP COLUMN column_name;

--If there is need to rename any column:

ALTER TABLE table_name RENAME COLUMN column_name TO new_name;

--If there is need to insert the data:

INSERT INTO table_name(column_1, column_2) VALUES(value1, value2);


      
    
      
         
      

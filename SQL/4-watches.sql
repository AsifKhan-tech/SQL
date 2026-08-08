-- CREATE TABLE IF NOT EXISTS smart_watch_sales (
--     sale_id SERIAL PRIMARY KEY,
--     brand VARCHAR(50),
--     model VARCHAR(100),
--     city VARCHAR(50),
--     units_sold INT,
--     price_per_unit DECIMAL(10, 2),
--     sale_date DATE
-- );


-- INSERT INTO smart_watch_sales (brand, model, city, units_sold, price_per_unit, sale_date) 
-- VALUES 
--     ('Apple', 'Apple Watch Series 9', 'San Francisco', 45, 399.00, '2026-08-01'),
--     ('Samsung', 'Galaxy Watch 6', 'New York', 30, 299.99, '2026-08-02'),
--     ('Garmin', 'Fenix 7 Pro', 'Seattle', 15, 799.50, '2026-08-02'),
--     ('Apple', 'Apple Watch Ultra 2', 'New York', 12, 799.00, '2026-08-03'),
--     ('Fitbit', 'Versa 4', 'Austin', 55, 199.95, '2026-08-04'),
--     ('Samsung', 'Galaxy Watch 6 Classic', 'San Francisco', 25, 399.99, '2026-08-05'),
--     ('Amazfit', 'GTR 4', 'Chicago', 60, 199.00, '2026-08-06'),
--     ('Apple', 'Apple Watch SE', 'Austin', 40, 249.00, '2026-08-07'),
--     ('Garmin', 'Forerunner 265', 'New York', 20, 449.99, '2026-08-07');

-- SELECT * FROM smart_watch_sales;
--SELECT COUNT(*) AS total_rows FROM smart_watch_sales; give count of all columns

-- SELECT SUM(units_sold * price_per_unit) AS total_revenue FROM smart_watch_sales;

-- SELECT AVG(price_per_unit) AS avg_price_of_unit FROM smart_watch_sales; give the avg price of a unit

-- SELECT MIN(price_per_unit) AS cheapest_price FROM smart_watch_sales;
-- SELECT MAX(price_per_unit) AS expensive_watch FROM smart_watch_sales;

--! Group By
-- SELECT brand, SUM(units_sold) AS total_units_sold 
-- FROM smart_watch_sales
-- GROUP BY brand;

-- SELECT brand, SUM(units_sold) AS total_units_sold 
-- FROM smart_watch_sales
-- GROUP BY brand
-- ORDER BY total_units_sold DESC;

-- SELECT brand, MIN(price_per_unit) AS total_units_sold 
-- FROM smart_watch_sales
-- GROUP BY brand;

-- SELECT city, SUM(units_sold * price_per_unit) AS total_revenue_of_city
-- FROM smart_watch_sales
-- GROUP BY city
-- ORDER BY total_revenue_of_city DESC;

SELECT brand, city, SUM(units_sold) AS units
FROM smart_watch_sales
GROUP BY brand, city
ORDER BY units DESC;
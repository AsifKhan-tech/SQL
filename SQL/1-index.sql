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
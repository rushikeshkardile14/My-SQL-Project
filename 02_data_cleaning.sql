/*
PROJECT : F1 Racing Analytics
FILE    : 02_data_cleaning.sql
DBMS    : MySQL
PURPOSE : Data cleaning and validating records
*/
USE F1_RACING_ANALYTICS;


-- SECTION 1: Check table records

SELECT COUNT(*) FROM drivers;

SELECT COUNT(*) FROM constructors;

SELECT COUNT(*) FROM circuits;

SELECT COUNT(*) FROM races;

SELECT COUNT(*) FROM results;

SELECT COUNT(*) FROM qualifying;

SELECT COUNT(*) FROM pit_stops;

SELECT COUNT(*) FROM lap_times;


-- SECTION 2: Check missing values

-- Check missing driver names

SELECT *
FROM drivers
WHERE forename IS NULL
   OR surname IS NULL;

-- Check missing race dates

SELECT *
FROM races
WHERE date IS NULL;

-- Check missing constructor names

SELECT *
FROM constructors
WHERE name IS NULL;


-- SECTION 3: Check duplicate records

-- Check duplicate driver IDs

SELECT driverId, COUNT(*) AS total_records
FROM drivers
GROUP BY driverId
HAVING COUNT(*) > 1;

-- Check duplicate race IDs

SELECT raceId, COUNT(*) AS total_records
FROM races
GROUP BY raceId
HAVING COUNT(*) > 1;


-- SECTION 4: Check invalid values

-- Check invalid driver dates of birth

SELECT *
FROM drivers
WHERE dob > CURDATE();

-- Check negative race points

SELECT *
FROM results
WHERE points < 0;

-- Check invalid lap counts

SELECT *
FROM results
WHERE laps < 0;
/*
PROJECT : F1 Racing Analytics
FILE    : 03_exploratory_analysis.sql
DBMS    : MySQL
PURPOSE : Explored various parts of the dataset
*/
USE F1_RACING_ANALYTICS;


-- SECTION 1: Overall dataset overview

-- 1. Total drivers
SELECT COUNT(*) AS total_drivers
FROM drivers;

-- 2. Total constructors
SELECT COUNT(*) AS total_constructors
FROM constructors;

-- 3. Total circuits
SELECT COUNT(*) AS total_circuits
FROM circuits;

-- 4. Total races
SELECT COUNT(*) AS total_races
FROM races;

-- 5. Total race results
SELECT COUNT(*) AS total_results
FROM results;


-- SECTION 2: Historical race information

-- Number of races conducted each year

SELECT
    year,
    COUNT(*) AS total_races
FROM races
GROUP BY year
ORDER BY year;

-- First and latest race dates

SELECT
    MIN(date) AS first_race_date,
    MAX(date) AS latest_race_date
FROM races;


-- SECTION 3: Driver Exploration

-- Drivers by nationality

SELECT
    nationality,
    COUNT(*) AS total_drivers
FROM drivers
GROUP BY nationality
ORDER BY total_drivers DESC;


-- SECTION 4: Constructor exploration

-- Constructors by nationality

SELECT
    nationality,
    COUNT(*) AS total_constructors
FROM constructors
GROUP BY nationality
ORDER BY total_constructors DESC;


-- SECTION 5: Circuit exploration

-- Circuits by country

SELECT
    country,
    COUNT(*) AS total_circuits
FROM circuits
GROUP BY country
ORDER BY total_circuits DESC;


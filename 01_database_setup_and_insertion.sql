/*
PROJECT : F1 Racing Analytics
FILE    : 01_database_setup_and_insertion.sql
DBMS    : MySQL
PURPOSE : Database creation, table creation
          and data insertion
*/


-- SECTION 1: DATABASE CREATION

CREATE DATABASE F1_RACING_ANALYTICS;
USE F1_RACING_ANALYTICS;


-- SECTION 2: TABLE CREATION

CREATE TABLE circuits (
    circuitId INT PRIMARY KEY,
    circuitRef VARCHAR(100),
    name VARCHAR(150),
    location VARCHAR(100),
    country VARCHAR(100),
    lat DECIMAL(10,6),
    lng DECIMAL(10,6),
    alt INT,
    url VARCHAR(500)
);

CREATE TABLE constructors (
    constructorId INT PRIMARY KEY,
    constructorRef VARCHAR(100),
    name VARCHAR(150),
    nationality VARCHAR(100),
    url VARCHAR(500)
);

CREATE TABLE drivers (
    driverId INT PRIMARY KEY,
    driverRef VARCHAR(100),
    number VARCHAR(10),
    code VARCHAR(10),
    forename VARCHAR(100),
    surname VARCHAR(100),
    dob DATE,
    nationality VARCHAR(100),
    url VARCHAR(500)
);

CREATE TABLE status (
    statusId INT PRIMARY KEY,
    status VARCHAR(100)
);

CREATE TABLE races (
    raceId INT PRIMARY KEY,
    year INT,
    round INT,
    circuitId INT,
    name VARCHAR(150),
    date DATE,
    time VARCHAR(20),
    url VARCHAR(500),


    CONSTRAINT fk_races_circuits
    FOREIGN KEY (circuitId)
    REFERENCES circuits(circuitId)
);

CREATE TABLE results (
    resultId INT PRIMARY KEY,
    raceId INT,
    driverId INT,
    constructorId INT,
    number VARCHAR(10),
    grid INT,
    position VARCHAR(20),
    positionText VARCHAR(10),
    positionOrder INT,
    points DECIMAL(6,2),
    laps INT,
    time VARCHAR(30),
    milliseconds VARCHAR(20),
    fastestLap VARCHAR(20),
    `rank` VARCHAR(10),
    fastestLapTime VARCHAR(30),
    fastestLapSpeed VARCHAR(20),
    statusId INT,

    FOREIGN KEY (raceId) REFERENCES races(raceId),
    FOREIGN KEY (driverId) REFERENCES drivers(driverId),
    FOREIGN KEY (constructorId) REFERENCES constructors(constructorId),
    FOREIGN KEY (statusId) REFERENCES status(statusId)
);

CREATE TABLE qualifying (
    qualifyId INT PRIMARY KEY,
    raceId INT,
    driverId INT,
    constructorId INT,
    number INT,
    position INT,
    q1 VARCHAR(20),
    q2 VARCHAR(20),
    q3 VARCHAR(20),

    FOREIGN KEY (raceId) REFERENCES races(raceId),
    FOREIGN KEY (driverId) REFERENCES drivers(driverId),
    FOREIGN KEY (constructorId) REFERENCES constructors(constructorId)
);

CREATE TABLE pit_stops (
    raceId INT,
    driverId INT,
    stop INT,
    lap INT,
    time TIME,
    duration DECIMAL(10,3),
    milliseconds INT,

    PRIMARY KEY (raceId, driverId, stop),

    FOREIGN KEY (raceId) REFERENCES races(raceId),
    FOREIGN KEY (driverId) REFERENCES drivers(driverId)
);

CREATE TABLE lap_times (
    raceId INT,
    driverId INT,
    lap INT,
    position INT,
    time VARCHAR(20),
    milliseconds INT,

    PRIMARY KEY (raceId, driverId, lap),

    FOREIGN KEY (raceId) REFERENCES races(raceId),
    FOREIGN KEY (driverId) REFERENCES drivers(driverId)
);

CREATE TABLE driver_standings (
    driverStandingsId INT PRIMARY KEY,
    raceId INT,
    driverId INT,
    points DECIMAL(8,2),
    position INT,
    positionText VARCHAR(10),
    wins INT,

    FOREIGN KEY (raceId) REFERENCES races(raceId),
    FOREIGN KEY (driverId) REFERENCES drivers(driverId)
);


-- SECTION 3: DATA INSERTION

-- Inserted all the table contents by using "Table Data Import Wizard" option.


-- SECTION 4: DATA VALIDATION

SHOW TABLES;

SELECT *
FROM drivers
LIMIT 10;

SELECT *
FROM races
LIMIT 10;

SELECT
    d.forename,
    d.surname,
    r.name AS race_name,
    ra.position,
    ra.points
FROM results ra
JOIN drivers d
    ON ra.driverId = d.driverId
JOIN races r
    ON ra.raceId = r.raceId
LIMIT 20;
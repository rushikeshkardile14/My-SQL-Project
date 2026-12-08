/*
PROJECT : F1 Racing Analytics
FILE    : 04_Basic_SQL_Analysis.sql
DBMS    : MySQL
PURPOSE : Performed basic sql queries i.e, 
          JOINS, GROUP BY, HAVING, WHERE, ORDER BY and LIMIT
*/
USE F1_RACING_ANALYTICS;

-- 1.Find the total number of races conducted in each country.

SELECT C.country, COUNT(R.raceId) AS Total_No_of_races 
FROM races R
JOIN circuits C 
ON R.circuitId = C.circuitId
GROUP BY C.country 
ORDER BY Total_No_of_races DESC;


-- 2.Display the top 10 drivers with the highest number of race appearances.

SELECT D.driverID, CONCAT(D.forename," ",D.surname) AS Driver_name, COUNT(RE.driverid) AS No_of_race_appearances 
FROM drivers D 
INNER JOIN results RE 
ON D.driverId = RE.driverId 
GROUP BY D.driverID, D.forename,D.surname
ORDER BY No_of_race_appearances DESC
LIMIT 10;


-- 3.Find the total race wins for each driver.

SELECT D.driverID, CONCAT(D.forename," ",D.surname) AS Driver_name, COUNT(RE.positionorder) AS Total_race_wins 
FROM drivers D 
INNER JOIN results RE 
ON D.driverId = RE.driverId 
WHERE RE.positionorder = 1
GROUP BY D.driverID, D.forename,D.surname
ORDER BY  Total_race_wins DESC;



-- 4.Display constructors with more than 100 race wins.

SELECT CO.constructorId, CO.name, COUNT(RE.positionorder) AS Races_won 
FROM constructors CO 
INNER JOIN results RE 
ON RE.constructorId=CO.constructorId 
WHERE RE.positionorder = 1
GROUP BY CO.constructorId, CO.name
HAVING COUNT(RE.positionorder) >100 
ORDER BY Races_won DESC;


-- 5.Find the average points scored by each driver.

SELECT  D.driverID, CONCAT(D.forename," ",D.surname) AS Driver_name, AVG(RE.points) AS AVG_points_scored 
FROM drivers D 
INNER JOIN results RE 
ON D.driverId = RE.driverId 
GROUP BY D.driverID, D.forename,D.surname
ORDER BY AVG_points_scored DESC;

-- 6.Display the number of races conducted in each decade.

SELECT FLOOR(year / 10) * 10 AS Decade, COUNT(*) AS No_of_races_conducted 
FROM races 
GROUP BY FLOOR(year / 10) * 10
ORDER BY Decade;


-- 7.Find the top 10 circuits that have hosted the highest number of races.

SELECT C.circuitId, C.name, C.country, COUNT(R.circuitId) AS Highest_no_of_races 
FROM circuits C 
INNER JOIN races R 
ON R.circuitId=C.circuitId 
GROUP BY C.circuitId, C.name, C.country
ORDER BY Highest_no_of_races DESC 
LIMIT 10;

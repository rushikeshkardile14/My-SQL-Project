/*
PROJECT : F1 Racing Analytics
FILE    : 05_Intermediate_SQL_Analysis.sql
DBMS    : MySQL
PURPOSE : Performed JOINS, sub-queries, aggregate functions and filtering conditions.
*/
USE F1_RACING_ANALYTICS;

-- 1. Find the top 10 drivers with the highest number of podium finishes.

SELECT D.driverId, CONCAT(D.forename," ",D.surname) AS Driver_name, 
COUNT(CASE WHEN R.positionorder IN (1,2,3) THEN 1 END) AS Total_podiums
FROM drivers D 
INNER JOIN results R 
ON D.driverId=R.driverId 
GROUP BY D.driverId, D.forename, D.surname
ORDER BY Total_podiums DESC
LIMIT 10;

-- 2.Find the total points scored by each constructor in every season. 

SELECT C.ConstructorId, C.name AS Constructor_name, R.year, SUM(RE.points) AS Total_points 
FROM constructors C 
INNER JOIN results RE 
ON C.constructorId=RE.constructorId 
INNER JOIN races R 
ON R.raceId=RE.raceId 
GROUP BY C.ConstructorId, C.name,R.year
ORDER BY Total_points DESC, R.year DESC;

-- 3.Find drivers who have participated in races at more than 10 different circuits. 

SELECT D.driverId, CONCAT(D.forename," ",D.surname) AS Driver_name, COUNT(DISTINCT R.circuitId) AS Total_circuits_visited 
FROM drivers D 
INNER JOIN results RE 
ON D.driverId=RE.driverId 
INNER JOIN races R 
ON R.raceId=RE.raceId 
GROUP BY D.driverId, D.forename, D.surname 
HAVING Total_circuits_visited >10 
ORDER BY Total_circuits_visited DESC;

-- 4.Find the top 10 drivers with the best average qualifying position, considering only drivers who participated 
-- in at least 20 qualifying sessions. 

SELECT D.driverId, CONCAT(D.forename," ",D.surname) AS Driver_name, AVG(Q.position) AS Best_avg_qualifying_position,
COUNT(*) AS Total_qualifing_sessions 
FROM drivers D 
INNER JOIN qualifying Q 
ON D.driverId=Q.driverId 
GROUP BY D.driverId, D.forename, D.surname 
HAVING COUNT(*) >= 20
ORDER BY Total_qualifing_sessions DESC
LIMIT 10;

-- 5.Find circuits that have hosted more races than the average number of races hosted by all circuits. 

SELECT C.circuitId, C.name AS Circuit_name, C.country, COUNT(R.raceId) AS Total_races 
FROM circuits C 
INNER JOIN races R 
ON R.circuitId=C.circuitId 
GROUP BY C.circuitId, C.name, C.country
HAVING COUNT(R.raceId) > (SELECT AVG (circuit_races) 
FROM (SELECT COUNT(raceId) AS circuit_races 
       FROM races 
       GROUP BY circuitId) AS T )
ORDER BY Total_races DESC;

-- 6.Find races where the average lap time is greater than the overall average lap time across all races.
 
SELECT R.raceId, R.name AS Race_name, R.year, AVG(L.milliseconds) AS Average_Lap_Time 
FROM races R 
INNER JOIN lap_times L 
ON L.raceId=R.raceId 
GROUP BY R.raceId, R.name, R.year
HAVING AVG(L.milliseconds) > (SELECT AVG(milliseconds) FROM lap_times)
ORDER BY  Average_Lap_Time DESC;


-- 7.Find drivers who have never finished in position 1. 

SELECT D.driverId, CONCAT(D.forename," ",D.surname) AS Driver_name, D.nationality 
FROM drivers D 
WHERE D.driverId NOT IN 
      (SELECT DISTINCT driverId
      FROM results 
      WHERE positionorder=1);
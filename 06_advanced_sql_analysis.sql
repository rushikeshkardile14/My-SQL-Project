/*
PROJECT : F1 Racing Analytics
FILE    : 06_Advance_SQL_Analysis.sql
DBMS    : MySQL
PURPOSE : Performed combined queries which includes
          JOINS, Nested sub-queries, and windows functions
*/
USE F1_RACING_ANALYTICS; 

-- 1.For each constructor, rank its drivers based on total points. Show the results using all three ranking functions.
 
SELECT C.constructorId, C.name AS Constructor_name, CONCAT(D.forename," ",D.surname) AS Driver_name, SUM(RE.points) AS Total_points,
ROW_NUMBER() OVER (PARTITION BY C.constructorId ORDER BY SUM(RE.points) DESC) AS Row_Ranking,
RANK() OVER (PARTITION BY C.constructorId ORDER BY SUM(RE.points) DESC) AS Ranking,
DENSE_RANK() OVER (PARTITION BY C.constructorId ORDER BY SUM(RE.points) DESC) AS Dense_Ranking 
FROM drivers D 
INNER JOIN results RE 
ON RE.driverId=D.driverId 
INNER JOIN constructors C 
ON C.constructorId=RE.constructorId
GROUP BY C.name, C.constructorId,D.forename, D.surname;

-- 2.Find the top 2 constructors based on total points scored in each season. 

SELECT Constructor_name, Season_year, Total_points, Constructor_rank 
FROM ( SELECT C.name AS Constructor_name,
              R.year AS Season_year, 
              SUM(RE.points) AS Total_points,
       DENSE_RANK() OVER (PARTITION BY R.year ORDER BY SUM(RE.points) DESC) AS Constructor_rank 
       FROM constructors C 
       INNER JOIN results RE 
	   ON RE.constructorId=C.constructorId 
       INNER JOIN races R 
       ON R.raceId=RE.raceId
       GROUP BY C.constructorId, C.name, R.year) AS Ranked_constructors
WHERE Constructor_rank  <=2
ORDER BY Total_points DESC, Season_year DESC;

-- 3.Find each driver's current race points and previous race points. 
--   Display only drivers whose current points are greater than their previous race points.

SELECT *
FROM
( SELECT
        D.driverId,CONCAT(D.forename, ' ', D.surname) AS Driver_name,
        R.name AS Race_name,
        R.date AS Race_date,
        RE.points AS Current_points,
        LAG(RE.points, 1) OVER (
            PARTITION BY D.driverId
            ORDER BY R.date, R.raceId
        ) AS Previous_points

    FROM drivers D
    INNER JOIN results RE
        ON D.driverId = RE.driverId
    INNER JOIN races R
        ON RE.raceId = R.raceId
) AS Driver_performance

WHERE Current_points > Previous_points
ORDER BY Driver_name, Race_date;

-- 4.Find the top 10 drivers with the smallest difference between their highest and lowest finishing positions with their total races.
--  (include only 10 classified race results) 

SELECT Driver_id, Driver_name, Total_races, Best_position, Worst_position, Position_difference, Driver_rank
FROM
( SELECT
        D.driverId AS Driver_id,
        CONCAT(D.forename, ' ', D.surname) AS Driver_name,  COUNT(*) AS Total_races,
        MIN(RE.positionOrder) AS Best_position,
        MAX(RE.positionOrder) AS Worst_position,
        MAX(RE.positionOrder) - MIN(RE.positionOrder)AS Position_difference,
        RANK() OVER ( ORDER BY MAX(RE.positionOrder) - MIN(RE.positionOrder) ASC ) AS Driver_rank

    FROM drivers D
    INNER JOIN results RE
        ON D.driverId = RE.driverId

    WHERE RE.positionOrder IS NOT NULL
      AND RE.positionOrder > 0

    GROUP BY
        D.driverId,
        D.forename,
        D.surname
	HAVING COUNT(*) = 10
) AS Driver_consistency

WHERE Driver_rank <= 10
ORDER BY Position_difference ASC;

-- 5.Find drivers whose average qualifying position is better than the 
--   average qualifying position of drivers belonging to the same nationality.

SELECT D.driverId, CONCAT(D.forename, ' ', D.surname) AS Driver_name, D.nationality, 
       AVG(Q.position) AS Average_qualifying_position
FROM drivers D
INNER JOIN qualifying Q
    ON D.driverId = Q.driverId
GROUP BY
    D.driverId,
    D.forename,
    D.surname,
    D.nationality
HAVING AVG(Q.position) < (SELECT AVG(Q2.position)
                          FROM drivers D2
						  INNER JOIN qualifying Q2
                          ON D2.driverId = Q2.driverId
                          WHERE D2.nationality = D.nationality
)
ORDER BY Average_qualifying_position ASC;

-- 6. Calculate the total career points of each driver and rank drivers within their nationality. 
--   Display only the top-2 ranked drivers from each nationality, including ties.

SELECT Driver_id, Driver_name, Nationality, Total_points, Driver_rank
FROM
( SELECT
        D.driverId AS Driver_id,
        CONCAT(D.forename, ' ', D.surname) AS Driver_name,
        D.nationality AS Nationality,
        SUM(RE.points) AS Total_points,

        RANK() OVER ( PARTITION BY D.nationality
                     ORDER BY SUM(RE.points) DESC) AS Driver_rank

    FROM drivers D
    INNER JOIN results RE
        ON D.driverId = RE.driverId

    GROUP BY
        D.driverId,
        D.forename,
        D.surname,
        D.nationality

) AS Ranked_drivers

WHERE Driver_rank IN (1,2) 
ORDER BY Nationality, Total_points DESC;
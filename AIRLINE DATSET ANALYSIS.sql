CREATE TABLE flights
(
index INT PRIMARY KEY,
airline VARCHAR (50),
flight VARCHAR(20),
source_city VARCHAR(50),
departure_time VARCHAR(50),
stops VARCHAR(20),
arrival_time VARCHAR(50),
destination_city VARCHAR(50),
class VARCHAR(20),
duration DECIMAL(5,2),
days_left INT,
price INT
);
SELECT * FROM flights ;

SELECT 
     airline,flight,source_city,departure_time,stops,arrival_time,destination_city,class,duration,
	 days_left,price,
	 COUNT(*) AS duplicate_count
	 FROM flights 
	 GROUP BY 
	 airline,flight,source_city,departure_time,stops,arrival_time,destination_city,class,duration,
	 days_left,price
	 HAVING COUNT(*) > 1 ; -- NO DUPLICATE VALUES 

-----TOP 5 AIRLINES offering cheapest avg flight price-------------

SELECT airline ,
       ROUND(AVG(price),2) AS avg_price 
FROM flights 
GROUP BY airline 
ORDER BY avg_price ASC 
LIMIT 5;

----------source- destination pair with highest avg duration----------

SELECT source_city,destination_city, 
      ROUND(AVG(duration),2)AS  avg_duration 
FROM flights 
GROUP BY source_city , destination_city 
ORDER BY avg_duration DESC 
LIMIT 5;

---------AVG flight price with each number of stops ---------

SELECT stops,
    ROUND(AVG(price),2) AS avg_price 
FROM flights
GROUP BY stops
ORDER BY stops;

----------Departure time slot with highest avg price ----------

SELECT departure_time,
   ROUND(AVG(price),2) AS avg_price 
FROM flights 
GROUP BY departure_time
ORDER BY avg_price DESC 
LIMIT 1;

---------Airlines operating with most flights from DELHI TO MUMBAI--------

SELECT airline, COUNT(*) AS total_flights
FROM flights 
WHERE source_city = 'Delhi' AND  destination_city = 'Mumbai'
GROUP BY airline  
ORDER BY total_flights DESC ;

------AVG price for eacg airline and class combination ----------

SELECT airline,class,
  ROUND(AVG(price),2) AS avg_price 
FROM flights
GROUP BY airline,class
ORDER BY  airline ,class ;

---------price trend based on days left before departure ----------------

SELECT days_left,
    ROUND(AVG(price),2) AS avg_price 
FROM flights 
GROUP BY days_left 
ORDER BY days_left ASC;

----flights with unusually high duration compared to others on the same route -------
WITH route_stats AS (
  SELECT source_city, destination_city,
         AVG(duration) AS avg_duration,
         STDDEV(duration) AS std_dev
  FROM flights
  GROUP BY source_city, destination_city
)
SELECT F.*
FROM flights F
JOIN route_stats R
  ON F.source_city = R.source_city AND F.destination_city = R.destination_city
WHERE F.duration > (R.avg_duration + R.std_dev);

--Most common arrival time for buisness class flights --------

SELECT arrival_time,COUNT(*)AS 
flight_count 
FROM flights 
WHERE class= 'Business'
GROUP BY arrival_time 
ORDER BY flight_count
DESC
LIMIT 5;

-------City pais with higest number flights -----

SELECT source_city , destination_city ,
COUNT(*)AS total_flights 
FROM flights 
GROUP BY source_city , destination_city 
ORDER BY total_flights DESC;

	 
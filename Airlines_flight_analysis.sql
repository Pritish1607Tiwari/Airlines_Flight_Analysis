select * from airlines_flights_data;
-- 12 columns and 300153 rows

SELECT *
FROM airlines_flights_data
WHERE airline IS NULL
   OR flight IS NULL
   OR source_city IS NULL
   OR departure_time IS NULL
   OR stops IS NULL
   OR arrival_time IS NULL
   OR destination_city IS NULL
   OR class IS NULL
   OR duration IS NULL
   OR days_left IS NULL
   OR price IS NULL;
-- NO NULL VALUE PRESENT

SELECT DISTINCT airline FROM airlines_flights_data;
-- 6 airlines -- spicejet,go_first,vistara,indigo,airasia,air_india

SELECT DISTINCT class FROM airlines_flights_data;
-- 2 classes BUSINESS AND ECONOMY

SELECT airline, AVG(price) AS avg_price
FROM airlines_flights_data
GROUP BY airline
ORDER BY avg_price DESC;
-- AVERAGE PRICE OF VISTARA IS HIGHEST

SELECT source_city, destination_city, AVG(price) AS avg_price
FROM airlines_flights_data
GROUP BY source_city, destination_city
ORDER BY avg_price DESC;
-- average price by source and destination


SELECT class, AVG(price) AS avg_price, MIN(price) AS min_price, MAX(price) AS max_price
FROM airlines_flights_data
GROUP BY class;
-- Impact of flight class on price

SELECT airline, AVG(duration) AS avg_duration
FROM airlines_flights_data
GROUP BY airline
ORDER BY avg_duration;
-- Average Duration by Flight

SELECT stops, AVG(price) AS avg_price
FROM airlines_flights_data
GROUP BY stops
ORDER BY avg_price;
-- Effect of stops on price

SELECT days_left, AVG(price) AS avg_price
FROM airlines_flights_data
GROUP BY days_left
ORDER BY days_left;
-- Effect of days left on price

SELECT departure_time, AVG(price) AS avg_price
FROM airlines_flights_data
GROUP BY departure_time
ORDER BY avg_price;
-- Cheapest time to departure 

SELECT TOP 5 airline, AVG(price) AS avg_price
FROM airlines_flights_data
GROUP BY airline
ORDER BY avg_price;
-- Top 5 cheapest airlines (on average)


SELECT TOP 5 airline, class, AVG(price) AS avg_price
FROM airlines_flights_data
GROUP BY airline, class
ORDER BY avg_price DESC;
-- Top 5 most expensive airline-class combos


SELECT TOP 1 airline, COUNT(*) AS total_flights
FROM airlines_flights_data
GROUP BY airline
ORDER BY total_flights DESC;
-- Airline with maximum flights


SELECT TOP 1 airline, AVG(price) AS avg_price
FROM airlines_flights_data
GROUP BY airline
ORDER BY avg_price DESC;
-- Airline with highest average ticket price


SELECT TOP 5 source_city, destination_city, COUNT(*) AS total_flights
FROM airlines_flights_data
GROUP BY source_city, destination_city
ORDER BY total_flights DESC;
-- Most popular route (source → destination)


SELECT TOP 5 source_city, destination_city, AVG(price) AS avg_price
FROM airlines_flights_data
GROUP BY source_city, destination_city
ORDER BY avg_price DESC;
-- Most expensive route on average


SELECT arrival_time, AVG(price) AS avg_price
FROM airlines_flights_data
GROUP BY arrival_time
ORDER BY avg_price ASC;
-- Arrival time vs price


SELECT airline, 
       AVG(CASE WHEN class = 'Business' THEN price END) AS avg_business_price,
       AVG(CASE WHEN class = 'Economy' THEN price END) AS avg_economy_price
FROM airlines_flights_data
GROUP BY airline
ORDER BY avg_business_price DESC;
-- Price difference between classes by airline


SELECT class, 
       COUNT(*) * 100.0 / (SELECT COUNT(*) FROM airlines_flights_data) AS percentage
FROM airlines_flights_data
GROUP BY class;
-- % OF CLASSES


SELECT 
    CASE 
        WHEN days_left BETWEEN 0 AND 3 THEN '0-3 days'
        WHEN days_left BETWEEN 4 AND 7 THEN '4-7 days'
        WHEN days_left BETWEEN 8 AND 14 THEN '8-14 days'
        WHEN days_left BETWEEN 15 AND 30 THEN '15-30 days'
        ELSE '30+ days'
    END AS booking_window,
    AVG(price) AS avg_price
FROM airlines_flights_data
GROUP BY 
    CASE 
        WHEN days_left BETWEEN 0 AND 3 THEN '0-3 days'
        WHEN days_left BETWEEN 4 AND 7 THEN '4-7 days'
        WHEN days_left BETWEEN 8 AND 14 THEN '8-14 days'
        WHEN days_left BETWEEN 15 AND 30 THEN '15-30 days'
        ELSE '30+ days'
    END
ORDER BY avg_price ASC;
-- Cheapest booking window (grouped into ranges)


SELECT  airline, COUNT(DISTINCT class) AS class_count
FROM airlines_flights_data
GROUP BY  airline
HAVING COUNT(DISTINCT class) = 2;
-- airlines having both the classes



SELECT airline, STDEV(price) AS price_volatility
FROM airlines_flights_data
GROUP BY airline
ORDER BY price_volatility DESC;
-- Price Volatility ( standard deviation)


SELECT airline, AVG(price/duration) AS avg_price_per_hour
FROM airlines_flights_data
GROUP BY airline
ORDER BY avg_price_per_hour;
-- Average price per hour


SELECT airline, 
       COUNT(*) * 100.0 / (SELECT COUNT(*) FROM airlines_flights_data) AS market_share
FROM airlines_flights_data
GROUP BY airline
ORDER BY market_share DESC;
-- Market share of the airlines


























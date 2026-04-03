-- kp2
SELECT count(id) AS total_trips
FROM transportation.gold.fact_trips;

-- kp3
SELECT ROUND(AVG(passenger_rating),2) AS avg_rating
FROM transportation.gold.fact_trips;

-- revenue by city
SELECT city_name, SUM(sales_amt) AS revenue
FROM transportation.gold.fact_trips
GROUP BY city_name
ORDER BY revenue DESC;

-- trips over time
SELECT business_date, COUNT(*) AS trips
FROM transportation.gold.fact_trips
GROUP BY business_date
ORDER BY business_date;

-- Revenue by Passenger Category
SELECT passenger_category, SUM(sales_amt) AS revenue
FROM transportation.gold.fact_trips
GROUP BY passenger_category
ORDER BY revenue DESC;

-- trips by day of week
SELECT day_of_week, COUNT(*) AS trips
FROM transportation.gold.fact_trips
GROUP BY day_of_week
ORDER BY trips DESC;

-- Weekday vs Weekend (VERY IMPRESSIVE)
SELECT 
  CASE 
    WHEN is_weekend THEN 'Weekend'
    ELSE 'Weekday'
  END AS day_type,
  COUNT(*) AS trips
FROM transportation.gold.fact_trips
GROUP BY day_type;


-- Monthly Trend
SELECT month_year, COUNT(*) AS trips, SUM(sales_amt) AS revenue
FROM transportation.gold.fact_trips
GROUP BY month_year
ORDER BY month_year;
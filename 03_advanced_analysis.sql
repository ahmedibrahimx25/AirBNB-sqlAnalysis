-- 03_advanced_analysis.sql

-- Top 10 neighbourhoods by average price
SELECT neighbourhood, AVG(price) AS avg_price
FROM airbnb_data
GROUP BY neighbourhood
ORDER BY avg_price DESC
LIMIT 10;

-- Most common room types
SELECT "room type", COUNT(*) AS count
FROM airbnb_data
GROUP BY "room type"
ORDER BY count DESC;

-- Average reviews per month by neighbourhood group
SELECT "neighbourhood group", AVG("reviews per month") AS avg_reviews
FROM airbnb_data
GROUP BY "neighbourhood group"
ORDER BY avg_reviews DESC;

-- Correlation between price and number of reviews
SELECT CORR(price, "number of reviews") AS price_review_corr
FROM airbnb_data;

-- Availability distribution
SELECT
  CASE
    WHEN "availability 365" = 0 THEN 'Not available'
    WHEN "availability 365" BETWEEN 1 AND 100 THEN 'Low'
    WHEN "availability 365" BETWEEN 101 AND 300 THEN 'Medium'
    ELSE 'High'
  END AS availability_category,
  COUNT(*) AS count
FROM airbnb_data
GROUP BY availability_category
ORDER BY count DESC;

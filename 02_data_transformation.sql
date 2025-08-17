-- 02_data_transformation.sql

-- Add a column for price per review (if number of reviews > 0)
ALTER TABLE airbnb_data ADD COLUMN price_per_review FLOAT;
UPDATE airbnb_data
SET price_per_review = price / NULLIF("number of reviews", 0);

-- Extract year from last review
ALTER TABLE airbnb_data ADD COLUMN last_review_year INT;
UPDATE airbnb_data
SET last_review_year = EXTRACT(YEAR FROM TO_DATE("last review", 'MM/DD/YYYY'))
WHERE "last review" IS NOT NULL;

-- Normalize minimum nights (cap at 365)
UPDATE airbnb_data SET "minimum nights" = 365 WHERE "minimum nights" > 365;

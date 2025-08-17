-- 01_data_cleaning.sql

-- Remove rows with missing or invalid latitude/longitude
DELETE FROM airbnb_data
WHERE lat IS NULL OR long IS NULL;

-- Remove rows with negative or zero price (after converting to numeric)
-- (Assume price is stored as string with $ sign, e.g., '$100')
UPDATE airbnb_data
SET price = REPLACE(price, '$', '');
UPDATE airbnb_data
SET price = NULL WHERE price = '' OR price IS NULL;
ALTER TABLE airbnb_data ALTER COLUMN price TYPE FLOAT USING price::FLOAT;
DELETE FROM airbnb_data WHERE price <= 0;

-- Remove rows with missing room type or neighbourhood
DELETE FROM airbnb_data
WHERE "room type" IS NULL OR neighbourhood IS NULL;

-- Drop the license column (all values missing)
ALTER TABLE airbnb_data DROP COLUMN IF EXISTS license;

-- =====================================================
-- Project: Rossmann Retail Sales Forecasting
-- Database: rossmann_retail
-- Purpose: Data Validation and Quality Checks
-- =====================================================


-- 1. Check total number of stores
-- Expected: 1115

SELECT COUNT(*) AS total_stores
FROM stores;


-- 2. Check total number of sales records
-- Expected: 1017209

SELECT COUNT(*) AS total_sales_records
FROM sales;


-- 3. Check number of unique stores in sales data
-- Expected: 1115

SELECT COUNT(DISTINCT store_id) AS unique_stores
FROM sales;


-- 4. Check date range
-- Expected: 2013-01-01 to 2015-07-31

SELECT MIN(date) AS start_date,
       MAX(date) AS end_date
FROM sales;


-- 5. Check duplicate store IDs
-- Expected: 0 rows

SELECT store_id, COUNT(*) AS duplicate_count
FROM stores
GROUP BY store_id
HAVING COUNT(*) > 1;


-- 6. Check duplicate store-date combinations
-- Expected: 0 rows

SELECT store_id, date, COUNT(*) AS duplicate_count
FROM sales
GROUP BY store_id, date
HAVING COUNT(*) > 1;


-- 7. Check unmatched store IDs
-- Expected: 0 rows

SELECT sales.store_id
FROM sales
LEFT JOIN stores
    ON sales.store_id = stores.store_id
WHERE stores.store_id IS NULL;


-- 8. Check missing values in essential sales columns

SELECT
    COUNT(*) - COUNT(store_id) AS missing_store_id,
    COUNT(*) - COUNT(date) AS missing_date,
    COUNT(*) - COUNT(sales) AS missing_sales,
    COUNT(*) - COUNT(customers) AS missing_customers,
    COUNT(*) - COUNT(open) AS missing_open,
    COUNT(*) - COUNT(promo) AS missing_promo
FROM sales;


-- 9. Check missing values in store metadata

SELECT
    COUNT(*) - COUNT(competition_distance)
        AS missing_competition_distance,
    COUNT(*) - COUNT(competition_open_since_month)
        AS missing_competition_month,
    COUNT(*) - COUNT(competition_open_since_year)
        AS missing_competition_year,
    COUNT(*) - COUNT(promo2_since_week)
        AS missing_promo2_week,
    COUNT(*) - COUNT(promo2_since_year)
        AS missing_promo2_year,
    COUNT(*) - COUNT(promo_interval)
        AS missing_promo_interval
FROM stores;


-- 10. Check negative sales or customer counts
-- Expected: 0 rows

SELECT *
FROM sales
WHERE sales < 0 OR customers < 0;


-- 11. Check invalid binary flag values
-- Expected: 0 rows

SELECT *
FROM sales
WHERE open NOT IN (0, 1)
   OR promo NOT IN (0, 1)
   OR school_holiday NOT IN (0, 1);


-- 12. Check sales recorded when stores are closed
-- Expected: 0 rows

SELECT *
FROM sales
WHERE open = 0 AND sales > 0;
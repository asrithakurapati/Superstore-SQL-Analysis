
-- =====================================================
-- Project: Superstore SQL Analysis
-- File: 02_data_validation.sql
-- Purpose: Validate the imported Superstore data
-- =====================================================

USE superstore_db;

-- 1. Check total rows and unique row IDs
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT row_id) AS unique_row_ids
FROM superstore_staging;


-- 2. Check duplicate row IDs
SELECT
    row_id,
    COUNT(*) AS occurrences
FROM superstore_staging
GROUP BY row_id
HAVING COUNT(*) > 1;


-- 3. Check missing values in important columns
SELECT
    SUM(row_id IS NULL) AS missing_row_id,
    SUM(order_id IS NULL OR TRIM(order_id) = '') AS missing_order_id,
    SUM(order_date IS NULL OR TRIM(order_date) = '') AS missing_order_date,
    SUM(ship_date IS NULL OR TRIM(ship_date) = '') AS missing_ship_date,
    SUM(ship_mode IS NULL OR TRIM(ship_mode) = '') AS missing_ship_mode,
    SUM(customer_id IS NULL OR TRIM(customer_id) = '') AS missing_customer_id,
    SUM(customer_name IS NULL OR TRIM(customer_name) = '') AS missing_customer_name,
    SUM(segment IS NULL OR TRIM(segment) = '') AS missing_segment,
    SUM(country IS NULL OR TRIM(country) = '') AS missing_country,
    SUM(city IS NULL OR TRIM(city) = '') AS missing_city,
    SUM(state IS NULL OR TRIM(state) = '') AS missing_state,
    SUM(postal_code IS NULL OR TRIM(postal_code) = '') AS missing_postal_code,
    SUM(region IS NULL OR TRIM(region) = '') AS missing_region,
    SUM(product_id IS NULL OR TRIM(product_id) = '') AS missing_product_id,
    SUM(category IS NULL OR TRIM(category) = '') AS missing_category,
    SUM(sub_category IS NULL OR TRIM(sub_category) = '') AS missing_sub_category,
    SUM(product_name IS NULL OR TRIM(product_name) = '') AS missing_product_name,
    SUM(sales IS NULL) AS missing_sales,
    SUM(quantity IS NULL) AS missing_quantity,
    SUM(discount IS NULL) AS missing_discount,
    SUM(profit IS NULL) AS missing_profit
FROM superstore_staging;

-- 4. Check invalid numeric values
SELECT *
FROM superstore_staging
WHERE sales < 0
   OR quantity <= 0
   OR discount < 0
   OR discount > 1
   OR sales IS NULL
   OR quantity IS NULL
   OR discount IS NULL
   OR profit IS NULL;


-- 5. Check invalid date formats
SELECT *
FROM superstore_staging
WHERE
    (
        NULLIF(TRIM(order_date), '') IS NOT NULL
        AND STR_TO_DATE(TRIM(order_date), '%m/%d/%Y') IS NULL
    )
    OR
    (
        NULLIF(TRIM(ship_date), '') IS NOT NULL
        AND STR_TO_DATE(TRIM(ship_date), '%m/%d/%Y') IS NULL
    );


-- 6. Check shipping dates before order dates
SELECT *
FROM superstore_staging
WHERE STR_TO_DATE(
          NULLIF(TRIM(order_date), ''),
          '%m/%d/%Y'
      ) IS NOT NULL
  AND STR_TO_DATE(
          NULLIF(TRIM(ship_date), ''),
          '%m/%d/%Y'
      ) IS NOT NULL
  AND STR_TO_DATE(
          TRIM(ship_date), '%m/%d/%Y'
      ) < STR_TO_DATE(
          TRIM(order_date), '%m/%d/%Y'
      );


-- 7. Check customer IDs not present in customers table
SELECT DISTINCT
    s.customer_id
FROM superstore_staging s
LEFT JOIN customers c
    ON s.customer_id = c.customer_id
WHERE c.customer_id IS NULL;


-- 8. Check product IDs not present in products table
SELECT DISTINCT
    s.product_id
FROM superstore_staging s
LEFT JOIN products p
    ON s.product_id = p.product_id
WHERE p.product_id IS NULL;


-- 9. Summary of key numeric metrics
SELECT
    COUNT(*) AS total_rows,
    ROUND(SUM(sales), 2) AS total_sales,
    SUM(quantity) AS total_quantity,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(AVG(discount), 4) AS average_discount
FROM superstore_staging;


-- 10. Check numeric ranges
SELECT
    MIN(sales) AS min_sales,
    MAX(sales) AS max_sales,
    MIN(profit) AS min_profit,
    MAX(profit) AS max_profit,
    MIN(discount) AS min_discount,
    MAX(discount) AS max_discount,
    MIN(quantity) AS min_quantity,
    MAX(quantity) AS max_quantity
FROM superstore_staging;


-- 11. Check date ranges
SELECT
    MIN(
        STR_TO_DATE(
            NULLIF(TRIM(order_date), ''),
            '%m/%d/%Y'
        )
    ) AS first_order_date,

    MAX(
        STR_TO_DATE(
            NULLIF(TRIM(order_date), ''),
            '%m/%d/%Y'
        )
    ) AS last_order_date,

    MIN(
        STR_TO_DATE(
            NULLIF(TRIM(ship_date), ''),
            '%m/%d/%Y'
        )
    ) AS first_ship_date,

    MAX(
        STR_TO_DATE(
            NULLIF(TRIM(ship_date), ''),
            '%m/%d/%Y'
        )
    ) AS last_ship_date
FROM superstore_staging;


-- 12. Check sales and profit by category
SELECT
    category,
    COUNT(*) AS total_records,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore_staging
GROUP BY category
ORDER BY total_sales DESC;


-- 13. Check sales and profit by year
SELECT
    YEAR(
        STR_TO_DATE(
            NULLIF(TRIM(order_date), ''),
            '%m/%d/%Y'
        )
    ) AS order_year,
    COUNT(*) AS total_records,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore_staging
WHERE STR_TO_DATE(
          NULLIF(TRIM(order_date), ''),
          '%m/%d/%Y'
      ) IS NOT NULL
GROUP BY order_year
ORDER BY order_year;

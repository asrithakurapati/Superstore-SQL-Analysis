
-- =====================================================
-- Project: Superstore SQL Analysis
-- File: 03_business_analysis.sql
-- Purpose: Analyze Superstore business performance
-- =====================================================

USE superstore_db;


-- =====================================================
-- EASY LEVEL
-- =====================================================


-- 1. Get All Columns from the Orders Table

SELECT *
FROM orders;


-- 2. Get order_id, sales, and profit Columns

SELECT order_id, sales, profit
FROM orders;


-- 3. Get order_id and sales; Alias sales as revenue

SELECT
    order_id,
    sales AS revenue
FROM orders;


-- 4. Get a Unique List of All Regions

SELECT DISTINCT region
FROM orders;


-- 5. Get order_id and sales, Ordered from Highest Sales to Lowest

SELECT order_id, sales
FROM orders
ORDER BY sales DESC;

-- Key Finding: The highest sales value in the reference dataset is $22,638.48.


-- 6. Get the First 5 Rows from the Orders Table

SELECT *
FROM orders
LIMIT 5;


-- 7. Get All Orders Where Sales Are Greater Than $1,000

SELECT *
FROM orders
WHERE sales > 1000;

-- Key Finding: 1,862 order records have sales greater than $1,000 in the reference dataset.


-- 8. Get All Orders from the West Region Where Profit Is Greater Than $100

SELECT *
FROM orders
WHERE region = 'West'
  AND profit > 100;

-- Key Finding: 1,149 order records from the West region have a profit greater than $100 per record.


-- 9. Get All Orders in the Technology or Furniture Category

SELECT *
FROM orders
WHERE category IN ('Technology', 'Furniture');

-- Key Finding: 5,009 order records belong to the Technology or Furniture categories.


-- 10. Get All Orders Where Discount Is Between 0.2 and 0.4

SELECT *
FROM orders
WHERE discount BETWEEN 0.2 AND 0.4;

-- Key Finding: 3,421 order records have discounts between 20% and 40%.


-- 11. Get All Orders Where customer_id Starts with 'AA'

SELECT *
FROM orders
WHERE customer_id LIKE 'AA%';

-- Key Finding: 37 order records belong to customers whose IDs start with 'AA'.


-- 12. Get All Orders Where Discount Is Missing

SELECT *
FROM orders
WHERE discount IS NULL;

-- Key Finding: No missing discount values were found in the reference dataset.


-- 13. Get All Orders Where Discount Is Not Missing, Sorted by Sales Highest First

SELECT *
FROM orders
WHERE discount IS NOT NULL
ORDER BY sales DESC;


-- =====================================================
-- MEDIUM LEVEL
-- =====================================================


-- 14. Get the Total Sales, Average Profit, and Total Number of Orders

SELECT
    SUM(sales) AS total_sales,
    AVG(profit) AS avg_profit,
    COUNT(*) AS num_orders
FROM orders;

-- Key Finding: The Superstore dataset generated $2,297,200.86 in total sales across 9,994 order records, with an average profit of $28.66 per record.


-- 15. Get the Total Sales and Number of Orders for Each Region

SELECT
    region,
    SUM(sales) AS total_sales,
    COUNT(*) AS num_orders
FROM orders
GROUP BY region;

-- Key Finding: The West region leads with $725,457.82 in sales across 3,203 order records, followed by the East region.


-- 16. Get the Average Profit for Each Category, Sorted from Highest to Lowest

SELECT
    category,
    AVG(profit) AS avg_profit
FROM orders
GROUP BY category
ORDER BY avg_profit DESC;

-- Key Finding: Technology has the highest average profit ($51.22), while Furniture has the lowest average profit ($5.19).


-- 17. Get the Total Sales for Each Region and Category Combination

SELECT
    region,
    category,
    SUM(sales) AS total_sales
FROM orders
GROUP BY region, category
ORDER BY region, total_sales DESC;


-- 18. Get the Regions Where Total Sales Are Greater Than $500,000

SELECT
    region,
    SUM(sales) AS total_sales
FROM orders
GROUP BY region
HAVING SUM(sales) > 500000;

-- Key Finding: West, East, and Central each generated more than $500,000 in sales. The South region did not meet this threshold.


-- 19. Get Sub-Categories Where Average Discount Is Above 0.3, Sorted by Average Discount

SELECT
    sub_category,
    AVG(discount) AS avg_discount
FROM orders
GROUP BY sub_category
HAVING AVG(discount) > 0.3
ORDER BY avg_discount DESC;

-- Key Finding: Tables has the highest average discount (0.39), followed by Bookcases (0.36) and Supplies (0.35).


-- 20. Get All Orders with the Matching Customer Name

SELECT
    o.order_id,
    c.customer_name,
    o.sales,
    o.profit
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id;


-- 21. Get All Orders with the Matching Customer Name and Product Name

SELECT
    o.order_id,
    c.customer_name,
    p.product_name,
    o.sales,
    o.profit
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id
INNER JOIN products p
    ON o.product_id = p.product_id;


-- 22. Get All Customers and Their Orders, Including Customers with No Orders

SELECT
    c.customer_name,
    o.order_id,
    o.order_date,
    o.sales
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id;


-- 23. Get Total Sales and Number of Orders for Each Customer, Sorted Highest First

SELECT
    c.customer_name,
    SUM(o.sales) AS total_sales,
    COUNT(*) AS num_orders
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id
GROUP BY c.customer_name
ORDER BY total_sales DESC;

-- Key Finding: Sean Miller has the highest total sales ($25,043.05) across 9 order records in the reference dataset.


-- 24. Get Number of Orders and Total Sales for Each Product Category Using the Products Table

SELECT
    p.category,
    COUNT(*) AS num_orders,
    SUM(o.sales) AS total_sales
FROM orders o
INNER JOIN products p
    ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY total_sales DESC;

-- Key Finding: Technology generates the highest total sales ($836,154.03), while Office Supplies has the highest order record count (6,026).


-- =====================================================
-- ADVANCED LEVEL - WINDOW FUNCTIONS
-- =====================================================


-- 25. Rank All Customers by Total Sales; Highest Sales = Rank 1

SELECT
    c.customer_name,
    SUM(o.sales) AS total_sales,
    RANK() OVER (
        ORDER BY SUM(o.sales) DESC
    ) AS sales_rank
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
GROUP BY c.customer_name;

-- Key Finding: Sean Miller ranks first with total sales of $25,043.05, followed by Tamara Chand with $19,052.22.


-- 26. Assign a Row Number to Each Order Within Each Region, Ordered by Sales Highest to Lowest

SELECT
    order_id,
    region,
    sales,
    ROW_NUMBER() OVER (
        PARTITION BY region
        ORDER BY sales DESC
    ) AS row_num
FROM orders;


-- 27. Get the Top 3 Orders by Sales for Each Region

SELECT *
FROM (
    SELECT
        order_id,
        region,
        sales,
        ROW_NUMBER() OVER (
            PARTITION BY region
            ORDER BY sales DESC
        ) AS row_num
    FROM orders
) ranked
WHERE row_num <= 3;

-- Key Finding: The query returns 12 rows, identifying the top 3 orders from each of the 4 regions.


-- 28. Show Each Order's Sales and the Previous Order's Sales, Ordered by Date

SELECT
    order_id,
    order_date,
    sales,
    LAG(sales) OVER (
        ORDER BY order_date
    ) AS prev_sale,
    sales - LAG(sales) OVER (
        ORDER BY order_date
    ) AS sales_change
FROM orders;


-- 29. Show the Running Total of Sales Within Each Region

SELECT
    order_id,
    region,
    order_date,
    sales,
    SUM(sales) OVER (
        PARTITION BY region
        ORDER BY order_date
    ) AS running_total
FROM orders;

-- Key Finding: The running total resets for each region. For example, Central's first few running totals are $209.94, $317.47, $485.37, and $2,734.47.


-- =====================================================
-- ADVANCED LEVEL - COMMON TABLE EXPRESSIONS (CTEs)
-- =====================================================


-- 30. Find the Region with the Highest Total Sales, Then Get All Technology Orders from That Region

WITH top_region AS (
    SELECT
        region,
        SUM(sales) AS total_sales
    FROM orders
    GROUP BY region
    ORDER BY total_sales DESC
    LIMIT 1
)
SELECT
    o.order_id,
    o.region,
    o.category,
    o.sales,
    o.profit
FROM orders o
JOIN top_region t
    ON o.region = t.region
WHERE o.category = 'Technology';

-- Key Finding: West is the highest-performing region with $725,457.82 in total sales. It has 412 Technology order records.


-- 31. Find All Customers with Total Sales Above $5,000, Then Get Their 10 Most Recent Orders

WITH high_value AS (
    SELECT
        customer_id,
        SUM(sales) AS total_sales
    FROM orders
    GROUP BY customer_id
    HAVING SUM(sales) > 5000
)
SELECT
    o.order_id,
    c.customer_name,
    o.order_date,
    o.sales,
    o.profit
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN high_value h
    ON o.customer_id = h.customer_id
ORDER BY o.order_date DESC
LIMIT 10;


-- 32. Calculate Each Region's Total Sales and Its Percentage of Total Company Sales

WITH region_sales AS (
    SELECT
        region,
        SUM(sales) AS total_sales
    FROM orders
    GROUP BY region
),
company_total AS (
    SELECT
        SUM(sales) AS grand_total
    FROM orders
)
SELECT
    r.region,
    r.total_sales,
    ROUND(
        r.total_sales * 100.0 / c.grand_total,
        2
    ) AS pct_of_total
FROM region_sales r
CROSS JOIN company_total c
ORDER BY r.total_sales DESC;

-- Key Finding: West contributes the highest share of company sales (31.58%), while South contributes the lowest (17.05%).


-- =====================================================
-- END OF BUSINESS ANALYSIS
-- =====================================================


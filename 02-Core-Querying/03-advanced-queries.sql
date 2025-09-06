-- Module 2: Advanced SQL Queries
-- Ee file lo manam `Advanced_Scenarios.md` lo nerchukunna `IS NULL` and `CASE` lanti
-- powerful concepts ni use chesi, konni tricky, interview-level questions ni solve chestunnam.

-- ----------------------------------------------------------------
-- Query 1: Handling NULL values
-- ----------------------------------------------------------------
-- Goal: Evaru refer cheyakunda, direct ga join ayina customers evaru?
-- Concept: `IS NULL`

SELECT
    customer_id,
    customer_name,
    email,
    join_date
FROM
    Customers
WHERE
    referred_by IS NULL; -- Note: `referred_by = NULL` ani rayakudadu!

-- ----------------------------------------------------------------
-- Query 2: Conditional Logic with CASE
-- ----------------------------------------------------------------
-- Goal: Products anni vaati price batti 'Budget', 'Mid-Range', and 'Premium' ga classify cheyyi.
-- Concept: `CASE` statement

SELECT
    product_name,
    price,
    CASE
        WHEN price < 10000 THEN 'Budget'
        WHEN price >= 10000 AND price < 75000 THEN 'Mid-Range'
        ELSE 'Premium' -- 75,000 or ekkuva unnavanni 'Premium'
    END AS price_category -- `AS` tho ee kotha (virtual) column ki oka peru isthunnam.
FROM
    Products
ORDER BY
    price; -- Price prakaram order cheste, result clear ga kanipistundi.

-- ----------------------------------------------------------------
-- Query 3: Combining multiple LIKE conditions
-- ----------------------------------------------------------------
-- Goal: Customer peru 'A' tho start avvali AND valla city peru lo 'bad' ane padam undali.
-- Concept: `LIKE` with `AND`

SELECT
    customer_name,
    city
FROM
    Customers
WHERE
    customer_name LIKE 'A%' -- 'A' tho start avvali
    AND city LIKE '%bad%'; -- 'bad' ane substring ekkadaina undochu (e.g., HyderaBAD, AhmedaBAD)

/*
Expected Result:
 customer_name |   city
---------------+-----------
 Arjun Kumar   | Hyderabad
 Anusha Reddy  | Bangalore  -- (After we updated it from Hyderabad)
*/

-- ----------------------------------------------------------------
-- Query 4: Tricky LIKE for patterns
-- ----------------------------------------------------------------
-- Goal: Correct ga rendu padalu (two words) unna product names ni kanukko.
-- Concept: Advanced `LIKE` patterns

SELECT
    product_name
FROM
    Products
WHERE
    product_name LIKE '% %' -- At least oka space undali (ante >1 word)
    AND product_name NOT LIKE '% % %'; -- Rendu spaces undakudadu (ante <3 words)

-- Ee combination manaki correct ga two-word names istundi.
/*
Expected Result:
   product_name
---------------------
 ZenBook Pro
 Galaxy S23 Ultra
 iPhone 15 Pro
 Dell XPS 15
 Wireless Mouse
 Mechanical Keyboard
 4K Monitor
 OnePlus 11
 SQL Deep Dive
 The Cloud Guide
 MacBook Air M3
 Pixel 8 Pro
*/

-- ----------------------------------------------------------------
-- Query 5: Subquery teaser with IN
-- ----------------------------------------------------------------
-- Goal: Order chesina 'Accessories' category products evo kanukko.
-- Concept: `IN` with a subquery (This is a sneak peek for Module 5!)

SELECT
    product_id,
    product_name
FROM
    Products
WHERE
    category = 'Accessories'
    AND product_id IN (SELECT DISTINCT product_id FROM Order_Items); -- `Order_Items` lo unna product_id latho match avvali.

/*
Expected Result:
 product_id |  product_name
------------+-------------------
        105 | Wireless Mouse
        106 | Mechanical Keyboard
        107 | 4K Monitor
*/

-- Done! You've now mastered the core of SQL querying. You can select, filter, sort, update, and categorize data like a pro!
-- Next up, Module 3, where we learn to summarize and analyze data using aggregations. Get ready for `GROUP BY`! 🚀

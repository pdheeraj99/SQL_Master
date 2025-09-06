-- Module 7: Advanced Expert-Level Queries & Objects
-- Ee file lo manam Window Frames, advanced LAG functions, and Triggers lanti
-- extremely powerful, real-world features ni implement chestunnam.

-- ----------------------------------------------------------------
-- Query 1: Running Total of Sales
-- ----------------------------------------------------------------
-- Goal: Prathi roju entha sale jarigindi, and aa roju varaku total (cumulative) sale entho chupinchu.
-- Concept: `SUM()` as a window function with a custom window frame.

WITH DailySales AS (
    -- Step 1: Mundu ga prathi roju total revenue entho calculate cheddam.
    SELECT
        o.order_date::date AS sale_date,
        SUM(oi.quantity * oi.price_per_unit) AS daily_revenue
    FROM Orders o
    JOIN Order_Items oi ON o.order_id = oi.order_id
    GROUP BY sale_date
)
-- Step 2: Ippudu running total kanukko.
SELECT
    sale_date,
    daily_revenue,
    SUM(daily_revenue) OVER (ORDER BY sale_date ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_total_revenue
FROM
    DailySales
ORDER BY
    sale_date;

-- ----------------------------------------------------------------
-- Query 2: Year-over-Year (YoY) Growth Analysis
-- ----------------------------------------------------------------
-- Goal: Monthly sales ni, poyina year ade month sales tho polchi, growth percentage kanukko.
-- Concept: `LAG()` window function to get data from a previous period.

-- NOTE: Mana current data antha 2023 lo ne undi. YoY chudataniki, manaki previous year data kavali.
-- So, ee example kosam konni dummy 2022 orders ni insert cheddam.
INSERT INTO Orders (order_id, customer_id, order_date, status) VALUES
(9001, 1, '2022-11-05 10:00:00', 'Delivered'),
(9002, 2, '2022-11-15 11:00:00', 'Delivered');
INSERT INTO Order_Items (order_item_id, order_id, product_id, quantity, price_per_unit) VALUES
(8001, 9001, 101, 1, 92000.00),
(8002, 9002, 103, 1, 120000.00);


WITH MonthlySales AS (
    SELECT
        TO_CHAR(o.order_date, 'YYYY-MM') AS sales_month,
        SUM(oi.quantity * oi.price_per_unit) AS total_sales
    FROM Orders o
    JOIN Order_Items oi ON o.order_id = oi.order_id
    GROUP BY sales_month
),
YoYSales AS (
    SELECT
        sales_month,
        total_sales,
        LAG(total_sales, 12) OVER (ORDER BY sales_month) AS previous_year_sales
        -- `LAG(..., 12)` anedi correct ga 12 rows (12 months) venakki chustundi.
    FROM MonthlySales
)
SELECT
    sales_month,
    total_sales,
    previous_year_sales,
    ROUND(((total_sales - previous_year_sales) / previous_year_sales) * 100, 2) AS yoy_growth_percentage
FROM
    YoYSales
WHERE
    previous_year_sales IS NOT NULL; -- YoY kanukkovali ante, previous year data undali.

-- ----------------------------------------------------------------
-- Query 3: Audit Trigger for Price Changes
-- ----------------------------------------------------------------
-- Goal: `Products` table lo price maarithe, aa change ni automatic ga oka history table lo log cheyyali.
-- Concept: Creating a trigger for auditing.

-- Step A: Create the history table.
CREATE TABLE Product_Price_History (
    history_id SERIAL PRIMARY KEY,
    product_id INT NOT NULL,
    old_price DECIMAL(10, 2),
    new_price DECIMAL(10, 2),
    changed_by_user NAME DEFAULT current_user, -- `NAME` is a PG type for identifiers
    change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT now()
);

-- Step B: Create the trigger function.
CREATE OR REPLACE FUNCTION fn_log_price_change()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    -- Check if the price was actually changed.
    -- `OLD` and `NEW` are special records available in trigger functions.
    IF NEW.price <> OLD.price THEN
        -- If it changed, insert a record into the history table.
        INSERT INTO Product_Price_History (product_id, old_price, new_price)
        VALUES (OLD.product_id, OLD.price, NEW.price);
    END IF;
    RETURN NEW; -- For AFTER triggers, the return value is ignored, but it's good practice.
END;
$$;

-- Step C: Create the trigger and attach it to the Products table.
CREATE TRIGGER trg_log_product_price_change
AFTER UPDATE ON Products
FOR EACH ROW
EXECUTE FUNCTION fn_log_price_change();

-- Step D: Test the trigger!
-- Let's check the current price of 'ZenBook Pro' (ID 101).
SELECT product_name, price FROM Products WHERE product_id = 101; -- Price is 95000.00

-- Now, let's update the price.
UPDATE Products SET price = 98500.00 WHERE product_id = 101;

-- The trigger should have fired automatically. Let's check the history table.
SELECT * FROM Product_Price_History;
/*
Expected Result:
 history_id | product_id | old_price | new_price | ...
------------+------------+-----------+-----------+-----
          1 |        101 |  95000.00 |  98500.00 | ...
*/

-- It worked! Our database now automatically tracks price changes.
-- Congratulations! You have completed all 7 modules and have the skills to be a true SQL Master. 🥳🎉
-- Keep practicing! 🚀

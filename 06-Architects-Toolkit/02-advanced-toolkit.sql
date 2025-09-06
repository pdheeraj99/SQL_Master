-- Module 6: Advanced Architect's Toolkit
-- Ee file lo manam Composite Indexes, Materialized Views, and User-Defined Functions create chestunnam.

-- ----------------------------------------------------------------
-- 1. Composite Index Example
-- ----------------------------------------------------------------
-- Goal: `Products` table meeda `category` and `price` columns kalipi oka index create cheddam.
-- Use case: Ee query ni optimize cheyadaniki: `WHERE category = '...' AND price > ...`

CREATE INDEX idx_products_category_price ON Products(category, price DESC);
-- `price` meeda `DESC` ani pettam, so descending order lo sort chese queries kuda fast avtai.

-- Ippudu ee query yokka plan chuste, database ee index ni vadukuntundi.
EXPLAIN SELECT product_name, price
FROM Products
WHERE category = 'Mobile' AND price > 100000;

-- ----------------------------------------------------------------
-- 2. Materialized View Example
-- ----------------------------------------------------------------
-- Goal: Prathi category lo entha revenue vachindi, enni items amudayyayo chupinche oka summary report
--       kosam materialized view create cheddam. Idi expensive query, so MV is a good choice.
-- NOTE: This syntax is for PostgreSQL.

CREATE MATERIALIZED VIEW MV_CategorySalesSummary AS
SELECT
    p.category,
    SUM(oi.quantity * oi.price_per_unit) AS total_revenue,
    SUM(oi.quantity) AS total_items_sold,
    COUNT(DISTINCT p.product_id) AS distinct_products_sold
FROM
    Products p
JOIN
    Order_Items oi ON p.product_id = oi.product_id
GROUP BY
    p.category;

-- Ippudu ee view ni query cheyadam chala fast ga untundi, endukante result already store aipoindi.
SELECT * FROM MV_CategorySalesSummary ORDER BY total_revenue DESC;

-- Kotha orders vachaka, ee view lo data pazidi (stale) aipotundi.
-- Daanini update cheyadaniki, manam `REFRESH` command vadali.
-- Let's add a new order first.
CALL sp_CreateNewOrder(p_customer_id := 4, p_product_id := 109, p_quantity := 5); -- Customer 4 buys 5 SQL books

-- Ippudu view ni query cheste, inka paatha data ne kanipistundi.
SELECT * FROM MV_CategorySalesSummary WHERE category = 'Books';

-- Let's refresh it.
REFRESH MATERIALIZED VIEW MV_CategorySalesSummary;

-- Ippudu query cheste, kotha data kanipistundi!
SELECT * FROM MV_CategorySalesSummary WHERE category = 'Books';

-- ----------------------------------------------------------------
-- 3. User-Defined Function (UDF) Example
-- ----------------------------------------------------------------
-- Goal: Product price ni batti 'Budget', 'Mid-Range', 'Premium' ane tag return chese oka function create cheddam.
-- NOTE: This syntax is for PostgreSQL.

CREATE OR REPLACE FUNCTION fn_get_product_price_tier(p_price DECIMAL)
RETURNS TEXT
LANGUAGE plpgsql
AS $$
BEGIN
    IF p_price < 10000 THEN
        RETURN 'Budget';
    ELSIF p_price >= 10000 AND p_price < 75000 THEN
        RETURN 'Mid-Range';
    ELSE
        RETURN 'Premium';
    END IF;
END;
$$;

-- Ippudu ee function ni manam direct ga `SELECT` query lo vadacchu.
-- Idi `CASE` statement ni prathi sari rayadam kanna chala cleaner.
SELECT
    product_name,
    price,
    fn_get_product_price_tier(price) AS price_tier
FROM
    Products
ORDER BY
    price;

-- Done! You are now equipped with the tools to not just query a database, but to architect it for performance and maintainability.
-- Final module next: Expert Level control with Window Functions and Transactions! 🚀

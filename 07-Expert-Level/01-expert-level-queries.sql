-- Module 7: Expert Level Assignments
-- Ee file lo manam Window Functions and Transactions lanti expert-level concepts ni use chestunnam.

-- ----------------------------------------------------------------
-- Assignment 1: Top 3 Products in Each Category (Window Function)
-- ----------------------------------------------------------------
-- Goal: Prathi `category` lo, price prakaram Top 3 highest-priced `products` evo kanukko.
-- Concept: `RANK()` window function.

-- Step 1: Mundu ga, prathi category lo unna products ki, price prakaram rank iddam.
--         Idi oka CTE lo cheste, code chala readable ga untundi.
WITH RankedProducts AS (
    SELECT
        product_name,
        category,
        price,
        RANK() OVER (PARTITION BY category ORDER BY price DESC) AS price_rank
        -- `PARTITION BY category`: Ranks ni prathi category lo separate ga reset chestundi.
        -- `ORDER BY price DESC`: Highest price ki rank 1 istundi.
        -- `RANK()`: Okavela ties unte, iddariki same rank istundi (e.g., 1, 2, 2, 4).
    FROM
        Products
)
-- Step 2: Ippudu ee ranked list lo nunchi, rank <= 3 unna vatini select cheddam.
SELECT
    category,
    product_name,
    price,
    price_rank
FROM
    RankedProducts
WHERE
    price_rank <= 3
ORDER BY
    category, price_rank;

-- ----------------------------------------------------------------
-- Assignment 2: Making our Stored Procedure Transactional
-- ----------------------------------------------------------------
-- Goal: `sp_CreateNewOrder` procedure ni oka `Transaction` lo pettu.
--       Oka step fail aithe, antha venakki vellipovali (`ROLLBACK`).

-- NOTE: PostgreSQL (PL/pgSQL) lo, oka stored procedure antha by default okate transaction lo run avtundi.
-- Edaina unhandled error (exception) vaste, adi automatic ga antha `ROLLBACK` chesestundi.
-- Manam ippudu `EXCEPTION` block add chesi, aa behavior ni inka clear ga, robust ga cheddam.

CREATE OR REPLACE PROCEDURE sp_CreateNewOrder_Transactional(
    p_customer_id INT,
    p_product_id INT,
    p_quantity INT
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_stock_quantity INT;
    v_product_price DECIMAL;
    v_new_order_id INT;
BEGIN
    -- The transaction starts implicitly when the procedure is called.

    -- Step 1: Check if product exists and get its price and stock.
    SELECT price, stock_quantity INTO v_product_price, v_stock_quantity
    FROM Products
    WHERE product_id = p_product_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Product with ID % not found.', p_product_id;
    END IF;

    -- Step 2: Check for sufficient stock.
    IF v_stock_quantity < p_quantity THEN
        RAISE EXCEPTION 'Not enough stock for product ID %. Available: %, Requested: %', p_product_id, v_stock_quantity, p_quantity;
    END IF;

    -- Step 3: Create a new order in the Orders table.
    INSERT INTO Orders (customer_id, status)
    VALUES (p_customer_id, 'Pending')
    RETURNING order_id INTO v_new_order_id;

    -- Step 4: Add the item to the Order_Items table.
    -- Let's imagine this step could fail. For example, if there's a constraint violation.
    INSERT INTO Order_Items (order_item_id, order_id, product_id, quantity, price_per_unit)
    VALUES (nextval('order_items_order_item_id_seq'), v_new_order_id, p_product_id, p_quantity, v_product_price);

    -- Step 5: Update the stock in the Products table.
    UPDATE Products
    SET stock_quantity = stock_quantity - p_quantity
    WHERE product_id = p_product_id;

    RAISE NOTICE 'Order ID % created successfully. Transaction will be committed.', v_new_order_id;
    -- If the procedure finishes without any error, the transaction is automatically committed.

EXCEPTION
    WHEN OTHERS THEN
        -- `WHEN OTHERS` catches any type of error.
        RAISE NOTICE 'An error occurred: %', SQLERRM;
        RAISE NOTICE 'Rolling back all changes for this order.';
        -- In PostgreSQL, the transaction is automatically rolled back when an exception is not handled
        -- within the block. By re-raising it, we ensure the caller knows about the failure.
        RAISE;
END;
$$;

-- How to test the transaction:
-- 1. Successful case:
-- CALL sp_CreateNewOrder_Transactional(p_customer_id := 8, p_product_id := 109, p_quantity := 1); -- This will succeed.

-- 2. Failure case:
-- Try to order more than the available stock.
-- The procedure will enter the EXCEPTION block, print our "Rolling back" message, and none of the changes
-- (like the new entry in the `Orders` table) will be saved. Data consistency is maintained!
-- CALL sp_CreateNewOrder_Transactional(p_customer_id := 8, p_product_id := 101, p_quantity := 1000); -- Will fail and rollback.

-- You have now mastered some of the most critical concepts for building reliable and powerful database applications.
-- The final step is to explore some advanced analytical queries and triggers. 🚀

-- Module 6: Architect's Toolkit Assignments
-- Ee file lo manam Indexes, Views, and Stored Procedures ni create chestunnam.

-- ----------------------------------------------------------------
-- Assignment 1: Creating an INDEX for Performance
-- ----------------------------------------------------------------
-- Goal: `Orders` table lo `customer_id` meeda **index** create cheyyi.

-- Why? `Orders` table ni manam `customer_id` tho chala sarlu filter cheyochu or `Customers`
-- table tho join cheyochu. Ee column meeda index unte, aa operations chala fast ga avtai.
-- Foreign Key columns are almost always the best candidates for indexes.

CREATE INDEX idx_orders_customer_id ON Orders(customer_id);

-- Query plan lo ee index use avtundo ledo chudataniki, manam `EXPLAIN` command vadacchu.
-- Example: `EXPLAIN SELECT * FROM Orders WHERE customer_id = 1;`

-- ----------------------------------------------------------------
-- Assignment 2: Creating a VIEW for Simplicity
-- ----------------------------------------------------------------
-- Goal: Andari customers and vaalla life-time spending chupinche oka **view** (`V_CustomerLifetimeValue`) create cheyyi.

-- `CREATE OR REPLACE VIEW` vadatam manchidi, so script ni malli run chesina error raadu.
CREATE OR REPLACE VIEW V_CustomerLifetimeValue AS
SELECT
    c.customer_id,
    c.customer_name,
    c.city,
    c.join_date,
    COALESCE(SUM(oi.quantity * oi.price_per_unit), 0) AS lifetime_spending
    -- `COALESCE` vadutunnam, endukante order pettani customer ki SUM NULL vastundi, daani badulu 0 chupiddam.
FROM
    Customers AS c
LEFT JOIN
    Orders AS o ON c.customer_id = o.customer_id -- LEFT JOIN to include customers with no orders
LEFT JOIN
    Order_Items AS oi ON o.order_id = oi.order_id
GROUP BY
    c.customer_id, c.customer_name, c.city, c.join_date;

-- Ippudu ee complex query antha `V_CustomerLifetimeValue` ane peru tho save aindi.
-- Manam daani meeda simple ga query cheyochu:
SELECT * FROM V_CustomerLifetimeValue ORDER BY lifetime_spending DESC;

-- ----------------------------------------------------------------
-- Assignment 3: Creating a STORED PROCEDURE for Programmability
-- ----------------------------------------------------------------
-- Goal: Input ga `customer_id`, `product_id`, and `quantity` theesukoni, kotha order create chese
--       oka **stored procedure** (`sp_CreateNewOrder`) rayi.

-- NOTE: Ee syntax PostgreSQL (PL/pgSQL) ki sambandinchinadi. Other databases (SQL Server, Oracle)
-- lo syntax verela untundi.

CREATE OR REPLACE PROCEDURE sp_CreateNewOrder(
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
    -- The `RETURNING` clause is a PostgreSQL feature to get the ID of the new row.
    INSERT INTO Orders (customer_id, status)
    VALUES (p_customer_id, 'Pending')
    RETURNING order_id INTO v_new_order_id;

    -- Step 4: Add the item to the Order_Items table.
    INSERT INTO Order_Items (order_id, product_id, quantity, price_per_unit)
    VALUES (v_new_order_id, p_product_id, p_quantity, v_product_price);

    -- Step 5: Update the stock in the Products table.
    UPDATE Products
    SET stock_quantity = stock_quantity - p_quantity
    WHERE product_id = p_product_id;

    -- Optional: Commit the transaction if not in auto-commit mode.
    -- COMMIT; -- (In Module 7, we will wrap this in a transaction block explicitly)

    RAISE NOTICE 'Successfully created order ID %.', v_new_order_id;
END;
$$;

-- How to run the procedure:
-- Let's say customer 2 wants to buy 1 'SQL Deep Dive' book (product_id 109)
-- CALL sp_CreateNewOrder(p_customer_id := 2, p_product_id := 109, p_quantity := 1);

-- Let's try to buy something out of stock.
-- CALL sp_CreateNewOrder(p_customer_id := 3, p_product_id := 113, p_quantity := 10); -- This will raise an exception.

-- Done! We have now created the key architectural components for our database. 🚀

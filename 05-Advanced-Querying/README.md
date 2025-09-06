# 🧩 Module 5: Advanced Querying (Subqueries & CTEs)

Complex problems ni solve cheyadaniki, simple queries ni kalipi, pedda queries ga build cheyadam ee module lo nerchukuntam. Think of it like building with LEGOs. You build small parts first, and then you connect them to create something amazing. Subqueries and CTEs are our LEGO blocks. 🧱

---

### Subqueries: A Query Within a Query

A subquery (or inner query) is a `SELECT` statement that is nested inside another main query. Ee subquery vachina result ni, main query vadukuntundi.

Subqueries can be used in:
*   `WHERE` clause (most common)
*   `FROM` clause (called a "derived table")
*   `SELECT` clause (called a "scalar subquery")

#### Types of Subqueries

1.  **Scalar Subquery:** Returns a single value (one row, one column).
    *   **Use Case:** Comparing a value to a single, calculated result.
    *   **Example:** `WHERE price > (SELECT AVG(price) FROM Products)`

2.  **Multi-row Subquery:** Returns a single column with multiple rows.
    *   **Use Case:** Checking if a value is present in a list of results.
    *   **Operators:** `IN`, `NOT IN`, `ANY`, `ALL`.
    *   **Example:** `WHERE customer_id IN (SELECT customer_id FROM Orders WHERE status = 'Pending')`

3.  **Derived Table:** A subquery in the `FROM` clause.
    *   **Use Case:** When you need to perform an aggregation or calculation first, and then join that result to another table.
    *   **Example:**
        ```sql
        SELECT ...
        FROM (SELECT category, AVG(price) as avg_cat_price FROM Products GROUP BY category) AS category_prices
        JOIN ...
        ```

**Problem with Subqueries:** Complex queries lo chala subqueries unte, code chala "nested" ga, unreadable ga aipotundi. Daaniki solution `CTE`s.

---

### CTEs (Common Table Expressions): The Readable Way ✨

A CTE is a temporary, named result set that you can reference within your main query. It's created using the `WITH` clause. CTEs make your queries much more readable, organized, and easier to debug.

**Think of it like giving a name to your subquery's result.**

**Structure:**
```sql
WITH MyTemporaryTableName AS (
    -- Your subquery goes here
    SELECT ... FROM ...
)
-- Now you can use "MyTemporaryTableName" like a real table
SELECT *
FROM MyTemporaryTableName
WHERE ...
```

**Example:** Find all products in the categories that have more than 3 products.

**Using Subquery (Hard to read):**
```sql
SELECT product_name, category
FROM Products
WHERE category IN (SELECT category FROM Products GROUP BY category HAVING COUNT(*) > 3);
```

**Using CTE (Easy to read):**
```sql
WITH PopularCategories AS (
    SELECT category
    FROM Products
    GROUP BY category
    HAVING COUNT(*) > 3
)
SELECT
    p.product_name,
    p.category
FROM
    Products p
JOIN
    PopularCategories pc ON p.category = pc.category;
```
Chusara? CTE tho logic antha `PopularCategories` ane block lo neatly separate aipoindi.

**Key Advantages of CTEs:**
*   **Readability:** Breaks a query into logical, easy-to-understand steps.
*   **Reusability:** You can refer to the same CTE multiple times in the query that follows.
*   **Recursion:** CTEs can even refer to themselves, which is used for complex hierarchical data problems (like org charts).

For modern SQL, CTEs are almost always preferred over complex subqueries. Let's practice them! 🚀

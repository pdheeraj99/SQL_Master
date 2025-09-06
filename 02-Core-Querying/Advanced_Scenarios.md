# 🧠 Module 2 - Advanced Scenario: Deeper Querying Techniques

Basic querying chestunnam, great! But interviews lo, they test your ability to handle tricky situations. Let's look at a few advanced concepts that will make your queries much more powerful.

---

### Handling `NULL`: The Art of Nothingness 🤷

Database lo `NULL` ante "value ledu" ani, adi "zero" or "empty string" kaadu. It's a special state of "unknown".

A very common mistake is trying to filter `NULL` values using `=`.
`WHERE referred_by = NULL` -> **Idi pani cheyadu!** ❌

`NULL` ni handle cheyadaniki, manam special operators vadali:
*   **`IS NULL`**: A column value `NULL` o kaado check chestundi.
*   **`IS NOT NULL`**: A column value `NULL` kaakunda, edoka value undaali ani check chestundi.

**Example:** Evaru refer cheyakunda join ayina customers ni kanukkovali.
```sql
SELECT customer_name, email
FROM Customers
WHERE referred_by IS NULL;
```
**Interview Tip:** `NULL` is not a value, it's a state. So you can't compare it with `=`, you have to check *if it is* `NULL`. This is a key distinction.

---

### The `CASE` Statement: Your Query's Swiss Army Knife 🇨🇭

`CASE` statement anedi `SELECT` lo ne `IF-THEN-ELSE` logic rayadaniki use avtundi. Deenitho manam data ni on-the-fly categorize cheyochu, custom labels create cheyochu, and chala interesting things cheyochu.

**Basic Structure:**
```sql
CASE
    WHEN condition1 THEN result1
    WHEN condition2 THEN result2
    ...
    ELSE result_else
END
```

**Example:** Products ni vaati price batti 'Budget', 'Mid-Range', 'Premium' ga classify cheddam.
```sql
SELECT
    product_name,
    price,
    CASE
        WHEN price < 10000 THEN 'Budget'
        WHEN price >= 10000 AND price < 75000 THEN 'Mid-Range'
        ELSE 'Premium'
    END AS price_category -- `AS` tho ee kotha column ki manam peru isthunnam.
FROM
    Products;
```
Ee `CASE` statement anedi prathi row meeda run ayi, price ni check chesi, correct category ni assign chestundi. Chala powerful kada?

---

### Sneak Peek: `WHERE` vs. `HAVING` 🤔

Manam ippudu `WHERE` clause tho rows ni filter chestunnam.
`WHERE` anedi rows ni groups ga cheyaka mundu (before aggregation) filter chestundi.

`GROUP BY` (next module lo chustam) tho data ni groups ga chesaka, aa groups ni filter cheyadaniki manam **`HAVING`** ane inko clause vadatam.

*   `WHERE`: Filters individual rows.
*   `HAVING`: Filters groups of rows.

Keep this in mind! It's one of the most classic SQL interview questions.

Ippudu ee advanced concepts ni use chesi, konni complex problems ni solve cheddam. Let's go to `03-advanced-queries.sql`. 🚀

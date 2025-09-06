# 📊 Module 3: Analyzing Data (Aggregations)

Simple ga data teeskuravadam kadu, daanini analyze chesi insights (anthar drushti) teeyadam ippudu nerchukuntam. "Motham entha ammudaindi?", "Average rating entha?", "Evaru top customer?" lanti prashnalaki samadhanam ee module lo dorukutundi.

---

### `GROUP BY`: Dividing into Groups 🍰

Imagine you have a basket of fruits. `GROUP BY` is like putting all the apples in one pile, all the bananas in another, and so on. Idi data ni oka common value aadharanga groups ga divide chestundi.

`GROUP BY` tarvata, manam aa group meeda "aggregate functions" ni apply cheyochu.

**Example:** Prathi category lo enni products unnayo chuddam.
```sql
SELECT category, COUNT(*)
FROM Products
GROUP BY category;
```
Ee query `Products` table ni 'Laptop', 'Mobile', 'Accessories' lanti groups ga visthundi, and `COUNT(*)` prathi group lo enni rows (products) unnayo lekkapedutundi.

---

### Aggregate Functions: The Calculators 🧮

Ee functions oka group of rows meeda pani chesi, okka single value ni result ga istayi.

*   **`COUNT()`:** Group lo enni rows unnayo lekkapedutundi.
    *   `COUNT(*)`: Anni rows ni lekkapedutundi.
    *   `COUNT(column_name)`: Aa column lo `NULL` kaani values enni unnayo lekkapedutundi.
    *   `COUNT(DISTINCT column_name)`: Aa column lo unique values enni unnayo lekkapedutundi.
*   **`SUM()`:** Group lo unna values anni kaluputundi (sum). (Numeric columns meeda matrame pani chestundi).
*   **`AVG()`:** Group lo unna values yokka sagatu (average) ni istundi.
*   **`MIN()``:** Group lo unna kanisa (minimum) value ni istundi.
*   **`MAX()`:** Group lo unna garishta (maximum) value ni istundi.

---

### `HAVING`: Filtering the Groups  Filtering the Groups 🔍

Idi chala important and common interview question: **What is the difference between `WHERE` and `HAVING`?**

*   **`WHERE`:** Rows ni group cheyaka *mundu* filter chestundi. Idi individual rows meeda pani chestundi.
*   **`HAVING`:** Rows ni group chesina *tarvata*, aa groups ni filter chestundi. Idi aggregate functions yokka result meeda pani chestundi.

**Simple Rule:** `WHERE` ni `GROUP BY` mundu vadali, `HAVING` ni `GROUP BY` tarvata vadali.

**Example:** ₹1,00,000 kanna ekkuva total stock value unna categories ni kanukko.
```sql
SELECT
    category,
    SUM(price * stock_quantity) AS total_stock_value
FROM
    Products
WHERE
    stock_quantity > 0 -- Step 1: Filter individual rows (WHERE)
GROUP BY
    category -- Step 2: Group the filtered rows
HAVING
    SUM(price * stock_quantity) > 100000; -- Step 3: Filter the resulting groups (HAVING)
```
Ikkada manam `SUM()` result ni filter chestunnam kabatti, `HAVING` vadali. `WHERE SUM(...) > 100000` ani rayadam tappu, endukante `WHERE` ki `SUM` ento teliyadu.

**SQL Query Order of Execution (Conceptual):**
`FROM` -> `WHERE` -> `GROUP BY` -> `HAVING` -> `SELECT` -> `ORDER BY`

Ee order teliste, `WHERE` vs `HAVING` confusion undadu.

Ready to analyze some data? Let's solve this module's assignments! 🚀

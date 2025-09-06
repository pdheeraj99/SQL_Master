# 🧠 Module 6 - Advanced Scenario: The Pro Architect's Toolkit

Basic Indexes, Views, and Procedures nerchukunnam. Ippudu, let's explore their advanced cousins. Ee concepts tho meeru high-performance, large-scale database systems ni design cheyagalaru.

---

### Composite Indexes (Multiple Columns, One Index)

Manam ippativaraku single column meeda index create chesam. Kaani, manam multiple columns meeda kalipi okate index create cheyochu. Deenine **Composite Index** antaru.

**When to use?** When you frequently filter or join on the *same set of columns* together.
**Example:**
```sql
-- Ee query ni fast cheyadaniki:
SELECT * FROM Products
WHERE category = 'Mobile' AND price > 50000;
```
Ee query kosam, `(category, price)` meeda oka composite index create cheste chala better performance untundi.
```sql
CREATE INDEX idx_products_category_price ON Products(category, price);
```
**Important:** The order of columns in the index matters! `(category, price)` ane index `WHERE category = 'Mobile'` ane query ki use avtundi. Kaani `WHERE price > 50000` ane query ki antha use avvakapovachu. Rule of thumb: equality check chese column ni mundu pettali.

---

### Materialized Views: A "Cached" View ⚡

Manam create chesina normal `View` anedi oka stored query matrame. Prathi sari manam view ni query chesinappudu, aa underlying query malli run avtundi. Report chala complex aithe, view kuda slow ga untundi.

A **Materialized View** is different. It not only stores the query, but it also **stores the result set** of the query, like a physical table.

**Normal View vs. Materialized View:**
*   **Normal View:** Virtual table. Always shows real-time data. Can be slow if the query is complex.
*   **Materialized View:** Physical table. Super fast to read from (it's just like `SELECT * FROM a_table`). But the data can be **stale** (pazipoyindi).

**How to update a Materialized View?**
You have to manually "refresh" it.
```sql
REFRESH MATERIALIZED VIEW MyMaterializedView;
```
**Use Case:** Expensive, complex reports that don't need to be 100% real-time. For example, a "Daily Sales Report" view that can be refreshed every night.

---

### User-Defined Functions (UDFs): Reusable Formulas ➗

Stored Procedures lane, UDFs kuda reusable code blocks. Kaani, a key difference undi:
*   **Stored Procedures:** Perform an *action* (like `INSERT`, `UPDATE`, `DELETE`). You `CALL` them.
*   **User-Defined Functions:** Return a *value* (or a table). You use them directly in your queries, just like built-in functions (`AVG()`, `COUNT()`).

**Example:** Product price batti 'Budget', 'Mid-Range', 'Premium' ane tag return chese oka function create cheddam.
```sql
CREATE FUNCTION fn_get_price_tier(price DECIMAL) RETURNS TEXT ...
```
Once created, you can use it like this:
```sql
SELECT
    product_name,
    price,
    fn_get_price_tier(price) AS price_tier
FROM
    Products;
```
This is much cleaner than writing a complex `CASE` statement every single time. UDFs are excellent for encapsulating reusable calculation logic.

Let's see these advanced tools in action in the next file! 🚀

# 🧠 Module 3 - Advanced Scenario: Supercharging Your Aggregations

Basic aggregations cheyadam vachindi. Ippudu, let's level up. Real-world data analysis ki inkonni powerful techniques nerchukundam.

---

### Grouping by Multiple Columns 📊

Manam `GROUP BY` lo okate column kakunda, multiple columns kuda ivvochu. Appudu, aa columns yokka unique combination ki oka group create avtundi.

**Example:** Prathi category lo, prathi city nunchi entha mandhi customers unnaro kanukkovali.
```sql
SELECT
    p.category,
    c.city,
    COUNT(DISTINCT c.customer_id) as number_of_customers
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
GROUP BY
    p.category, -- Mundu category tho group chesi...
    c.city;     -- ...tarvata aa category lo city tho group chestundi.
```
Result lo `('Laptop', 'Hyderabad')`, `('Laptop', 'Bangalore')`, `('Mobile', 'Hyderabad')` lanti unique combinations ki customer count vastundi.

---

### The Logical Order of SQL Execution 📜

Idi SQL lo "secret" lanti concept. Manam query ni `SELECT... FROM... WHERE...` ani rastam, kaani database daanini verokala execute chestundi. Ee order teliyadam chala important.

**The Real Order:**
1.  **`FROM` / `JOIN`**: First, database tables ni theeskuni, join chestundi. Oka pedda virtual table create avtundi.
2.  **`WHERE`**: Next, ee pedda table lo unna individual rows ni filter chestundi.
3.  **`GROUP BY`**: Migilina rows ni groups ga divide chestundi.
4.  **`HAVING`**: Aa groups ni filter chestundi.
5.  **`SELECT`**: Ippudu, కావలసిన columns ni select chestundi. Aggregate functions (`SUM`, `COUNT`) ikkade calculate avtai.
6.  **`DISTINCT`**: Duplicate rows ni remove chestundi.
7.  **`ORDER BY`**: Final results ni sort chestundi.
8.  **`LIMIT` / `OFFSET`**: Enni rows chupinchalo decide chestundi.

**Why is this important?**
*   **Question:** `WHERE` clause lo `SELECT` lo create chesina alias (`AS total_sales`) ni enduku vadalemu?
*   **Answer:** Because `WHERE` anedi `SELECT` kanna *mundu* execute avtundi. Appatiki aa alias inka create avvaledu! But `ORDER BY` lo vadacchu, endukante adi `SELECT` tarvata execute avtundi.

---

### Aggregations with `CASE`: A Powerful Combo 💪

Manam aggregate functions lopala `CASE` statements petti chala complex analysis cheyochu. Idi data ni "pivot" cheyadaniki (rows ni columns ga marchadaniki) similar ga use avtundi.

**Example:** Prathi category lo "Positive" reviews (rating 4 or 5) enni, "Negative" reviews (rating 1, 2, or 3) enni unnayo okate query lo chudali.
```sql
SELECT
    p.category,
    COUNT(CASE WHEN r.rating >= 4 THEN r.review_id END) AS positive_reviews,
    COUNT(CASE WHEN r.rating < 4 THEN r.review_id END) AS negative_reviews
FROM
    Product_Reviews r
JOIN
    Products p ON r.product_id = p.product_id
GROUP BY
    p.category;
```
Ikkada `COUNT` anedi `CASE` statement result `NULL` kakapothe ne lekkapedutundi. Chala clever kada?

Ee techniques tho, meeru data nunchi chala deep insights teeyagalaru. Let's practice them in `02-advanced-aggregation.sql`. 🚀

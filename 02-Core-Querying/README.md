# 🗣️ Module 2: Talking to the Database (Core Querying)

Welcome to Module 2! Ippudu manam database tho matladadam, prashnalu adagadam, and manaki కావలసిన data ni teeskuravadam nerchukuntam. Idi SQL lo atyanta mukhyamaina module. Ready aa? Let's start talking! 💬

---

### `SELECT`, `FROM`, `WHERE`: The Golden Trio ✨

Ee moodu commands SQL querying ki foundation.
*   `SELECT`: Ee columns కావాలో cheptundi. `*` (star) isthe, anni columns vastai.
*   `FROM`: Ye table nunchi data కావాలో cheptundi.
*   `WHERE`: Vachina data lo nunchi, manaki కావలసిన specific rows ni filter cheyadaniki use avtundi.

**Structure:**
```sql
SELECT column1, column2, ...
FROM table_name
WHERE condition;
```
**Example:** `Products` table nunchi 'Laptop' category lo unna products ni teeddam.
```sql
SELECT product_name, price
FROM Products
WHERE category = 'Laptop';
```

---

### Operators: The Decision Makers 🎛️

`WHERE` clause lo conditions pettadaniki manam ee operators vadatam.
*   `=`: Equal to
*   `>`: Greater than
*   `<`: Less than
*   `>=`: Greater than or equal to
*   `<=`: Less than or equal to
*   `<>` or `!=`: Not equal to
*   `AND`: Rendu conditions `true` aithe ne, row select avtundi.
*   `OR`: Edoka condition `true` aina, row select avtundi.
*   `NOT`: Condition ni reverse chestundi.

**Example:** Price ₹50,000 kanna ekkuva, and stock 10 kanna thakkuva unna products.
```sql
SELECT product_name, price, stock_quantity
FROM Products
WHERE price > 50000 AND stock_quantity < 10;
```

---

### Advanced Filtering: `IN`, `BETWEEN`, `LIKE` 🕵️

*   **`IN`:** Oka list lo unna values tho match cheyadaniki. Chala `OR` conditions rayadam kanna idi better.
    *   `WHERE city IN ('Hyderabad', 'Bangalore', 'Chennai');`
*   **`BETWEEN`:** Oka range (inclusive) lo unna values ni select cheyadaniki.
    *   `WHERE price BETWEEN 20000 AND 50000;` (ante `price >= 20000 AND price <= 50000`)
*   **`LIKE`:** Text patterns ni match cheyadaniki. Idi chala powerful!
    *   `%` (percent sign): Represents zero, one, or multiple characters.
    *   `_` (underscore): Represents a single character.
    *   `WHERE product_name LIKE 'iPhone%';` ('iPhone' tho start ayyevi anni).
    *   `WHERE product_name LIKE '%Pro';` ('Pro' tho end ayyevi anni).
    *   `WHERE product_name LIKE '%Book%';` (ekkada 'Book' unna).

---

### `ORDER BY`: Putting Things in Order 🔼🔽

Vachina results ni oka specific order lo pettadaniki.
*   `ASC`: Ascending order (A-Z, 1-10). Idi default.
*   `DESC`: Descending order (Z-A, 10-1).

**Example:** Products ni price prakaram `DESC` (highest first) order lo chupinchu.
```sql
SELECT product_name, price
FROM Products
ORDER BY price DESC;
```

---

### More Useful Keywords 🔧

*   **`DISTINCT`:** Duplicate values ni theesesi, unique values matrame chupistundi.
    *   `SELECT DISTINCT city FROM Customers;` (Prathi city peru okkasare vastundi).
*   **`LIMIT n` / `TOP n`:** Results count ni limit cheyadaniki. (Syntax database ni batti maarutundi. PostgreSQL/MySQL lo `LIMIT`, SQL Server lo `TOP`).
    *   `SELECT * FROM Products LIMIT 5;` (First 5 products matrame chupistundi).

---

### `UPDATE` and `DELETE`: Be Careful! ⚠️

Ee commands tho manam existing data ni modify or delete cheyagalam. **Chala jagratha ga undali, especially `WHERE` clause lekunda vadithe antha data affect avtundi!**

*   **`UPDATE`:** Existing records ni marchadaniki.
    ```sql
    UPDATE Customers
    SET city = 'Bangalore'
    WHERE customer_id = 4; -- ALWAYS use WHERE with UPDATE!
    ```
*   **`DELETE`:** Records ni permanent ga theeseyadaniki.
    ```sql
    DELETE FROM Products
    WHERE product_id = 113; -- ALWAYS use WHERE with DELETE!
    ```

Ippudu ee concepts anni use chesi, mana assignment cheddam! Let's get querying! 🚀

# 🏛️ Module 6: The Architect's Toolkit (Performance & Programmability)

Ippudu manam data ni query cheyadam nunchi, database ni manage chese level ki velthunnam. An Architect doesn't just build the house; they make sure it's strong, fast, and secure. Ee module lo manam alanti tools gurinchi nerchukuntam.

---

### `Indexes`: The Database's Phonebook 📖

Imagine you have to find a specific topic in a 1000-page book with no index. You have to scan every single page. Chala time padutundi kada? Database lo `Index` lekapothe, adi kuda alage prathi row ni scan chestundi (`Full Table Scan`).

An `Index` is a special lookup table that the database search engine can use to speed up data retrieval. It's a performance-tuning tool.

*   **How it works:** An index creates a sorted copy of the column(s) you specify, with pointers back to the original rows. This allows the database to quickly find the rows it needs, just like you use a book's index to find the right page.
*   **Pros 👍:**
    *   Dramatically speeds up `SELECT` queries, especially with `WHERE` clauses and `JOIN`s.
*   **Cons 👎:**
    *   Slows down data modification (`INSERT`, `UPDATE`, `DELETE`), because every time you change data, the index must also be updated.
    *   Takes up extra disk space.
*   **When to use:** Columns that are frequently used in `WHERE` clauses, `JOIN` conditions (`FOREIGN KEY` columns are perfect candidates!), and `ORDER BY` clauses.

---

### `Views`: A Virtual Window into Your Data 🖼️

A `View` is simply a stored `SELECT` query that you can interact with as if it were a real table. It's a virtual table.

**Example:** Manam Module 4 lo 4 tables ni join chesi oka pedda report query rasam. Aa complex query ni oka `View` lo save cheste, next time antha type cheyakunda, simple ga `SELECT * FROM MyReportView;` ani anochu.

**Benefits:**
1.  **Simplicity:** Hides complex logic. Users can query a view without knowing about the underlying joins, calculations, or filters.
2.  **Security:** You can create a view that only shows certain columns or rows from a table. You can then give users access to the view, but not the underlying table, protecting sensitive data.
3.  **Consistency:** Ensures that everyone in your organization uses the same logic for a specific report or calculation.

---

### `Stored Procedures`: Reusable Code Blocks 🤖

A Stored Procedure is a block of pre-compiled SQL code (it can include `IF-ELSE` logic, loops, variable declarations) that is stored in the database and can be executed as a single unit. Think of it as a function or a mini-program.

**Example:** Oka kotha order create cheyali ante, manam chala steps follow avvali:
1.  `Orders` table lo insert cheyali.
2.  `Order_Items` table lo insert cheyali.
3.  `Products` table lo stock update cheyali.

Ee moodu operations ni oka Stored Procedure lo petti, `CALL sp_CreateNewOrder(...)` ani okka command tho run cheyochu.

**Benefits:**
1.  **Reusability:** Write once, call many times.
2.  **Performance:** Procedures are pre-compiled, so they can execute faster.
3.  **Reduced Network Traffic:** Instead of sending multiple SQL statements over the network, you just send one `CALL` statement.
4.  **Security:** Greatly reduces the risk of SQL Injection. You can grant a user permission to *execute* the procedure without giving them any permissions on the underlying tables.

**Important Note:** The syntax for creating stored procedures varies a lot between different database systems (e.g., PostgreSQL uses `PL/pgSQL`, SQL Server uses `T-SQL`).

Let's start building these architectural components! 🚀

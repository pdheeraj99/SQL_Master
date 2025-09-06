# 🏆 Module 7: Expert Level (Advanced Functions & Control)

Final level. Welcome to the SQL endgame. Ee concepts master chesthe, meeru ഏ problem ni ayina SQL tho solve cheyagalaru. Ikkada manam complex analysis and data integrity meeda focus chestam.

---

### Window Functions: The Power of Perspective 🧐

`GROUP BY` anedi rows ni collapse chesi, oka group ki okka result istundi. Kaani, manaki group lo unna prathi row ki, aa group context lo oka calculation cheyali anukunte? Appude **Window Functions** vastai.

A window function performs a calculation across a set of table rows that are somehow related to the current row. Idi `GROUP BY` la rows ni collapse cheyadu; prathi row ki result istundi.

The magic happens in the `OVER()` clause.
*   **`PARTITION BY`**: Divides the rows into partitions (like `GROUP BY`). The function is applied independently to each partition.
*   **`ORDER BY`**: Orders rows within each partition. This is essential for ranking functions.

#### Common Window Functions:

1.  **Ranking Functions:**
    *   `ROW_NUMBER()`: Assigns a unique number to each row within a partition (1, 2, 3, 4). Ties get different numbers.
    *   `RANK()`: Assigns a rank to each row. Ties get the *same* rank, but the next rank is skipped (1, 2, 2, 4).
    *   `DENSE_RANK()`: Ties get the same rank, and the next rank is *not* skipped (1, 2, 2, 3).

2.  **Offset Functions:**
    *   `LEAD()`: Accesses data from a subsequent row in the same result set without a self-join. (e.g., "ee order tarvata vachina order date enti?").
    *   `LAG()`: Accesses data from a previous row. (e.g., "ee order mundu vachina order date enti?").

3.  **Aggregate Functions as Window Functions:**
    *   `SUM() OVER (...)`, `AVG() OVER (...)`, etc.
    *   **Use Case:** Calculating running totals, moving averages, or comparing a row's value to the partition's average.

---

### Transactions: All or Nothing ⚖️

A Transaction is a sequence of operations performed as a single, logical unit of work. Ee unit lo unna anni operations succeed aithe ne, changes permanent ga save avtai (`COMMIT`). Okka operation fail aina, anni changes venakki vellipotai (`ROLLBACK`).

This is based on the **ACID** properties, which are fundamental to relational databases:
*   **A**tomicity: All operations in the transaction complete successfully, or none are performed at all.
*   **C**onsistency: The database remains in a consistent state before and after the transaction.
*   **I**solation: Concurrent transactions do not interfere with each other.
*   **D**urability: Once a transaction is committed, its changes are permanent.

**Commands:**
*   `BEGIN TRANSACTION` (or `START TRANSACTION`): Starts a transaction.
*   `COMMIT`: Saves all the work done in the transaction.
*   `ROLLBACK`: Undoes all the work done in the transaction.

**Use Case:** Our `sp_CreateNewOrder` procedure is a perfect example. `Orders` lo insert ayi, `Products` lo stock update avvadam lo fail aithe, manam inconsistent data tho migilipotam. Transaction tho, rendoo `ROLLBACK` avtai.

---

### Triggers: The Automated Watchdog 🐕

A Trigger is a special type of stored procedure that is automatically executed (it "fires") in response to a specific event on a table. The events are typically `INSERT`, `UPDATE`, or `DELETE`.

**Example:** `Products` table lo evaraina `price` ni update cheste, aa change ni automatic ga `Price_History` ane inko table lo log cheyali.

**When to use:**
*   **Auditing:** Logging changes made to data.
*   **Enforcing Complex Business Rules:** Rules that cannot be handled by simple `CHECK` constraints.
*   **Maintaining Data Integrity:** Automatically updating related data in other tables.

**Warning ⚠️:** Triggers work behind the scenes, which can sometimes make debugging difficult. Use them wisely and only when necessary. Overusing triggers can lead to complex, hard-to-maintain systems.

You are now ready to tackle the final assignments. Let's do it! 🚀

# 🧠 Module 5 - Advanced Scenario: Correlated Subqueries & Recursive CTEs

Subqueries and CTEs nerchukunnam. Ippudu, let's explore their most powerful forms. Ee concepts master chesthe, you can solve almost any data retrieval problem in SQL.

---

### `EXISTS`: Just Checking for Presence ✅

`EXISTS` anedi oka `boolean` operator. Daaniki pass chesina subquery lo kanisam okka row aina return aithe, `EXISTS` anedi `TRUE` istundi, lekapothe `FALSE` istundi.

**Key Points:**
*   It only cares if rows *exist*, not what's in them. So, `SELECT *`, `SELECT 1`, `SELECT 'abc'` anni okate result istayi.
*   It's often more efficient than `IN` or `COUNT()` because the database can stop searching as soon as it finds the first matching row.
*   `NOT EXISTS` is its opposite.

**Example:** At least one order pettina customers evaru?
```sql
SELECT c.customer_name
FROM Customers c
WHERE EXISTS (
    SELECT 1 -- We just need to check for existence
    FROM Orders o
    WHERE o.customer_id = c.customer_id -- This is a correlated subquery
);
```

---

### Correlated Subqueries: A "Row-by-Row" Conversation

A correlated subquery anedi oka special type of subquery, adi outer query meeda depend avtundi. Ante, **outer query lo unna prathi row ki, inner query malli run avtundi.**

In the above `EXISTS` example, `WHERE o.customer_id = c.customer_id` is the correlation. For each customer `c` in the outer query, the inner query runs to check if that specific `customer_id` exists in the `Orders` table.

**Correlated Subquery vs. `JOIN`:**
*   Chala sarlu, `JOIN` anedi better performance istundi.
*   Kaani konni sarlu, correlated subquery logic chala natural ga, easy ga anipistundi, especially `EXISTS` tho kalipi vadinappudu.

---

### Recursive CTEs: The Infinite Loop ♾️

Idi CTEs lo ne most advanced feature. Oka CTE danani ade refer cheskunte, daanini recursive CTE antaru. Idi hierarchical data (like org charts, family trees, folder structures, or our referral network) ni query cheyadaniki perfect tool.

A recursive CTE must have two parts:
1.  **Anchor Member:** Idi base case. Recursion ekkada start avvalo cheptundi. Idi non-recursive `SELECT` statement.
2.  **Recursive Member:** Idi recursive step. Idi `UNION ALL` tho anchor member ki connect cheyabadi untundi, and ee query lo CTE ne మళ్ళీ refer chestaru.

Recursion anedi recursive member lo emi rows return avvanappudu aagipotundi.

**Structure:**
```sql
WITH RECURSIVE MyHierarchy AS (
    -- 1. Anchor Member
    SELECT ... FROM ... WHERE condition -- The starting point

    UNION ALL

    -- 2. Recursive Member
    SELECT ...
    FROM MyTable t
    JOIN MyHierarchy h ON t.parent_id = h.child_id -- Joining with itself
)
SELECT * FROM MyHierarchy;
```
**Note:** `RECURSIVE` keyword syntax konni databases lo optional (e.g., SQL Server), konnitilo mandatory (e.g., PostgreSQL).

Ee concept tho manam referral chain ni explore cheddam. Let's go to the final SQL file for this module! 🚀

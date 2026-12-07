# DATABASE & SQL RULES
- **Query Optimization:** Never use `SELECT *` in production code; explicitly list needed columns. Eliminate N+1 queries using `JOIN` or batch fetching (`IN`), and enforce keyset/cursor pagination over large `OFFSET`.
- **Indexing Strategy:** Index foreign keys and columns in `WHERE`, `JOIN`, and `ORDER BY` clauses following the leftmost prefix rule for composite indexes. Avoid over-indexing write-heavy tables and never wrap indexed columns in functions (`LOWER(col)`).
- **Transactions & Concurrency:** Keep transactions short and strictly scoped to DB operations (never make external HTTP/RPC calls inside a transaction). Acquire locks in a consistent order to prevent deadlocks and use optimistic locking (version columns) for high-contention updates.
- **Safe Migrations (Zero-Downtime):** Follow the expand-and-contract pattern for breaking schema changes. Create indexes concurrently (`CREATE INDEX CONCURRENTLY`), add new columns as nullable first, and provide reversible `down` scripts.
- **Verification:** Run `EXPLAIN (ANALYZE, BUFFERS)` on all complex queries before shipping to confirm index usage and catch sequential scans.

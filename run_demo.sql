.timer on

-- ==========================================
-- TASK 03: INDEXES, TRANSACTIONS AND PLANS
-- Database: SQLite
-- ==========================================

-- 1. CREATE TABLE
DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
    id INTEGER PRIMARY KEY,
    customer_email TEXT NOT NULL,
    amount INTEGER NOT NULL
);

-- 2. INSERT 200,000 SAMPLE RECORDS
WITH RECURSIVE seq(x) AS (
    SELECT 1
    UNION ALL
    SELECT x + 1 FROM seq WHERE x < 200000
)
INSERT INTO orders (customer_email, amount)
SELECT
    'user' || (x % 50000) || '@example.com',
    (x % 500) + 10
FROM seq;

-- Verify total records
SELECT COUNT(*) AS total_orders FROM orders;

-- 3. QUERY PLAN BEFORE INDEXING
EXPLAIN QUERY PLAN
SELECT * FROM orders
WHERE customer_email = 'user42199@example.com';

-- Execute query before indexing
SELECT COUNT(*) AS matches_before_index
FROM orders
WHERE customer_email = 'user42199@example.com';

-- 4. CREATE INDEX
CREATE INDEX idx_orders_customer_email
ON orders(customer_email);

ANALYZE;

-- 5. QUERY PLAN AFTER INDEXING
EXPLAIN QUERY PLAN
SELECT * FROM orders
WHERE customer_email = 'user42199@example.com';

-- Execute query after indexing
SELECT COUNT(*) AS matches_after_index
FROM orders
WHERE customer_email = 'user42199@example.com';

-- 6. TRANSACTION ROLLBACK DEMONSTRATION

-- Check original record
SELECT * FROM orders WHERE id = 1;

-- Begin transaction
BEGIN TRANSACTION;

-- Delete a record temporarily
DELETE FROM orders WHERE id = 1;

-- Verify record is temporarily deleted
SELECT COUNT(*) AS records_during_transaction
FROM orders WHERE id = 1;

-- Roll back the transaction
ROLLBACK;

-- Verify record is restored
SELECT COUNT(*) AS records_after_rollback
FROM orders WHERE id = 1;

-- 7. FINAL VERIFICATION
SELECT COUNT(*) AS final_total_orders FROM orders;

-- ==========================================
-- END OF TASK 03
-- ==========================================

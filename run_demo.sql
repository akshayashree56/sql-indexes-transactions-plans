.timer on

-- Create the orders table
DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
    id INTEGER PRIMARY KEY,
    customer_email TEXT NOT NULL,
    amount INTEGER NOT NULL
);

-- Insert 200,000 sample records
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

-- BEFORE creating an index
EXPLAIN QUERY PLAN
SELECT * FROM orders
WHERE customer_email = 'user42199@example.com';

SELECT COUNT(*) FROM orders
WHERE customer_email = 'user42199@example.com';

-- Create an index
CREATE INDEX idx_orders_customer_email
ON orders(customer_email);

-- AFTER creating an index
EXPLAIN QUERY PLAN
SELECT * FROM orders
WHERE customer

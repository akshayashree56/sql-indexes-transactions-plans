# SQL Indexes, Transactions and Query Plans

## UpStartInterns Task 03

### Project Description
This project demonstrates three important SQL concepts using SQLite:

1. Indexes
2. Query Execution Plans
3. Transactions and Rollback

## Features

- Creates an orders table.
- Inserts 200,000 sample records.
- Displays query plans before and after indexing.
- Measures query execution time.
- Demonstrates transaction rollback.
- Verifies that deleted records are restored.

## Technologies Used

- SQLite
- SQL
- GitHub

## How to Run

Install SQLite and execute:

sqlite3 demo.db < run_demo.sql

## Expected Results

Before indexing:
- Query plan should show SCAN orders.

After indexing:
- Query plan should show SEARCH orders USING INDEX.

Transaction:
- Deletes records inside a transaction.
- ROLLBACK cancels the deletion.
- Original records remain unchanged.

## Author

Akshaya Shree

## Assignment

UpStartInterns - Task 03
## Query Plan and Performance Verification

This project compares SQL query performance before and after indexing.

### Before Indexing
Expected query plan: SCAN orders

### After Indexing
Expected query plan: SEARCH orders USING INDEX

Execution time is measured using the SQLite timer.

## Transaction Rollback Verification

The SQL script demonstrates transaction rollback.

1. Begin a transaction.
2. Delete an order.
3. Verify the order was deleted.
4. Execute ROLLBACK.
5. Verify the deleted order was restored.

Expected results:
- During transaction: 0 records
- After rollback: 1 record

## Execution Evidence

Actual execution results and timings will be added
after running the SQL script in SQLite.

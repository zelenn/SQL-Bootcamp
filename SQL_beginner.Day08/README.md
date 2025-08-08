# Day 08 - SQL Bootcamp

## _Transaction Isolation and Anomalies_

This day focuses on database transaction isolation levels and common concurrency anomalies.

---

![schema](misc/images/schema.png)

## Exercises

### ✅ Exercise 00 - Transaction visibility  
Task: Demonstrate uncommitted changes aren't visible  
Concept: Transaction isolation  
Technique: Basic transaction flow  
SQL: `BEGIN`, `UPDATE`, `COMMIT`

### ✅ Exercise 01 - Lost Update  
Task: Show lost update anomaly in READ COMMITTED  
Concept: Concurrent write conflict  
Technique: Parallel updates  
SQL: Concurrent transactions with updates

### ✅ Exercise 02 - Repeatable Read protection  
Task: Test lost update in REPEATABLE READ  
Concept: Isolation level differences  
Technique: Explicit isolation setting  
SQL: `SET TRANSACTION ISOLATION LEVEL`

### ✅ Exercise 03 - Non-repeatable read  
Task: Demonstrate read inconsistency  
Concept: Mid-transaction data change  
Technique: Read-update-read pattern  
SQL: Interleaved SELECT and UPDATE

### ✅ Exercise 04 - Serializable protection  
Task: Test non-repeatable read in SERIALIZABLE  
Concept: Highest isolation level  
Technique: Strict serialization  
SQL: Conflict detection

### ✅ Exercise 05 - Phantom read  
Task: Show phantom record anomaly  
Concept: Set visibility  
Technique: Summary with insert  
SQL: `SUM` with concurrent `INSERT`

### ✅ Exercise 06 - Repeatable Read phantoms  
Task: Test phantom reads in REPEATABLE READ  
Concept: Snapshot isolation  
Technique: Consistent reads  
SQL: Range queries

### ✅ Exercise 07 - Deadlock  
Task: Create circular dependency  
Concept: Resource contention  
Technique: Cross-transaction locks  
SQL: Opposing update order

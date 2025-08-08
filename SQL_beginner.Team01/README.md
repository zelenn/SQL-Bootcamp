# Team 01 - SQL Bootcamp  
## _Data Warehouse Implementation_

This team challenge focuses on building ETL processes and analytical queries for a data warehouse environment.

---

## Exercises

### ✅ Exercise 00 - DWH Aggregation  
Task: Calculate total transaction volumes in USD  
Concept: Data consolidation from multiple sources  
Technique: Complex joins with coalesce handling  
SQL: `COALESCE`, subqueries for latest rates  

Expected Output:  
```
    name     |  lastname   | type | volume | currency_name | last_rate_to_usd | total_volume_in_usd  
-------------+-------------+------+--------+---------------+------------------+---------------------
 Петр        | not defined |    2 |    203 | not defined   |                1 |                 203
 Иван        | Иванов      |    1 |    410 | EUR           |             0.90 |                 369
 ... 
```

### ✅ Exercise 01 - Temporal Rate Calculation  
Task: Find correct exchange rates for transaction dates  
Concept: Temporal data matching  
Technique: Nearest-date lookup  
SQL: `LATERAL JOIN` for rate matching  

Expected Output:  
```
    name     |  lastname   | currency_name | currency_in_usd  
-------------+-------------+---------------+-----------------
 Иван        | Иванов      | EUR           |           150.1
 Иван        | Иванов      | EUR           |              17
 ...
```

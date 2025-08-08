# Day 07 - SQL Bootcamp

## _Data Aggregation and Analysis_

This day focuses on OLAP operations and data aggregation techniques to extract business insights from the pizza restaurant data.

---

![schema](misc/images/schema.png)

## Exercises

### ✅ Exercise 00 - Visit frequency  
Task: Count visits per person, sorted by visits and person_id  
Concept: Basic aggregation  
Technique: `COUNT` with `GROUP BY`  
SQL: `SELECT` with `ORDER BY` multiple columns

### ✅ Exercise 01 - Top visitors  
Task: Show top 4 people by visit count with real names  
Concept: Limiting results  
Technique: `LIMIT` with aggregated data  
SQL: `JOIN` to get names from IDs

### ✅ Exercise 02 - Restaurant popularity  
Task: Compare top 3 pizzerias by visits vs orders  
Concept: Multi-source aggregation  
Technique: `UNION ALL` with type labels  
SQL: Combining separate aggregations

### ✅ Exercise 03 - Combined metrics  
Task: Sum visits and orders per pizzeria  
Concept: Consolidated reporting  
Technique: Full outer aggregation  
SQL: `COALESCE` for NULL handling

### ✅ Exercise 04 - Frequent visitors  
Task: Find people with >3 visits  
Concept: Filtering groups  
Technique: `HAVING` clause  
SQL: Group filtering without `WHERE`

### ✅ Exercise 05 - Unique customers  
Task: List distinct people who made orders  
Concept: Data uniqueness  
Technique: Distinct selection  
SQL: `DISTINCT` with sorting

### ✅ Exercise 06 - Pizza metrics  
Task: Calculate order stats per pizzeria  
Concept: Business metrics  
Technique: Multi-function aggregation  
SQL: `ROUND` for formatting

### ✅ Exercise 07 - Global rating  
Task: Compute average pizzeria rating  
Concept: Cross-table analysis  
Technique: Simple aggregation  
SQL: Single-value result

### ✅ Exercise 08 - Local preferences  
Task: Match addresses to pizzerias and orders  
Concept: Geographic analysis  
Technique: Address-based joining  
SQL: Three-table relationship

### ✅ Exercise 09 - Age analysis  
Task: Complex age calculations per address  
Concept: Demographic formulas  
Technique: Expression columns  
SQL: Arithmetic operations with comparison

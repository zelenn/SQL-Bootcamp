# Day 03 - Piscine SQL

## _Mastering Data Modification in SQL_

This day focuses on SQL Data Manipulation Language (DML) operations - INSERT, UPDATE, DELETE. Practice modifying data while learning essential database concepts like transactions, dynamic IDs, and data integrity.

---

![schema](misc/images/schema.png)

## Database Schema

- pizzeria:  
  `id`, `name`, `rating` - Pizzerias with their average rating (0-5)

- person:  
  `id`, `name`, `age`, `gender`, `address` - People who love pizza

- menu:  
  `id`, `pizzeria_id`, `pizza_name`, `price` - Available pizzas per pizzeria

- person_visits:  
  `id`, `person_id`, `pizzeria_id`, `visit_date` - Log of pizzeria visits

- person_order:  
  `id`, `person_id`, `menu_id`, `order_date` - Log of pizza orders

---

## Exercises

### ✅ Exercise 00 - Let's find appropriate prices for Kate  
Task: Returns pizza names, prices, pizzerias and visit dates for Kate (price range 800-1000 rubles)  
Concept: Multi-table joins with price range filtering  
Technique: Combining `JOIN` with `BETWEEN` for precise data retrieval  
SQL: `SELECT` with `JOIN` and `WHERE` clauses  

### ✅ Exercise 01 - Let's find forgotten menus  
Task: Finds all menu items that were never ordered  
Concept: Identifying orphaned records  
Technique: `LEFT JOIN` with `IS NULL` check  
SQL: Anti-join pattern  

### ✅ Exercise 02 - Let's find forgotten pizza and pizzerias  
Task: Shows pizza names/prices from pizzerias with no orders  
Concept: Data quality validation  
Technique: Transforming NULLs with `COALESCE`  
SQL: `FULL OUTER JOIN` with data formatting  

### ✅ Exercise 03 - Let's compare visits  
Task: Finds pizzerias more popular with women or men (keeping duplicates)  
Concept: Comparing gender-based preferences  
Technique: `INTERSECT ALL` for duplicate preservation  
SQL: Set operations with aggregate counting  

### ✅ Exercise 04 - Let's compare orders  
Task: Finds pizzerias ordered from exclusively by women or men  
Concept: Mutual exclusivity in data  
Technique: `EXCEPT` for set differences  
SQL: Combining multiple set operations  

### ✅ Exercise 05 - Visited but did not make any order  
Task: Shows pizzerias Andrey visited but didn't order from  
Concept: Visit vs purchase patterns  
Technique: Nested subqueries for exclusion  
SQL: `NOT EXISTS` pattern  

### ✅ Exercise 06 - Find price-similarity pizzas  
Task: Identifies same-named pizzas with identical prices at different pizzerias  
Concept: Price normalization  
Technique: Self-join for comparison  
SQL: Non-equijoin with same-table join  

### ✅ Exercise 07 - Let's cook a new type of pizza  
Task: Adds "greek pizza" to Dominos' menu (hardcoded ID)  
Concept: Data creation  
Technique: Hardcoded values insertion  
SQL: Simple `INSERT INTO`  

### ✅ Exercise 08 - Let's cook a new type of pizza with more dynamics  
Task: Adds "sicilian pizza" with dynamically calculated ID  
Concept: Safe ID generation  
Technique: Subquery-based ID calculation  
SQL: `INSERT SELECT` with `MAX(id)+1`  

### ✅ Exercise 09 - New pizza means new visits  
Task: Records visits by Denis and Irina to Dominos  
Concept: Foreign key integrity  
Technique: Multi-row insertion  
SQL: `INSERT` with value lists  

### ✅ Exercise 10 - New visits means new orders  
Task: Records their orders of "sicilian pizza"  
Concept: Order lifecycle  
Technique: Cross-referencing IDs  
SQL: `INSERT` with nested selects  

### ✅ Exercise 11 - "Improve" a price for clients  
Task: Decreases "greek pizza" price by 10%  
Concept: Bulk updates  
Technique: Percentage-based modification  
SQL: `UPDATE` with arithmetic  

### ✅ Exercise 12 - New orders are coming!  
Task: Registers "greek pizza" orders from all people  
Concept: Batch operations  
Technique: `generate_series` for testing  
SQL: `INSERT SELECT` with date function

### ✅ Exercise 13 - Money back to our customers  
Task: Cleans up - removes Exercise 12 orders and deletes "greek pizza"  
Concept: Referential integrity  
Technique: Ordered deletion  
SQL: Transactional DELETE operations   

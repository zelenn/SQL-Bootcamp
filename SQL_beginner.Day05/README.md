# Day 05 - Piscine SQL

## _I improved my SQL Query! Please, provide proof!_

This day focuses on **creating and using indexes** in PostgreSQL to improve query performance.  
You will learn to build indexes for foreign keys, functional indexes, multicolumn indexes, uniqueness constraints (full and partial), and measure performance improvements with `EXPLAIN ANALYZE`.

---

![schema](misc/images/schema.png)

## Database Schema

- **pizzeria**  
  `id`, `name`, `rating` — Pizzerias with their average rating (0–5)

- **person**  
  `id`, `name`, `age`, `gender`, `address` — People who love pizza

- **menu**  
  `id`, `pizzeria_id`, `pizza_name`, `price` — Available pizzas per pizzeria

- **person_visits**  
  `id`, `person_id`, `pizzeria_id`, `visit_date` — Log of pizzeria visits

- **person_order**  
  `id`, `person_id`, `menu_id`, `order_date` — Log of pizza orders

---

## Exercises

### ✅ Exercise 00 - Let’s create indexes for every foreign key  
Task: Create a simple BTree index for each foreign key column.  
Concept: Indexing foreign keys for faster joins and lookups  
Technique: `CREATE INDEX idx_{table}_{column}`  
SQL: Standard BTree index creation

### ✅ Exercise 01 - How to see that index works?  
Task: Write SQL to return pizzas with their pizzeria names and prove index usage with `EXPLAIN ANALYZE`.  
Concept: Execution plan analysis  
Technique: Forcing index scans when needed (`SET enable_seqscan=off`)  
SQL: Join `menu` with `pizzeria`

### ✅ Exercise 02 - Formula is in the index. Is it Ok?  
Task: Create a functional BTree index on `UPPER(name)` in `person` table (`idx_person_name`).  
Concept: Functional indexing for case-insensitive search  
Technique: `CREATE INDEX ... ON table (function(column))`  
SQL: Search using function to hit the index

### ✅ Exercise 03 - Multicolumn index for our goals  
Task: Multi-column index `idx_person_order_multi` for `(person_id, menu_id, order_date)` query pattern.  
Concept: Compound indexes for multi-condition lookups  
Technique: `CREATE INDEX ... ON table (col1, col2)`  
SQL: Proof of `Index Only Scan`

### ✅ Exercise 04 - Uniqueness for data  
Task: Unique BTree index `idx_menu_unique` on `(pizzeria_id, pizza_name)` in `menu` table.  
Concept: Enforcing uniqueness via index  
Technique: `CREATE UNIQUE INDEX`  
SQL: Insert conflict check & `EXPLAIN ANALYZE` proof

### ✅ Exercise 05 - Partial uniqueness for data  
Task: Partially unique index `idx_person_order_order_date` on `(person_id, menu_id)` where `order_date='2022-01-01'`.  
Concept: Partial indexing for specific conditions  
Technique: `CREATE UNIQUE INDEX ... WHERE condition`  
SQL: Proof with `Index Only Scan`

### ✅ Exercise 06 - Let’s make performance improvement  
Task: Create index `idx_1` to speed up a complex `JOIN + WINDOW FUNCTION` query.  
Concept: Covering indexes for performance  
Technique: Testing execution time before/after index creation  
SQL: `EXPLAIN ANALYZE` to measure improvement

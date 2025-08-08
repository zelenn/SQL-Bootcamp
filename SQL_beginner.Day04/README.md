# Day 04 - Piscine SQL

## _Snapshots, virtual tables… What is going on?_

This day focuses on working with **views** (virtual tables) and **materialized views** (snapshots of data).  
You will learn how to create reusable query abstractions, store generated data, perform set-based operations, calculate dynamic values, and finally materialize query results for performance and consistency.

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

### ✅ Exercise 00 - Let’s create separated views for persons  
Task: Create two database views for persons filtered by gender (`v_persons_female`, `v_persons_male`).  
Concept: Data partitioning with views  
Technique: `CREATE VIEW` with `WHERE` filter  
SQL: Simple filtering by gender

### ✅ Exercise 01 - From parts to common view  
Task: Combine the two views from Exercise 00 into one result list of all names, sorted alphabetically.  
Concept: Union of datasets  
Technique: `UNION` + `ORDER BY`  
SQL: `SELECT` from multiple views

### ✅ Exercise 02 - "Store" generated dates in one place  
Task: Create a view `v_generated_dates` with dates from 2022-01-01 to 2022-01-31.  
Concept: Date series generation  
Technique: `generate_series()` with `::date` cast  
SQL: Sequential date generation

### ✅ Exercise 03 - Find missing visit days with Database View  
Task: Show dates in January 2022 when no visits occurred.  
Concept: Anti-join on generated dates  
Technique: `LEFT JOIN` + `IS NULL`  
SQL: Compare generated dates to visits

### ✅ Exercise 04 - Let’s find something from Set Theory  
Task: Create view `v_symmetric_union` with `(R - S) ∪ (S - R)` on `person_id`  
Concept: Symmetric difference  
Technique: `EXCEPT` + `UNION`  
SQL: Set-based filtering

### ✅ Exercise 05 - Let’s calculate a discount price for each person  
Task: View `v_price_with_discount` showing person name, pizza name, price, and `discount_price` (10% off, rounded to integer).  
Concept: Derived columns in views  
Technique: Arithmetic in `SELECT`  
SQL: Join orders, menus, and persons

### ✅ Exercise 06 - Materialization from virtualization  
Task: Materialized view `mv_dmitriy_visits_and_eats` with pizzerias Dmitriy visited on 2022-01-08 serving pizzas < 800 rub.  
Concept: Materialized data snapshot  
Technique: `CREATE MATERIALIZED VIEW` from existing query  
SQL: Filtering + joins + price condition

### ✅ Exercise 07 - Refresh our state  
Task: Insert a new Dmitriy visit satisfying Exercise 06’s query (but to a different pizzeria) and refresh the materialized view.  
Concept: Data update & snapshot refresh  
Technique: `INSERT` + `REFRESH MATERIALIZED VIEW`  
SQL: Dynamic ID lookup

### ✅ Exercise 08 - Just clear our database  
Task: Drop all created virtual and materialized views.  
Concept: Cleanup & rollback  
Technique: `DROP VIEW` / `DROP MATERIALIZED VIEW`  
SQL: Object removal

# Piscine SQL - Day 01

**Topic**: Working with sets and JOINs in SQL.

This day focuses on SQL set operations like `UNION`, `INTERSECT`, `EXCEPT`, and their `ALL` counterparts, as well as on basic and natural `JOIN`s, subqueries, and Cartesian products.

![D01_01](misc/images/D01_01.png)

## Database Schema

![schema](misc/images/schema.png)

- **pizzeria**:  
  `id`, `name`, `rating` — Dictionary of pizzerias with average rating (0–5)

- **person**:  
  `id`, `name`, `age`, `gender`, `address` — Dictionary of people who love pizza

- **menu**:  
  `id`, `pizzeria_id`, `pizza_name`, `price` — Pizzas available per pizzeria

- **person_visits**:  
  `id`, `person_id`, `pizzeria_id`, `visit_date` — Visit log (one person, one pizzeria, one date)

- **person_order**:  
  `id`, `person_id`, `menu_id`, `order_date` — Order log (person, menu item, date)

---

## Exercises

### `ex00` — Let’s make UNION dance  
Combine menu items and persons into a single list of `object_id` and `object_name`, sorted by both.

### `ex01` — UNION dance with subquery  
Extend `ex00`: remove `object_id`, sort person names first, then pizza names, preserving duplicates.

### `ex02` — Duplicates or not duplicates  
Get unique pizza names (without using `DISTINCT`, `GROUP BY`, or `JOIN`), sorted descending.

### `ex03` — "Hidden" Insights  
Find all `(person_id, action_date)` where a person both visited and ordered pizza on the same day.

### `ex04` — Difference of multisets  
Return `person_id`s who ordered but did not visit on `2022-01-07`, preserving duplicates.

### `ex05` — Cartesian Product  
Generate all combinations of persons and pizzerias using Cartesian product.

### `ex06` — "Hidden" Insights, again  
Refactor `ex03` to show `person_name` instead of `person_id`, sort by date and then name.

### `ex07` — Just make a JOIN  
Join orders with persons, format name and age, and show order date with person info.

### `ex08` — Migrate JOIN to NATURAL JOIN  
Rewrite `ex07` using only `NATURAL JOIN`, preserving output format.

### `ex09` — IN versus EXISTS  
Write two queries to find pizzerias that were never visited: one using `IN`, the other `EXISTS`.

### `ex10` — Global JOIN  
Return a list of people with the pizza they ordered and the pizzeria it was from, ordered by all columns.

---

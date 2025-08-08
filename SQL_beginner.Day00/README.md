# Day 00 - Piscine SQL

## _Relational Data Model and SQL_

This is a beginner-level project on SQL focused on practicing core concepts of the relational model: selection, filtering, formatting, subqueries, conditionals, and ordering. All exercises are implemented in ANSI SQL.
---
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

### ✅ Exercise 00  
Selects all people from Kazan with their names and ages.

### ✅ Exercise 01  
Selects all **female** residents of Kazan, showing name and age, sorted alphabetically.

### ✅ Exercise 02  
Returns pizzerias with rating between 3.5 and 5 in two versions:  
– One using `>=` and `<=`  
– One using `BETWEEN`

### ✅ Exercise 03  
Returns unique person IDs who either:  
– visited any pizzeria from Jan 6 to Jan 9, 2022  
– OR visited the pizzeria with ID = 2  
Sorted in descending order.

### ✅ Exercise 04  
Returns a stringified profile of each person:  
Example: `Anna (age:16,gender:'female',address:'Moscow')`  
Sorted by this string.

### ✅ Exercise 05  
Returns names of people who ordered menu items with IDs 13, 14, or 18 on Jan 7, 2022.  
Must be done using a subquery **in the SELECT clause**, no JOINs or INs allowed.

### ✅ Exercise 06  
Extends Exercise 05 by adding a boolean column `check_name`,  
which is `true` if the person's name is `'Denis'`, else `false`.

### ✅ Exercise 07  
Adds a column `interval_info` to categorize people by age:  
- `interval #1` for ages 10–20  
- `interval #2` for ages 21–23  
- `interval #3` for others  
Results are sorted by interval.

### ✅ Exercise 08  
Selects all rows from `person_order` where the `id` is even.  
Sorted by `id`.

### ✅ Exercise 09  
Returns names of people and names of pizzerias they visited  
between Jan 7 and Jan 9, 2022, using subqueries **in SELECT and FROM**.  
Results sorted by person name (asc) and pizzeria name (desc).

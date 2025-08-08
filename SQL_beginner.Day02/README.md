# Day 02 - Piscine SQL

## _Deep diving into JOINs in SQL_

This is an intermediate-level SQL day focused on understanding and applying different types of JOINs. Tasks explore LEFT, RIGHT, FULL joins, filtering with joins, usage of `generate_series`, and subqueries. You'll also reformat solutions using CTEs (Common Table Expressions), analyze visit and order data, and extract insights by combining multiple tables.

---

## Database Schema

![schema](misc/images/schema.png)

- **pizzeria**:  
  id, name, rating — Dictionary of pizzerias with average rating (0–5)

- **person**:  
  id, name, age, gender, address — Dictionary of people who love pizza

- **menu**:  
  id, pizzeria_id, pizza_name, price — Pizzas available per pizzeria

- **person_visits**:  
  id, person_id, pizzeria_id, visit_date — Visit log (one person, one pizzeria, one date)

- **person_order**:  
  id, person_id, menu_id, order_date — Order log (person, menu item, date)

---

## Exercises

### ✅ Exercise 00  
Returns pizzerias (with rating) that have **not been visited** by any person.

### ✅ Exercise 01  
Finds missing visit dates (from Jan 1–10, 2022) for people with ID 1 or 2, using `generate_series(...)`.

### ✅ Exercise 02  
Uses **FULL OUTER JOIN** to show all names of persons and pizzerias visited (or not) from Jan 1–3, 2022. NULLs are replaced with `'-'`.

### ✅ Exercise 03  
Rewrites Exercise 01 using **CTE (WITH ...)** for better structure and clarity.

### ✅ Exercise 04  
Finds all pizzerias and prices that serve **mushroom** or **pepperoni** pizza. Sorted by pizza and pizzeria names.

### ✅ Exercise 05  
Selects all **females over age 25**, sorted alphabetically.

### ✅ Exercise 06  
Finds all pizza names and their pizzerias ordered by **Denis or Anna**, sorted by pizza and pizzeria names.

### ✅ Exercise 07  
Finds pizzerias visited by **Dmitriy** on **Jan 8, 2022**, where pizza cost **less than 800 rubles**.

### ✅ Exercise 08  
Returns names of **men from Moscow or Samara** who ordered **pepperoni or mushroom** pizza. Sorted in descending order.

### ✅ Exercise 09  
Returns names of **women** who ordered **both** cheese and pepperoni pizzas at any time.

### ✅ Exercise 10  
Finds **pairs of people** who live at the same address, sorted by both names and the shared address.


# Day 09 - SQL Bootcamp  
## _Database Functions and Triggers_

This day focuses on implementing database logic using functions, triggers, and procedural code.

---

![schema](misc/images/schema.png)

## Exercises  

### ✅ Exercise 00 - Insert Audit Trigger  
Task: Create audit table and trigger for person inserts  
Concept: Change data capture  
Technique: AFTER INSERT trigger  
SQL: `CREATE TRIGGER`, `NEW` record reference  

### ✅ Exercise 01 - Update Audit Trigger  
Task: Add update tracking to audit system  
Concept: Before/after state capture  
Technique: AFTER UPDATE trigger  
SQL: `OLD` record reference  

### ✅ Exercise 02 - Delete Audit Trigger  
Task: Implement delete auditing  
Concept: Row deletion tracking  
Technique: BEFORE DELETE trigger  
SQL: Preserving deleted data  

### ✅ Exercise 03 - Unified Audit Trigger  
Task: Consolidate triggers into single handler  
Concept: Trigger consolidation  
Technique: Conditional trigger logic  
SQL: `TG_OP` variable usage  

### ✅ Exercise 04 - SQL Functions for Filtering  
Task: Create gender-filtered functions  
Concept: Result-set functions  
Technique: SQL function as virtual table  
SQL: `RETURNS TABLE` syntax  

### ✅ Exercise 05 - Parameterized Function  
Task: Replace two functions with parameterized version  
Concept: Default parameters  
Technique: Function overloading  
SQL: `DEFAULT` parameter values  

### ✅ Exercise 06 - PL/pgSQL Function  
Task: Create visit analysis function  
Concept: Procedural logic  
Technique: Parameterized queries  
SQL: `LANGUAGE plpgsql`  

### ✅ Exercise 07 - Array Processing  
Task: Find minimum in array  
Concept: Variadic functions  
Technique: Array operations  
SQL: `VARIADIC` parameters  

### ✅ Exercise 08 - Algorithm Implementation  
Task: Generate Fibonacci sequence  
Concept: Mathematical sequences  
Technique: Iterative logic  
SQL: `RETURNS TABLE` with generation  
